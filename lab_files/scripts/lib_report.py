#!/usr/bin/env python3
"""
lib_report.py — สรุปคุณสมบัติของเซลล์ในไลบรารี เพื่อใช้ทำตารางอ้างอิงในคู่มือ

  python3 scripts/lib_report.py [--pdk sky130] [--corner tt] [--json out.json]

สิ่งที่วัด (ทุกค่าอ่านจากไลบรารี ไม่มีการเดา)
  * พื้นที่เซลล์ (um^2)              <- area
  * ความจุขาเข้า (pF)               <- pin capacitance
  * กำลังไฟรั่ว (nW)                <- leakage_power
  * ความหน่วง (ps) ที่จุดทำงานมาตรฐาน
      input slew = 0.050 ns, output load = 0.010 pF
      (ค่าเดียวกันทุก PDK เพื่อให้เทียบกันได้ตรง ๆ)

หมายเหตุเรื่องหน่วย
  ไลบรารีแต่ละตัวใช้หน่วยความจุต่างกัน (Nangate45 = ff, SKY130/IHP = pf)
  และหน่วยกำลังไฟต่างกัน (nW vs pW) สคริปต์นี้แปลงทั้งหมดให้เป็น
  pF และ nW ก่อนรายงาน
"""
import argparse
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
from pdk import load as load_pdk, usable_lib                       # noqa: E402
from sta import parse_liberty, Table, groups as _groups  # noqa: E402

OP_SLEW_NS = 0.050        # slew ขาเข้า ที่จุดทำงานมาตรฐาน
OP_LOAD_PF = 0.010        # โหลดขาออก ที่จุดทำงานมาตรฐาน


def leakage_power_nw(cell_body_groups, scale):
    """กำลังไฟรั่วของเซลล์ (nW)

    ไลบรารีแต่ละตัวให้ค่ากำลังไฟรั่วแยกตามสถานะของอินพุต (when: "A" / "!A")
    ค่าที่รายงานคือ "ค่าเฉลี่ยของทุกสถานะ" ซึ่งเป็นตัวเลขเดียวที่ใช้เทียบ
    ข้ามเทคโนโลยีได้ (เช่น Nangate45 INV_X1 = (10.10 + 18.60) / 2 = 14.35 nW)
    """
    vals = []
    for _n, body in cell_body_groups:
        v = None
        for m in __import__("re").finditer(r"value\s*:\s*([\d.eE+-]+)\s*;", body):
            v = float(m.group(1))
            break
        if v is None:
            continue
        vals.append(v)
    if not vals:
        return None, None, None
    avg = sum(vals) / len(vals) * scale
    return round(avg, 4), round(min(vals) * scale, 4), round(max(vals) * scale, 4)


def cell_report(lib, name):
    c = lib.cells.get(name)
    if not c:
        return None
    rec = {"cell": name, "area": round(c["area"], 4)}
    # ความจุขาเข้าเฉลี่ย (เฉพาะขาเข้า — ขาออกเป็นโหลดของเซลล์ถัดไป)
    caps = [c["cap"].get(p, 0.0) for p, k in c["pins"].items() if k == "in"]
    caps = [x for x in caps if x > 0]
    rec["cap_in_pf"] = round(sum(caps) / len(caps), 6) if caps else 0.0
    # ความหน่วงที่จุดทำงานมาตรฐาน (เลือก arc ที่ช้าที่สุดของเซลล์)
    best = None
    for a in c["arcs"]:
        for tab in (a["rise"], a["fall"]):
            if tab is None or not tab.v:
                continue
            d = tab.lookup(OP_SLEW_NS, OP_LOAD_PF)
            if best is None or d > best:
                best = d
    rec["delay_ps"] = round(best * 1000, 2) if best is not None else None
    return rec


def lib_facts(lib, path, raw_path=None):
    import re as _re
    src = raw_path or path
    raw = _re.sub(r"/\*.*?\*/", " ", pathlib.Path(src).read_text(errors="replace"), flags=_re.S)
    raw = _re.sub(r"//[^\n]*", " ", raw)
    def grab(pat, default=None):
        m = _re.search(pat, raw)
        return m.group(1).strip() if m else default
    n_raw = len(list(_groups(raw, "cell")))
    # ไลบรารีบางตัว (SKY130 / IHP) มี "test_cell ()" ที่ไม่มีชื่อ อยู่ในกลุ่ม cell ด้วย
    # จึงต้องแยกออกมาให้ชัด ไม่เช่นนั้นตัวเลขจะหลอกว่าไลบรารีมีเซลล์ประหลาด
    n_test = len(list(_groups(raw, "test_cell")))
    named = [n for n, _ in _groups(raw, "cell") if n.strip()]
    # จำนวนเซลล์แยกตามตระกูล (ตัดหมายเลขขนาดท้ายออก) เช่น nand2_1/_2/_4/_8 -> nand2
    from collections import Counter
    fam = Counter()
    for n in named:
        short = n.split("/")[-1]
        if "sky130_fd_sc_hd__" in short:
            short = short.split("sky130_fd_sc_hd__")[-1]
        elif "sg13g2_" in short:
            short = short.split("sg13g2_")[-1]
        short = _re.sub(r"_X\d+$", "", short)
        short = _re.sub(r"_\d+$", "", short)
        fam[short] += 1
    return {
        "lib_file": pathlib.Path(path).name,
        "cells": len(lib.cells),
        "cells_raw": n_raw,
        "cells_test": n_test,
        "cells_named": len(named),
        "family_counts": dict(fam.most_common()),
        "time_unit": grab(r"time_unit\s*:\s*\"([^\"]+)\""),
        "voltage_unit": grab(r"voltage_unit\s*:\s*\"([^\"]+)\""),
        "current_unit": grab(r"current_unit\s*:\s*\"([^\"]+)\""),
        "leakage_power_unit": grab(r"leakage_power_unit\s*:\s*\"([^\"]+)\""),
        "capacitive_load_unit": grab(r"capacitive_load_unit\s*\(\s*[^,]+,\s*\"?([^\")]+)\"?"),
        "nom_voltage": grab(r"nom_voltage\s*:\s*([\d.]+)"),
        "nom_temperature": grab(r"nom_temperature\s*:\s*([-\d.]+)"),
        "delay_model": grab(r"delay_model\s*:\s*\"?([^\";]+)\"?"),
        "time_scale_to_ns": lib.time_scale,
        "cap_scale_to_pf": lib.cap_scale,
        "power_scale_to_nw": lib.power_scale,
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pdk", default=None)
    ap.add_argument("--corner", default=None)
    ap.add_argument("--json", default=None)
    args = ap.parse_args()

    reg = load_pdk()
    out = {"op_slew_ns": OP_SLEW_NS, "op_load_pf": OP_LOAD_PF, "pdks": {}}

    for pdk, e in reg.items():
        if pdk.startswith("_"):
            continue
        if args.pdk and pdk != args.pdk:
            continue
        corners = [args.corner] if args.corner else list(e["corners"])
        pdk_out = {}
        for corner in corners:
            path = ROOT / usable_lib(pdk, corner)
            if not path.exists():
                continue
            lib = parse_liberty(path)
            cells = {}
            for role, cname in (e.get("reference_cells") or {}).items():
                rep = cell_report(lib, cname)
                if rep:
                    cells[role] = rep
            # กำลังไฟรั่วของเซลล์อ้างอิง (อ่านจากข้อความดิบของไลบรารีเดิม)
            raw_lib = ROOT / e["corners"][corner]["lib"]
            import re as _re
            from sta import groups as _groups
            text = _re.sub(r"/\*.*?\*/", " ", raw_lib.read_text(errors="replace"), flags=_re.S)
            text = _re.sub(r"//[^\n]*", " ", text)
            by_name = {}
            for cn, cb in _groups(text, "cell"):
                by_name[cn.split("/")[-1]] = cb
            sizing = {}
            for tag, cname in (e.get("sizing_cells") or {}).items():
                rep = cell_report(lib, cname)
                if rep:
                    sizing[tag] = rep
            for store, mapping in ((cells, e.get("reference_cells") or {}),
                                   (sizing, e.get("sizing_cells") or {})):
                for role, cname in mapping.items():
                    body = by_name.get(cname)
                    if body is None:
                        continue
                    lp = list(_groups(body, "leakage_power"))
                    avg, lo, hi = leakage_power_nw(lp, lib.power_scale)
                    if avg is not None:
                        store.setdefault(role, {})["leakage_nw"] = avg
                        store[role]["leakage_min_nw"] = lo
                        store[role]["leakage_max_nw"] = hi
            pdk_out[corner] = {"facts": lib_facts(lib, path, ROOT / e["corners"][corner]["lib"]),
                                  "cells": cells, "sizing": sizing,
                                  "label": e["corners"][corner].get("label", corner),
                                  "voltage_v": e["corners"][corner].get("voltage_v"),
                                  "temperature_c": e["corners"][corner].get("temperature_c")}
        out["pdks"][pdk] = {"label": e["label"], "node_nm": e["node_nm"],
                            "vendor": e["vendor"], "corners": pdk_out}

    text = json.dumps(out, ensure_ascii=False, indent=2)
    if args.json:
        pathlib.Path(args.json).write_text(text, encoding="utf-8")
        print(f"เขียน {args.json}")
    else:
        print(text)


if __name__ == "__main__":
    main()
