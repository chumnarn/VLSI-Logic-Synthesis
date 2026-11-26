#!/usr/bin/env python3
"""
filter_lib.py — ตัดเซลล์ที่ไม่อยากใช้ออกจากไฟล์ Liberty

เหตุผลที่ต้องมีขั้นตอนนี้
------------------------
ไลบรารีจริงของทุก PDK มีเซลล์ที่ "ไม่ควร" ถูกเลือกโดยเครื่องมือสังเคราะห์ เช่น
  * เซลล์สำหรับระบบ multi-power-domain  (SKY130: lpflow_*)
  * เซลล์ probe สำหรับแทรกจุดวัดสัญญาณ (probe_p_*)
  * เซลล์ scan-flop และเซลล์สำหรับ clock-gating เฉพาะ (IHP: sdfrbp*, lgcp_*)
  * เซลล์ที่มีแอตทริบิวต์ dont_use : true ในตัวไลบรารีเอง
เครื่องมือสังเคราะห์ส่วนใหญ่ (และ Yosys/ABC ในรุ่นนี้) ไม่มีกลไก dont_use
แบบเดียวกับ Design Compiler จึงต้อง "กรอง" ไลบรารีก่อน

  python3 scripts/filter_lib.py <pdk> <corner>

ผลลัพธ์: lib/usable/<pdk>_<corner>_usable.lib
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
from pdk import load, usable_lib                                    # noqa: E402


def cell_spans(text):
    """คืนรายการ (ชื่อเซลล์, เริ่ม, จบ) ของทุก cell group ในไฟล์ Liberty"""
    out = []
    for m in re.finditer(r"\bcell\s*\(", text):
        i = m.end() - 1                      # ตำแหน่งของ "(" ที่เปิดชื่อเซลล์
        depth, j = 1, i + 1
        while j < len(text) and depth:
            if text[j] == "(":
                depth += 1
            elif text[j] == ")":
                depth -= 1
            j += 1
        name = text[i + 1:j - 1].strip().strip('"').split("/")[-1]
        k = j
        while k < len(text) and text[k].isspace():
            k += 1
        if k < len(text) and text[k] == "{":
            depth, l = 0, k
            while l < len(text):
                if text[l] == "{":
                    depth += 1
                elif text[l] == "}":
                    depth -= 1
                    if depth == 0:
                        break
                l += 1
            out.append((name, m.start(), l + 1))
    return out


def main():
    if len(sys.argv) != 3:
        print(__doc__)
        sys.exit(1)
    pdk, corner = sys.argv[1], sys.argv[2]

    reg = load()
    if pdk not in reg:
        sys.exit(f"ไม่รู้จัก PDK '{pdk}'")
    e = reg[pdk]
    if corner not in e["corners"]:
        sys.exit(f"ไม่รู้จัก corner '{corner}' ของ {pdk}")
    src = ROOT / e["corners"][corner]["lib"]
    if not src.exists():
        sys.exit(f"ไม่พบไลบรารีต้นทาง: {src}")

    text = src.read_text(encoding="utf-8", errors="replace")
    remove = set(e.get("dont_use", []))

    # เซลล์ที่มี dont_use : true ในตัวไลบรารีเอง
    auto = 0
    for name, s, t in cell_spans(text):
        body = text[s:t]
        if re.search(r"\bdont_use\s*:\s*true", body):
            remove.add(name)
            auto += 1

    spans = cell_spans(text)
    dropped = []
    out = text
    for name, s, t in reversed(spans):
        if name in remove:
            # ดึงช่องว่าง/บรรทัดว่างที่อยู่รอบ cell group ด้วย ให้ไฟล์ที่ได้ยังอ่านง่าย
            e0 = s
            while e0 > 0 and out[e0 - 1] in " \t":
                e0 -= 1
            if e0 > 0 and out[e0 - 1] == "\n":
                e0 -= 1
            out = out[:e0] + out[t:]
            dropped.append(name)

    dst = ROOT / usable_lib(pdk, corner)
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(out, encoding="utf-8")

    kept = len(spans) - len(dropped)
    print(f"[{pdk}/{corner}] {src.name}")
    print(f"  เซลล์ทั้งหมด   : {len(spans)}")
    print(f"  ตัดออก dont_use: {len(dropped)}  (ระบุเอง {len(remove) - auto} + "
          f"dont_use:true ในไลบรารี {auto})")
    print(f"  เหลือใช้งาน   : {kept}")
    print(f"  เขียนไฟล์      : {dst.relative_to(ROOT)}")
    if dropped:
        print("  ตัดออก:", ", ".join(sorted(dropped)))


if __name__ == "__main__":
    main()
