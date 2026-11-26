#!/usr/bin/env python3
"""
measure_all.py — รันชุดการทดลองทั้งหมดแล้วสรุปผลเป็นตาราง

  python3 scripts/measure_all.py [--pdk sky130] [--corner tt]

ผลลัพธ์
  logs/results.json   ผลลัพธ์แบบเครื่องอ่านได้ (ใช้อ้างอิงตัวเลขในคู่มือ)
  logs/results.tsv    ผลลัพธ์แบบตาราง (อ่านง่าย)

ทุกตัวเลขที่ปรากฏในคู่มือมาจากผลลัพธ์ของสคริปต์นี้ — ไม่มีการเดาค่า
"""
import argparse
import json
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
from pdk import load as load_pdk, usable_lib                       # noqa: E402

# (top, ไฟล์ RTL, ชื่อผลลัพธ์, ตัวเลือก abc, SDC, gate-level sim)
RUNS = [
    ("counter4",  "rtl/counter4.v",  "counter4",   "",     None,      "counter4"),
    ("alu4",      "rtl/alu4.v",      "alu4",       "",     "alu4",    None),
    ("alu4_nod",  "rtl/alu4_nod.v",  "alu4_nod",   "",     None,      None),
    ("mult8",     "rtl/mult8.v",     "mult8",      "",     "mult8",   None),
    ("mult8",     "rtl/mult8.v",     "mult8_dff",  "-dff", "mult8",   None),
    ("mult8",     "rtl/mult8.v",     "mult8_fast", "-fast", "mult8",  None),
    ("mult8_beh", "rtl/mult8_beh.v", "mult8_beh",  "",     "mult8",   None),
    ("uart_tx",   "rtl/uart_tx.v",   "uart_tx",    "",     "uart_tx", "uart_tx"),
]


def sh(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, cwd=ROOT, **kw)


def parse_sta(text):
    """แยกตัวเลขจากรายงานของ sta.py"""
    out = {}
    pats = {
        "cells": r"เซลล์ทั้งหมด\s*:\s*(\d+)\s*\(ตรรกะ\s*(\d+)\s*/\s*ฟล็อป\s*(\d+)\)",
        "area": r"พื้นที่รวม \(จาก Liberty\)\s*:\s*([\d.]+)",
        "in_slew": r"slew เริ่มต้นที่พอร์ตอินพุต\s*:\s*([\d.]+)",
        "delay": r"ความหน่วงเส้นทางข้อมูล\s*:\s*([\d.]+)",
        "setup": r"เวลาตั้งต้น \(setup\)\s*:\s*([\d.]+)",
        "required": r"ความต้องการรวม\s*:\s*([\d.]+)",
        "uncertainty": r"ความไม่แน่นอนของนาฬิกา\s*:\s*([\d.]+)",
        "period": r"งวดนาฬิกาที่กำหนด\s*:\s*([\d.]+)",
        "slack": r"SLACK\s*:\s*([+\-]?[\d.]+)",
    }
    for k, p in pats.items():
        m = re.search(p, text)
        if m:
            out[k] = [float(g) for g in m.groups()] if len(m.groups()) > 1 else float(m.group(1))
    m = re.search(r"เส้นทางวงจรที่ช้าที่สุด.*?:\s*\n(.*?)(?=\n\s*(?:endpoint|\[คำเตือน\]|=))",
                  text, re.S)
    if m:
        steps = []
        for line in m.group(1).strip().splitlines():
            mm = re.match(r"\s*([\d.]+)\s+ns\s+\+([\d.]+)\s+(\S+)\s+(\S+)", line)
            if mm:
                steps.append({"t": float(mm.group(1)), "d": float(mm.group(2)),
                              "cell": mm.group(4), "type": mm.group(3)})
        out["path"] = steps
    return out


def find_sdc(pdk, name):
    for cand in (f"sdc/{pdk}/{name}.sdc", f"sdc/{name}.sdc"):
        if (ROOT / cand).exists():
            return cand
    return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pdk", default=None)
    ap.add_argument("--corner", default=None)
    ap.add_argument("--sta-only", action="store_true",
                    help="ข้ามการสังเคราะห์ ถ้ามี netlist อยู่แล้ว")
    args = ap.parse_args()

    reg = load_pdk()
    pdks = [args.pdk] if args.pdk else [k for k in reg if not k.startswith("_")]
    results = []

    for pdk in pdks:
        e = reg[pdk]
        corners = [args.corner] if args.corner else list(e["corners"])
        for corner in corners:
            lib = str(ROOT / usable_lib(pdk, corner))
            if not (ROOT / lib).exists():
                print(f"[ข้าม] ไม่พบ {lib}")
                continue
            print(f"\n{'='*66}\n PDK={pdk}  corner={corner}\n{'='*66}")
            for top, rtl, name, extra, sdcname, sim in RUNS:
                cmd = ["./scripts/synth.sh", top, "--pdk", pdk, "--corner", corner,
                       "--rtl", rtl, "--out", name]
                if extra:
                    cmd += ["--extra", extra]
                net = ROOT / f"netlist/{pdk}/{name}.v"
                if args.sta_only and net.exists():
                    pass
                else:
                    r = sh(cmd)
                    if r.returncode != 0:
                        print(f"  [FAIL synth] {name}: {r.stderr[-300:]}")
                        continue

                rec = {"pdk": pdk, "corner": corner, "design": name, "top": top,
                       "abc_extra": extra}

                # --- STA แบบไม่มี SDC (วัดความหน่วงดิบ) ---
                r = sh([sys.executable, "scripts/sta.py", top,
                        f"netlist/{pdk}/{name}.v", lib, "1000"])
                st = parse_sta(r.stdout)
                rec["raw"] = st
                if "delay" in st:
                    print(f"  {name:<12} เซลล์ {st.get('cells',[0])[0]:>4} "
                          f"area {st.get('area',0):>9.3f}  delay {st['delay']:>7.3f} ns "
                          f" setup {st.get('setup',0):>6.3f} ns")

                # --- STA พร้อม SDC ---
                sdc = find_sdc(pdk, sdcname) if sdcname else None
                if sdc:
                    r = sh([sys.executable, "scripts/sta.py", top,
                            f"netlist/{pdk}/{name}.v", lib, "--sdc", sdc,
                            "--pdk", pdk, "--corner", corner])
                    rec["sdc"] = sdc
                    rec["sdc_result"] = parse_sta(r.stdout)
                    if "slack" in rec["sdc_result"]:
                        print(f"                 SDC {sdc}: period "
                              f"{rec['sdc_result'].get('period',0):.3f} ns  "
                              f"slack {rec['sdc_result']['slack']:+.3f} ns")

                # --- gate-level simulation ---
                if sim:
                    cells = ROOT / f"rtl/cells/{pdk}_cells.v"
                    if cells.exists():
                        c = sh(["iverilog", "-g2012", "-DGATE_LEVEL", "-o",
                                f"/tmp/sim_{pdk}_{name}", str(cells),
                                f"netlist/{pdk}/{name}.v", f"tb/{sim}_tb.v"])
                        if c.returncode == 0:
                            v = sh(["vvp", f"/tmp/sim_{pdk}_{name}"])
                            m = re.search(r"(?:PASS|ผ่านทั้งหมด)\D*(\d+)\s*/\s*(\d+)",
                                          v.stdout)
                            rec["sim"] = f"{m.group(1)}/{m.group(2)}" if m else "?"
                            print(f"                 gate-level sim: {rec['sim']}")
                        else:
                            rec["sim"] = "compile-fail"
                            print(f"                 gate-level sim: COMPILE FAIL")
                    else:
                        rec["sim"] = "no-cells"
                results.append(rec)

    out = ROOT / "logs" / "results.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding="utf-8")

    # ---- ตารางสรุปแบบ TSV ----
    lines = ["pdk\tcorner\tdesign\tcells\tlogic\tff\tarea_um2\tdelay_ns\tsetup_ns"
             "\tperiod_ns\tslack_ns\tsim"]
    for rec in results:
        raw = rec.get("raw", {})
        sdc = rec.get("sdc_result", {})
        c = raw.get("cells", [0, 0, 0])
        lines.append("\t".join([
            rec["pdk"], rec["corner"], rec["design"], str(int(c[0])),
            str(int(c[1])), str(int(c[2])),
            f"{raw.get('area', 0):.3f}", f"{raw.get('delay', 0):.3f}",
            f"{raw.get('setup', 0):.3f}",
            f"{sdc.get('period', 0):.3f}" if sdc else "-",
            f"{sdc.get('slack', 0):+.3f}" if sdc else "-",
            rec.get("sim", "-"),
        ]))
    (ROOT / "logs" / "results.tsv").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"\nบันทึกผลไว้ที่ logs/results.json และ logs/results.tsv")

    # ---- สรุปคุณสมบัติเซลล์อ้างอิงของแต่ละไลบรารี (สำหรับตารางในคู่มือ) ----
    sh([sys.executable, "scripts/lib_report.py", "--json", "logs/lib_report.json"])
    print("บันทึก logs/lib_report.json")


if __name__ == "__main__":
    main()
