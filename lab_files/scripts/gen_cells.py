#!/usr/bin/env python3
"""
gen_cells.py — สร้างโมเดล Verilog เชิงหน้าที่จากไฟล์ Liberty (.lib)

ใช้ประโยชน์: เมื่อต้องการจำลองระดับ gate (gate-level simulation) แต่ไม่มี
ไฟล์โมเดลเซลล์มาพร้อม PDK เครื่องมือนี้อ่านไฟล์ .lib แล้วสร้างโมเดล
Verilog แบบพฤติกรรม (behavioural) ให้ทุกเซลล์ที่ปรากฏในไลบรารี

  python3 scripts/gen_cells.py <lib.lib> <out.v>
  python3 scripts/gen_cells.py --pdk sky130 --corner tt --out rtl/cells/sky130_tt_cells.v

สิ่งที่โปรแกรมนี้ "อ่าน" รู้จากไลบรารี (ไม่เดาชื่อเซลล์)
-----------------------------------------------------
  * เซลล์ใดเป็นฟล็อป/แลตช์      -> จาก group ff / latch
  * พินนาฬิกาและพินควบคุม          -> จาก clocked_on / clear / preset / enable
  * พินเอาต์พุตหลักและเอาต์พุตเสริม -> จาก function ของพินเอาต์พุต
  * สมการ next_state               -> จาก ff group

หมายเหตุ: โมเดลที่สร้างเป็น "เชิงหน้าที่" เท่านั้น (ไม่มีค่า delay จริง)
จึงเหมาะสำหรับตรวจสอบว่า netlist ทำงานถูกต้องหรือไม่
แต่ "ไม่เหมาะ" กับการวัดเวลาจริง — การวัดเวลาต้องใช้ STA กับไฟล์ .lib
"""
import argparse
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


# ----------------------------------------------------------------- liberty parse
def strip_comments(text: str) -> str:
    text = re.sub(r"/\*.*?\*/", " ", text, flags=re.S)
    return re.sub(r"//[^\n]*", " ", text)


def brace_block(text: str, start: int):
    """text[start] must be '{'. Returns (body, index_after_matching_brace)."""
    assert text[start] == "{"
    depth, i = 0, start
    while i < len(text):
        if text[i] == "{":
            depth += 1
        elif text[i] == "}":
            depth -= 1
            if depth == 0:
                return text[start + 1:i], i + 1
        i += 1
    raise ValueError("unbalanced braces")


def parse_group(body: str, keyword: str):
    """Yield (name, inner_body) for every `keyword (name) { ... }` in body."""
    pat = re.compile(re.escape(keyword) + r"\s*\(")
    for m in pat.finditer(body):
        depth, i = 1, m.end()
        while i < len(body) and depth:
            depth += (body[i] == "(") - (body[i] == ")")
            i += 1
        if i > len(body):
            continue
        name = body[m.end():i - 1].strip().strip('"')
        while i < len(body) and body[i] in " \t\r\n":
            i += 1
        if i < len(body) and body[i] == "{":
            inner, i = brace_block(body, i)
            yield name, inner


def attr(inner: str, key: str):
    m = re.search(re.escape(key) + r"\s*:\s*([^;]+);", inner)
    return m.group(1).strip().strip('"') if m else None


def pin_of(expr):
    if not expr:
        return None
    m = re.search(r"[A-Za-z_][A-Za-z0-9_]*", expr)
    return m.group(0) if m else None


# ------------------------------------------------------------- function translate
_OPMAP = {"!": "~", "*": "&", "+": "|", "^": "^", "'": "^", "&": "&"}


def _operand_end(c: str) -> bool:
    return bool(c) and (c.isalnum() or c in "_)]")


def _operand_start(c: str) -> bool:
    return bool(c) and (c.isalnum() or c in "_([")


def to_verilog(expr: str) -> str:
    """Liberty boolean syntax -> Verilog expression.

    Liberty may write AND either as an explicit `&`, as `*`, or as a bare
    space between operands — so a naive whitespace->& substitution corrupts
    expressions that already contain `&`. Tokenise instead: a space run is
    only an implicit AND when it actually sits between two operands.

    ตัวอย่างจริงจากแต่ละ PDK
      SKY130 :  (!A) | (!B)      ->  (~A) | (~B)
      IHP    :  !(A*B)           ->  ~(A&B)
      IHP    :  (!S*A0)+(S*A1)  ->  (~S&A0)|(S&A1)
      Nangate:  (!A) & (!B)     ->  (~A) & (~B)
    """
    s = expr.strip()
    out, i, n = [], 0, len(s)
    while i < n:
        c = s[i]
        if c.isspace():
            j = i
            while j < n and s[j].isspace():
                j += 1
            prev = out[-1] if out else ""
            nxt = s[j] if j < n else ""
            if _operand_end(prev) and _operand_start(nxt):
                out.append("&")
            i = j
            continue
        out.append(_OPMAP.get(c, c))
        i += 1
    res = "".join(out)
    while "~~" in res:
        res = res.replace("~~", "~")
    # ค่าคงที่แบบเปล่า 0/1 ให้เขียนเป็น 1'b0 / 1'b1 ให้ชัดเจน
    res = re.sub(r"(?<![\w'])\b0\b(?![\w.'])", "1'b0", res)
    res = re.sub(r"(?<![\w'])\b1\b(?![\w.'])", "1'b1", res)
    return res


# ------------------------------------------------------------------- cell emitter
def node_list(group_name: str):
    """ชื่อ group ของ ff/latch เช่น  IQ","IQ_N  หรือ  IQ,IQN  -> ['IQ','IQ_N']"""
    parts = re.split(r"[,\s]+", group_name.replace('"', " "))
    return [p.strip() for p in parts if p.strip()]


def is_complement(a: str, b: str) -> bool:
    """IQ -> IQ_N หรือ IQN คือเอาต์พุตเสริม (ส่งกลับค่าตรงข้าม)"""
    if not a or not b or a == b:
        return False
    return b.startswith(a) and b[len(a):].lower() in ("_n", "n")


def emit_cell(name, inner, out):
    ffs = list(parse_group(inner, "ff"))
    latches = list(parse_group(inner, "latch"))
    if ffs or latches:
        emit_sequential(name, inner, ffs, latches, out)
    else:
        emit_combinational(name, inner, out)


def emit_combinational(name, inner, out):
    ins, outs = [], []
    for pname, pbody in parse_group(inner, "pin"):
        d = attr(pbody, "direction")
        if d == "input":
            if pname not in ins:
                ins.append(pname)
        elif d == "output":
            if pname not in [p for p, _ in outs]:
                outs.append((pname, attr(pbody, "function")))
    ins = [p for p in ins if p not in ("VDD", "VSS", "VPWR", "VGND")]
    outs = [(p, f) for p, f in outs if p not in ("VDD", "VSS", "VPWR", "VGND") and f]
    if not outs:
        return
    # ทริสเตต (ฟังก์ชันมีเครื่องหมาย ?) สร้างโมเดลเชิงพฤติกรรมไม่ได้
    # ข้ามไป เพราะจะทำให้ gate-level sim ผิดความหมาย
    if any("?" in (f or "") for _, f in outs):
        return
    # ฟังก์ชันที่อ้างถึง node ภายในของเซลล์ (เช่น IQ) ซึ่งไม่ใช่พินจริง
    # แปลว่าเป็นเซลล์ที่โครงสร้างพิเศษ (เช่น test cell ของ DFT) — ข้ามไป
    valid = set(ins) | {p for p, _ in outs}
    for _p, f in outs:
        for ident in re.findall(r"[A-Za-z_][A-Za-z0-9_]*", f or ""):
            if ident not in valid:
                return
    ports = ins + [p for p, _ in outs]
    out.append(f"module {name} ({', '.join(ports)});")
    if ins:
        out.append("  input  " + ", ".join(ins) + ";")
    out.append("  output " + ", ".join(p for p, _ in outs) + ";")
    for p, f in outs:
        out.append(f"  assign {p} = {to_verilog(f)};")
    out.append("endmodule")
    out.append("")


def emit_sequential(name, inner, ffs, latches, out):
    ins, outs, func = [], [], {}
    for pname, pbody in parse_group(inner, "pin"):
        d = attr(pbody, "direction")
        if d == "input":
            if pname not in ins:
                ins.append(pname)
        elif d == "output":
            if pname not in outs:
                outs.append(pname)
                func[pname] = attr(pbody, "function")

    ff_next = ff_clock = ff_clear = ff_preset = None
    for _gname, gbody in ffs:
        ff_next = ff_next or attr(gbody, "next_state")
        ff_clock = ff_clock or attr(gbody, "clocked_on")
        ff_clear = ff_clear or attr(gbody, "clear")
        ff_preset = ff_preset or attr(gbody, "preset")

    latch_enable = latch_data = latch_clear = None
    for _gname, gbody in latches:
        latch_enable = latch_enable or attr(gbody, "enable")
        latch_data = latch_data or attr(gbody, "data_in")
        latch_clear = latch_clear or attr(gbody, "clear")

    latched = bool(latches)
    data_expr = latch_data if latched else ff_next
    if latched and not ff_next:
        ff_next = latch_data

    # ---- แมป node ภายในของฟล็อป -> ชื่อพินเอาต์พุตจริง ------------------------
    nodes = []
    for gname, _ in (ffs + latches):
        nodes += node_list(gname)
    node_map = {}
    for p in outs:
        f = func.get(p)
        if f and f in nodes:
            node_map[f] = p
    primary = None
    if nodes and nodes[0] in node_map:
        primary = node_map[nodes[0]]
    elif outs:
        primary = outs[0]

    if not data_expr or not outs or not primary:
        return

    # แทนชื่อ node ภายใน (เช่น IQ) ด้วยชื่อพินจริง (เช่น Q) ในสมการ next_state
    expr = data_expr
    for node in sorted(nodes, key=len, reverse=True):
        pin = node_map.get(node)
        if pin and pin != node:
            expr = re.sub(rf"\b{re.escape(node)}\b", pin, expr)

    ins = [p for p in ins if p not in ("VDD", "VSS", "VPWR", "VGND")]
    outs = [p for p in outs if p not in ("VDD", "VSS", "VPWR", "VGND")]
    extra = [p for p in outs if p != primary]

    ports = ins + outs
    out.append(f"module {name} ({', '.join(ports)});")
    if ins:
        out.append("  input  " + ", ".join(ins) + ";")
    out.append(f"  output reg  {primary};")
    if extra:
        out.append("  output wire " + ", ".join(extra) + ";")
    for e in extra:                       # เอาต์พุตเสริม (Q_N) = ค่าตรงข้ามของหลัก
        node_e = func.get(e)
        if node_e and is_complement(nodes[0] if nodes else "", node_e):
            out.append(f"  assign {e} = ~{primary};")
        else:
            out.append(f"  assign {e} = ~{primary};   // TODO: ยังไม่รู้ความสัมพันธ์")

    clear_expr = (ff_clear or latch_clear)
    clear_expr = clear_expr.strip().strip("!^ ") if clear_expr else None
    clear_active_low = bool(clear_expr and ff_clear and ff_clear.strip()[0] in "!^")
    preset_expr = ff_preset.strip().strip("!^ ") if ff_preset else None
    preset_active_low = bool(ff_preset and ff_preset.strip()[0] in "!")

    # clocked_on : "CLK" -> posedge ;  "!CLK_N" -> negedge
    cs = (ff_clock or latch_enable or "").strip()
    neg = cs.startswith(("!", "^")) or cs.lower().startswith("negedge")
    clk_pin = pin_of(cs)
    if not clk_pin:
        return

    nxt = to_verilog(expr)

    # --- transparent latch: level-sensitive, no clock edge ---
    if latched:
        out.append("  always @* begin")
        if clear_expr:
            out.append(f"    if ({clear_expr} == 1'b{0 if clear_active_low else 1}) "
                       f"{primary} <= 1'b0;")
            out.append("    else")
        out.append(f"    if ({clk_pin}) {primary} <= {nxt};")
        out.append("  end")
        out.append("endmodule")
        out.append("")
        return

    edge = "negedge" if neg else "posedge"
    body = []
    if clear_expr and preset_expr:
        body.append(f"    if ({clear_expr} == 1'b{0 if clear_active_low else 1}) begin")
        body.append(f"      {primary} <= 1'b0;")
        body.append("    end else if (%s == 1'b%d) begin" %
                    (preset_expr, 0 if preset_active_low else 1))
        body.append(f"      {primary} <= 1'b1;")
        body.append("    end else begin")
        body.append(f"      {primary} <= {nxt};")
        body.append("    end")
    elif clear_expr:
        body.append(f"    if ({clear_expr} == 1'b{0 if clear_active_low else 1}) "
                    f"{primary} <= 1'b0;")
        body.append(f"    else {primary} <= {nxt};")
    else:
        body.append(f"    {primary} <= {nxt};")

    out.append(f"  always @({edge} {clk_pin}) begin")
    out.extend(body)
    out.append("  end")
    out.append("endmodule")
    out.append("")


def main():
    ap = argparse.ArgumentParser(description="สร้างโมเดลเซลล์ Verilog จาก Liberty")
    ap.add_argument("lib", nargs="?", help="ไฟล์ Liberty")
    ap.add_argument("out", nargs="?", help="ไฟล์ .v ที่จะเขียน")
    ap.add_argument("--pdk", help="ชื่อ PDK ใน pdk/pdk.json")
    ap.add_argument("--corner", help="ชื่อ corner")
    ap.add_argument("--out", dest="out_opt", help="ไฟล์ .v ที่จะเขียน")
    args = ap.parse_args()

    lib = args.lib
    out_path = args.out_opt or args.out

    if args.pdk:
        sys.path.insert(0, str(ROOT / "scripts"))
        from pdk import load, usable_lib
        reg = load()
        if args.pdk not in reg:
            sys.exit(f"ไม่รู้จัก PDK '{args.pdk}'")
        e = reg[args.pdk]
        corner = args.corner or e["default_corner"]
        if corner not in e["corners"]:
            sys.exit(f"ไม่รู้จัก corner '{corner}' ของ {args.pdk}")
        lib = str(ROOT / e["corners"][corner]["lib"])
        if not out_path:
            out_path = str(ROOT / "rtl" / "cells" /
                           f"{args.pdk}_{corner}_cells.v")

    if not lib or not out_path:
        print(__doc__)
        sys.exit(1)

    lib = pathlib.Path(lib)
    dst = pathlib.Path(out_path)
    text = strip_comments(lib.read_text(encoding="utf-8", errors="replace"))

    out = [
        "// ============================================================",
        "// โมเดลเซลล์เชิงหน้าที่ สร้างอัตโนมัติจาก Liberty",
        f"// แหล่งที่มา: {lib.name}",
        "// ใช้เพื่อ gate-level simulation เท่านั้น (ไม่มีค่า delay จริง)",
        "// ============================================================",
        "`timescale 1ns/1ps",
        "",
    ]
    n = 0
    seen = set()
    for cname, cbody in parse_group(text, "cell"):
        cname = cname.split("/")[-1]      # drop bus-branched variants
        if not cname:
            continue                        # test_cell () ของ DFT — ไม่ใช่เซลล์จริง
        if cname in seen:
            continue                        # เซลล์บางตัวถูกประกาศซ้ำในไลบรารี
        seen.add(cname)
        before = len(out)
        try:
            emit_cell(cname, cbody, out)
        except Exception:
            del out[before:]
            continue
        if len(out) > before:
            n += 1
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"generated {n} cell models -> {dst}")


if __name__ == "__main__":
    main()
