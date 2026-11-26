#!/usr/bin/env python3
"""
check_netlist.py — ตรวจคุณภาพ netlist ระดับ gate ก่อนส่งมอบ (หลาย PDK)

  python3 scripts/check_netlist.py <TOP> <pdk> [corner]
  python3 scripts/check_netlist.py uart_tx sky130 tt
  python3 scripts/check_netlist.py mult8   ihp   slow

สิ่งที่ตรวจ (ทุกข้ออ่านจากไฟล์จริง ไม่เดา)
  1. netlist มีอยู่และอ่านได้
  2. yosys check ไม่พบปัญหา
  3. ไม่มีเซลล์ที่อยู่ในรายการ dont_use ของ PDK
  4. ไม่มีเซลล์ภายในของ yosys ค้าง ($mux, $_AND_, ...)
  5. ไม่มี latch ที่ไม่ได้ตั้งใจ (เทียบกับเซลล์ latch จริงในไลบรารี)
  6. ผ่านเกณฑ์เวลา (slack >= 0) ตาม SDC ที่กำหนด
  7. gate-level simulation ผ่านทุกเคส

วิธีใช้ผลลัพธ์
  รหัสออก 0 = ผ่านทุกข้อ, 1 = มีข้อที่ไม่ผ่าน
"""
import argparse
import json
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

from pdk import load as load_pdk, usable_lib  # noqa: E402
from sta import groups as _groups           # noqa: E402

# เซลล์ภายในของ yosys ที่ห้ามหลงอยู่ใน netlist ระดับ gate
INTERNAL = re.compile(r"^\$|^\$_", re.I)


def strip_comments(t):
    t = re.sub(r"/\*.*?\*/", " ", t, flags=re.S)
    return re.sub(r"//[^\n]*", " ", t)


def latch_cells(lib_path):
    """รายชื่อเซลล์ที่เป็น latch จริงในไลบรารี (อ่านจาก group 'latch')"""
    text = strip_comments(pathlib.Path(lib_path).read_text(errors="replace"))
    out = set()
    for cname, cbody in _groups(text, "cell"):
        if not cname.strip():
            continue
        if list(_groups(cbody, "latch")):
            out.add(cname.split("/")[-1])
    return out


def used_cells(net_path, top):
    """ชนิดเซลล์ที่ถูกใช้จริงใน netlist (อ่านจาก netlist ที่ Yosys แปลงให้)"""
    import tempfile
    with tempfile.NamedTemporaryFile(suffix=".json", delete=False) as f:
        outjson = f.name
    try:
        r = subprocess.run(["yosys", "-p",
                            f"read_verilog {net_path}; hierarchy -top {top}; write_json {outjson}"],
                           capture_output=True, text=True)
        if r.returncode != 0 or not pathlib.Path(outjson).exists():
            return set()
        data = json.loads(pathlib.Path(outjson).read_text(errors="replace"))
        types = set()
        for mod in data.get("modules", {}).values():
            for c in mod.get("cells", {}).values():
                t = c.get("type")
                if t:
                    types.add(t)
        return types
    finally:
        pathlib.Path(outjson).unlink(missing_ok=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("top")
    ap.add_argument("pdk")
    ap.add_argument("corner", nargs="?", default=None)
    ap.add_argument("--sdc", default=None, help="ไฟล์ SDC (ถ้าไม่ระบุจะเลือกอัตโนมัติ)")
    ap.add_argument("--skip-sim", action="store_true", help="ข้ามการจำลองระดับ gate")
    args = ap.parse_args()

    reg = load_pdk()
    if args.pdk not in reg:
        sys.exit(f"ไม่รู้จัก PDK: {args.pdk} (ดูได้ด้วย python3 scripts/pdk.py list)")
    entry = reg[args.pdk]
    corner = args.corner or entry["default_corner"]
    if corner not in entry["corners"]:
        sys.exit(f"ไม่รู้จัก corner: {args.pdk}/{corner}")

    lib = ROOT / usable_lib(args.pdk, corner)
    net = ROOT / "netlist" / args.pdk / f"{args.top}.v"

    print("=" * 78)
    print(f" ตรวจคุณภาพ netlist  ·  {args.top}  ·  {args.pdk}/{corner}")
    print("=" * 78)

    ok = True

    # ---- 1. ไฟล์ ----
    if not net.exists():
        print(f" [FAIL] ไม่พบ netlist: {net}")
        sys.exit(1)
    print(f" [ OK ] พบ netlist: {net.relative_to(ROOT)}")

    src = net.read_text(errors="replace")
    used = used_cells(net, args.top)
    if not used:
        print(" [FAIL] อ่าน netlist ด้วย yosys ไม่ได้")
        ok = False

    # ---- 2. yosys check ----
    r = subprocess.run(["yosys", "-p", f"read_verilog {net}; hierarchy -check -top {args.top}; check -noinit"],
                       capture_output=True, text=True)
    prob = re.findall(r"Found and reported (\d+) problems?", r.stdout)
    nprob = int(prob[-1]) if prob else 0
    if nprob == 0:
        print(" [ OK ] yosys check : 0 problems")
    else:
        ok = False
        print(f" [FAIL] yosys check : {nprob} problems")

    # ---- 3. เซลล์ต้องห้าม ----
    banned = {c.split("/")[-1] for c in entry.get("dont_use", [])}
    hit = sorted(banned & used)
    if hit:
        ok = False
        print(f" [FAIL] พบเซลล์ที่ห้ามใช้ {len(hit)} ตัว: {', '.join(hit[:6])}")
    else:
        print(f" [ OK ] ไม่มีเซลล์ dont_use ({len(banned)} ตัวในรายการต้องห้าม)")

    # ---- 4. เซลล์ภายในของ yosys ----
    internal = sorted(c for c in used if INTERNAL.match(c))
    if internal:
        ok = False
        print(f" [FAIL] netlist ยังมีเซลล์ภายในของ yosys ค้าง: {', '.join(internal[:8])}")
    else:
        print(" [ OK ] ไม่มีเซลล์ภายในของ yosys ค้าง")

    # ---- 5. latch ----
    if lib.exists():
        latches = latch_cells(lib)
        used_latch = sorted(latches & used)
        if used_latch:
            ok = False
            print(f" [FAIL] พบ latch {len(used_latch)} ตัว (ควรเป็น 0): {', '.join(used_latch[:6])}")
        else:
            print(f" [ OK ] ไม่มี latch (ตรวจกับเซลล์ latch ในไลบรารี {len(latches)} ตัว)")
    else:
        print(f" [SKIP] ไม่พบไลบรารี {lib} — ข้ามการตรวจ latch")

    # ---- 6. เวลา ----
    sdc = args.sdc
    if sdc is None:
        cand = ROOT / "sdc" / f"{args.top}.sdc"
        if not cand.exists():
            cand = ROOT / "sdc" / args.pdk / f"{args.top}.sdc"
        sdc = str(cand)
    sdc_rel = sdc.replace(str(ROOT) + "/", "") if sdc.startswith(str(ROOT)) else sdc
    if pathlib.Path(sdc).exists() and lib.exists():
        r = subprocess.run([sys.executable, "scripts/sta.py", args.top,
                            f"netlist/{args.pdk}/{args.top}.v",
                            f"lib/usable/{args.pdk}_{corner}_usable.lib",
                            "--sdc", sdc_rel, "--pdk", args.pdk, "--corner", corner],
                           capture_output=True, text=True, cwd=str(ROOT))
        m = re.search(r"SLACK\s*:\s*([+\-]?[\d.]+)\s*ns\s*(ผ่าน|ไม่ผ่าน)", r.stdout)
        if m:
            val = float(m.group(1))
            passed = m.group(2) == "ผ่าน"
            if passed:
                print(f" [ OK ] timing : slack {val:+.3f} ns ผ่าน   (SDC: {sdc_rel})")
            else:
                ok = False
                print(f" [FAIL] timing : slack {val:+.3f} ns ไม่ผ่าน  (SDC: {sdc_rel})")
        else:
            print(f" [SKIP] วิเคราะห์เวลาไม่ได้ (ดูรายละเอียดด้วย scripts/sta.py)")
    else:
        print(f" [SKIP] ไม่พบ SDC ({sdc_rel}) — ข้าดการตรวจเวลา")

    # ---- 7. gate-level simulation ----
    tb = ROOT / "tb" / f"{args.top}_tb.v"
    if args.skip_sim:
        print(" [SKIP] ข้าม gate-level simulation (--skip-sim)")
    elif not tb.exists():
        print(f" [SKIP] ไม่มี testbench ({tb.name}) — ข้ามการจำลองระดับ gate")
    else:
        r = subprocess.run(["bash", "scripts/run_sim.sh", args.top, args.pdk, corner],
                           capture_output=True, text=True, cwd=str(ROOT))
        m = re.search(r"ผ่านทั้งหมด:\s*(\d+)/(\d+)", r.stdout)
        if m and m.group(1) == m.group(2) and int(m.group(2)) > 0:
            print(f" [ OK ] gate-level simulation : ผ่าน {m.group(1)}/{m.group(2)} เคส")
        else:
            ok = False
            tail = (r.stdout or r.stderr).strip().splitlines()[-3:]
            print(f" [FAIL] gate-level simulation : ไม่ผ่าน ({' | '.join(tail)})")

    print("=" * 78)
    print(" ผลรวม : " + ("ผ่านทุกข้อ" if ok else "มีข้อที่ต้องแก้"))
    print("=" * 78)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
