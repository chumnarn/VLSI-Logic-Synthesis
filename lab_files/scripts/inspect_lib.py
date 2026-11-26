#!/usr/bin/env python3
"""inspect_lib.py — สำรวจโครงสร้างไฟล์ Liberty ของ PDK (ใช้ตอนพอร์ตไป PDK ใหม่)"""
import re, sys, pathlib

def strip_comments(t):
    t = re.sub(r"/\*.*?\*/", " ", t, flags=re.S)
    return re.sub(r"//[^\n]*", " ", t)

def brace(text, i):
    depth, j = 0, i
    while j < len(text):
        if text[j] == "{": depth += 1
        elif text[j] == "}":
            depth -= 1
            if depth == 0: return text[i+1:j], j+1
        j += 1
    raise ValueError

def groups(body, kw):
    for m in re.finditer(re.escape(kw) + r"\s*\(", body):
        depth, i = 1, m.end()
        while i < len(body) and depth:
            depth += (body[i] == "(") - (body[i] == ")")
            i += 1
        name = body[m.end():i-1].strip().strip('"')
        while i < len(body) and body[i].isspace(): i += 1
        if i < len(body) and body[i] == "{":
            inner, i = brace(body, i)
            yield name, inner

def at(inner, key):
    m = re.search(re.escape(key) + r"\s*:\s*([^;]+);", inner)
    return m.group(1).strip().strip('"') if m else None

path = pathlib.Path(sys.argv[1])
text = strip_comments(path.read_text(encoding="utf-8", errors="replace"))

print(f"##### {path.name} #####")
print("--- top-level header attributes ---")
for k in ("time_unit","voltage_unit","current_unit","leakage_power_unit",
          "capacitive_load_unit","delay_model","default_inout_pin_cap",
          "default_input_pin_cap","default_output_pin_cap","default_max_transition",
          "nom_voltage","nom_temperature","default_fanout_load","slew_lower_threshold_pct_rise"):
    m = re.search(r"(?<![A-Za-z_])" + re.escape(k) + r"\s*(\([^)]*\))?\s*:\s*([^;]+);", text)
    if m: print(f"  {k}{m.group(1) or ''} = {m.group(2).strip()}")

print("--- include directives ---")
inc = re.findall(r'include\s*"([^"]+)"', text)
print("  ", inc[:10] if inc else "(none)")

print("--- lu_table_template ---")
for name, body in groups(text, "lu_table_template"):
    v1 = at(body, "variable_1"); v2 = at(body, "variable_2")
    print(f"  {name}: v1={v1} v2={v2}")

print("--- operating_conditions ---")
oc = list(groups(text, "operating_conditions"))
if oc:
    for name, body in oc[:8]:
        print(f"  {name}: process={at(body,'process')} volt={at(body,'voltage')} temp={at(body,'temperature')}")

cells = list(groups(text, "cell"))
print(f"--- cells: {len(cells)} total ---")
names = [n for n, _ in cells]
# classify
seq = [n for n, b in cells if re.search(r"\bff\b\s*\(", b) or re.search(r"\blatch\b\s*\(", b) or "ff_bank" in b]
print(f"  sequential-looking: {len(seq)}")
# group by prefix
import collections
pref = collections.Counter()
for n in names:
    pref[re.sub(r"[0-9]+$", "", n.split("/")[-1])] += 1
print("  --- name families (top 60) ---")
for k, v in pref.most_common(60):
    print(f"    {k:55s} x{v}")

def show(cellnames):
    for cname, cbody in cells:
        if cname.split("/")[-1] not in cellnames: continue
        print(f"\n=== CELL {cname} ===")
        for pname, pbody in groups(cbody, "pin"):
            d = at(pbody, "direction")
            cap = at(pbody, "capacitance")
            fn = at(pbody, "function")
            extra = ""
            if fn: extra = f" function=\"{fn}\""
            if cap: extra += f" cap={cap}"
            print(f"  pin {pname} dir={d}{extra}")
            for gn, gb in groups(pbody, "timing"):
                tp = at(gb, "timing_type"); rel = at(gb, "related_pin")
                rel2 = at(gb, "related_output_pin")
                print(f"    timing type={tp} related_pin={rel} related_out={rel2}")
                for kw in ("cell_rise","cell_fall","rise_constraint","fall_constraint"):
                    m = re.search(re.escape(kw) + r"\s*(\([^)]*\))?\s*\{", gb)
                    if m:
                        inner, _ = brace(gb, gb.index("{", m.start()))
                        i1 = re.search(r"index_1\s*\(([^)]*)\)", inner)
                        i2 = re.search(r"index_2\s*\(([^)]*)\)", inner)
                        print(f"      {kw}: i1={i1.group(1)[:70] if i1 else None} i2={i2.group(1)[:70] if i2 else None}")
        for gn, gb in groups(cbody, "ff"):
            print(f"  ff group {gn}: clocked_on={at(gb,'clocked_on')} next_state={at(gb,'next_state')} "
                  f"clear={at(gb,'clear')} preset={at(gb,'preset')} enable={at(gb,'enable')} "
                  f"clocked_on_also={at(gb,'clocked_on_also')}")
        for gn, gb in groups(cbody, "latch"):
            print(f"  latch group {gn}: enable={at(gb,'enable')} data_in={at(gb,'data_in')} clear={at(gb,'clear')}")

show(set(sys.argv[2:]) if len(sys.argv) > 2 else set())
