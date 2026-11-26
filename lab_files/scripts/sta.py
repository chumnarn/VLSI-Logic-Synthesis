#!/usr/bin/env python3
"""
sta.py — การวิเคราะห์เวลาแบบสถิต (Static Timing Analysis) แบบย่อ
อ่านตาราง NLDM จากไฟล์ Liberty โดยตรง แล้วรายงานเส้นทางวงจรที่ช้าที่สุด

  python3 scripts/sta.py <top> <netlist.v> <lib.lib> [clock_period_ns] [sdc]
        python3 scripts/sta.py uart_tx netlist/uart_tx.v lib/usable/sky130_tt_usable.lib
        python3 scripts/sta.py uart_tx netlist/uart_tx.v lib/usable/sky130_tt_usable.lib \
                --sdc sdc/sky130/uart_tx.sdc --pdk sky130 --corner tt

ทำไมต้องเขียนเอง
----------------
Yosys รุ่นนี้ยังจัดการเซลล์ที่มีพารามิเตอร์ของไลบรารีไม่ได้ และเครื่องมือ STA
เชิงพาณิชย์ (PrimeTime / Tempus) ไม่มีให้ใช้ฟรี สคริปต์นี้จึงอ่านตาราง NLDM
จาก .lib เอง เพื่อให้ผู้เรียนเห็นกลไกภายในของการวิเคราะห์เวลาอย่างชัดเจน

สิ่งที่โปรแกรมนี้ "อ่าน" รู้จากไลบรารี (ไม่เดาชื่อเซลล์)
-----------------------------------------------------
  * เซลล์ใดเป็นฟล็อป/แลตช์      -> จาก group ff / latch
  * พินนาฬิกาของฟล็อปคือพินอะไร    -> จาก clocked_on
  * พินข้อมูล/พินควบคุมของฟล็อป   -> จาก next_state / clear / preset / enable
  * เวลาตั้งต้น (setup)            -> จาก timing type setup_* บนพินข้อมูล
  * เวลากู้ (recovery)             -> จาก timing type recovery_* บนพินควบคุม
  * หน่วยความจุ/เวลา/พลังงาน      -> จาก header ของไลบรารี

ขอบเขตและข้อจำกัด (ต้องเข้าใจก่อนใช้ตัดสินใจ)
----------------------------------------------
  * วิเคราะห์เฉพาะเส้นทาง reg-to-reg (setup) และ port-to-reg
  * ความจุของเน็ตประมาณจากความจุขาเข้าของเซลล์ที่ปลายทาง
    ยังไม่รวมความจุของสายสัญญาณจริง (ต้องรอขั้นวางผังจึงจะทราบ)
  * นาฬิกาสมมติ (ไม่มี clock skew, ไม่มี insertion delay, ไม่มี clock tree)
  * ไม่มีการตรวจ hold, ไม่มี multi-corner, ไม่มีการหน่วงเวลาแบบวงจร
  * ไม่คิด power

  => ตัวเลขที่ได้เป็น "ค่าประมาณก่อนวางผัง" (pre-layout estimate)
     ใช้เพื่อเปรียบเทียบแนวทางแก้ไขและการเรียนรู้ ไม่ใช่ตัวแทน STA เชิงพาณิชย์
"""
import argparse
import json
import pathlib
import re
import subprocess
import sys
from collections import defaultdict


# ============================================================ หน่วยของไลบรารี
TIME_SCALE = {"s": 1e9, "ms": 1e6, "us": 1e3, "ns": 1.0, "ps": 1e-3, "fs": 1e-6}
CAP_SCALE = {"f": 1e-3, "ff": 1e-3, "p": 1.0, "pf": 1.0,
             "n": 1e3, "nf": 1e3, "u": 1e6, "uf": 1e6}   # แปลงเป็น picofarad
POWER_SCALE = {"w": 1e9, "mw": 1e6, "uw": 1e3, "nw": 1.0, "pw": 1e-3, "fw": 1e-6}


def parse_unit(text, scale, default=1.0):
    """คืนตัวคูณที่ทำให้ค่าดิบของไลบรารีกลายเป็นหน่วยมาตรฐาน"""
    m = re.search(rf"([\d.]+)\s*({'|'.join(scale)})\b", (text or "").lower())
    if not m:
        return default
    return float(m.group(1)) * scale[m.group(2)]


# =============================================================== Liberty parsing
def strip_comments(t):
    t = re.sub(r"/\*.*?\*/", " ", t, flags=re.S)
    return re.sub(r"//[^\n]*", " ", t)


def brace(text, i):
    depth, j = 0, i
    while j < len(text):
        if text[j] == "{":
            depth += 1
        elif text[j] == "}":
            depth -= 1
            if depth == 0:
                return text[i + 1:j], j + 1
        j += 1
    raise ValueError("unbalanced")


def groups(body, kw):
    """Yield (name, inner_body) for every `kw (name) { ... }` in body."""
    for m in re.finditer(re.escape(kw) + r"\s*\(", body):
        depth, i = 1, m.end()
        while i < len(body) and depth:
            depth += (body[i] == "(") - (body[i] == ")")
            i += 1
        if i > len(body):
            continue
        name = body[m.end():i - 1].strip().strip('"')
        while i < len(body) and body[i].isspace():
            i += 1
        if i < len(body) and body[i] == "{":
            inner, i = brace(body, i)
            yield name, inner


def at(inner, key):
    m = re.search(re.escape(key) + r"\s*:\s*([^;]+);", inner)
    return m.group(1).strip().strip('"') if m else None


def nums(s):
    if not s:
        return []
    s = s.replace("\\", " ")
    return [float(x) for x in re.findall(r"-?\d+\.?\d*(?:[eE][-+]?\d+)?", s)]


def table_block(text, kw):
    """คืน (เนื้อหาตาราง, ชื่อ template) ของ `kw ("template") { ... }`

    ใช้การจับคู่วงเล็บปีกกลางจริง ไม่ใช่ regex non-greedy ซึ่งจะไปจับกับ
    index_1(...) ที่อยู่ข้างในแทน
    """
    m = re.search(re.escape(kw) + r"\s*(\(\s*([^)]*?)\s*\))?\s*\{", text)
    if not m:
        return None, None
    body, _ = brace(text, text.index("{", m.start()))
    return body, (m.group(2) or "").strip().strip('"')


class Table:
    """ตาราง NLDM 2 มิติ

    kind = "delay"      : index_1 = input slew (ns), index_2 = output load (pF)
    kind = "constraint" : index_1/index_2 = (clock slew, data slew) ตามลำดับที่
                          template ระบุ — แต่ละ PDK ใช้ลำดับต่างกัน
                          (SKY130: index_1=related/clock, IHP & Nangate45: index_1=constrained/data)
    """

    def __init__(self, body, lib, template_name):
        self.i1 = [0.0]
        self.i2 = [0.0]
        self.v = [[0.0]]
        self.kind = "delay"
        if not body:
            return
        m = re.search(r"index_1\s*\(([^)]*)\)", body)
        if m:
            self.i1 = nums(m.group(1))
        m = re.search(r"index_2\s*\(([^)]*)\)", body)
        if m:
            self.i2 = nums(m.group(1))
        m = re.search(r"values\s*\((.*?)\)\s*;", body, re.S)
        raw = nums(m.group(1)) if m else [0.0]
        n1, n2 = len(self.i1), len(self.i2)
        if n1 * n2 == len(raw) and n1 and n2:
            self.v = [raw[r * n2:(r + 1) * n2] for r in range(n1)]
        else:
            self.v = [[x] for x in raw]
            self.i1, self.i2 = [0.0], [0.0]

        var1, var2 = lib.template_vars(template_name)
        if var1 == "input_net_transition":
            self.kind = "delay"
            self.i1 = [x * lib.time_scale for x in self.i1]
            self.i2 = [x * lib.cap_scale for x in self.i2]
        elif var1 in ("related_pin_transition", "constrained_pin_transition"):
            self.kind = "constraint"
            self.i1 = [x * lib.time_scale for x in self.i1]
            self.i2 = [x * lib.time_scale for x in self.i2]
            # related คือ slew ของนาฬิกา, constrained คือ slew ของข้อมูล
            if var1 == "related_pin_transition":
                self.clock_first = True          # index_1 = clock, index_2 = data
            else:
                self.clock_first = False         # index_1 = data,  index_2 = clock
        self.clock_first = getattr(self, "clock_first", True)

    @staticmethod
    def _lerp(xs, ys, x):
        if len(xs) <= 1 or x <= xs[0]:
            return ys[0]
        if x >= xs[-1]:
            return ys[-1]
        for k in range(len(xs) - 1):
            if xs[k] <= x <= xs[k + 1]:
                d = xs[k + 1] - xs[k]
                w = 0.0 if d == 0 else (x - xs[k]) / d
                return ys[k] * (1 - w) + ys[k + 1] * w
        return ys[-1]

    def lookup(self, slew, load):
        """delay table: (input slew, output load)"""
        col = [self._lerp(self.i2, row, load) for row in self.v]
        return self._lerp(self.i1, col, slew)

    def lookup_constraint(self, clock_slew, data_slew):
        """constraint table: (clock slew, data slew) — สลับลำดับตาม template"""
        if self.kind != "constraint":
            return 0.0
        if len(self.i2) <= 1:
            x = clock_slew if self.clock_first else data_slew
            return self._lerp(self.i1, self.v[0], x)
        if self.clock_first:
            row = [self._lerp(self.i2, r, data_slew) for r in self.v]
            return self._lerp(self.i1, row, clock_slew)
        col = [self._lerp(self.i2, row, clock_slew) for row in self.v]
        return self._lerp(self.i1, col, data_slew)


class Lib:
    """ไลบรารี Liberty ที่ผ่านการแปลงหน่วยมาตรฐานแล้ว"""

    def __init__(self):
        self.cells = {}
        self.time_scale = 1.0
        self.cap_scale = 1.0
        self.power_scale = 1.0
        self.templates = {}
        self.name = ""

    def template_vars(self, name):
        return self.templates.get(name, ("input_net_transition", "total_output_net_capacitance"))


def parse_liberty(path):
    text = strip_comments(pathlib.Path(path).read_text(encoding="utf-8", errors="replace"))
    lib = Lib()
    lib.name = pathlib.Path(path).name

    lib.time_scale = parse_unit(at(text, "time_unit"), TIME_SCALE, 1.0)
    # capacitive_load_unit เขียนเป็น (ตัวคูณ, หน่วย) เช่น (1, ff) หรือ (1.0, "pf")
    m = re.search(r"capacitive_load_unit\s*\(\s*([\d.]+)\s*,\s*\"?([A-Za-z]+)\"?\s*\)",
                  text)
    if m:
        lib.cap_scale = float(m.group(1)) * CAP_SCALE.get(m.group(2).lower(), 1.0)
    else:
        lib.cap_scale = 1.0
    lib.power_scale = parse_unit(at(text, "leakage_power_unit"), POWER_SCALE, 1.0)

    for name, body in groups(text, "lu_table_template"):
        v1 = at(body, "variable_1")
        v2 = at(body, "variable_2")
        lib.templates[name] = (v1, v2)

    for cname, cbody in groups(text, "cell"):
        cname = cname.split("/")[-1]
        # test_cell () ของไลบรารี DFT ไม่มีชื่อ และไม่ใช่เซลล์จริง
        # ต้องข้ามไว้ ไม่เช่นนั้นจำนวนเซลล์จะเกินจริงไป 1 ตัว
        if not cname.strip():
            continue
        lib.cells[cname] = parse_cell(cname, cbody, lib)
    return lib


def pin_of(expr):
    """'!RESET_B' -> 'RESET_B',  'CLK' -> 'CLK'"""
    if not expr:
        return None
    m = re.search(r"[A-Za-z_][A-Za-z0-9_]*", expr)
    return m.group(0) if m else None


def parse_cell(name, body, lib):
    pins, cap, arcs = {}, {}, []
    setup, recovery, removal, hold = {}, {}, {}, {}
    area = at(body, "area")
    try:
        area = float(area) if area else 0.0
    except ValueError:
        area = 0.0

    for pname, pbody in groups(body, "pin"):
        direction = at(pbody, "direction")
        if direction not in ("input", "output"):
            continue
        pins[pname] = "in" if direction == "input" else "out"
        c = at(pbody, "capacitance")
        if c:
            try:
                cap[pname] = float(c) * lib.cap_scale
            except ValueError:
                pass
        for _tn, tbody in groups(pbody, "timing"):
            ttype = at(tbody, "timing_type") or ""
            rel = at(tbody, "related_pin")
            if not rel:
                continue
            if "setup" in ttype:
                r, _ = table_block(tbody, "rise_constraint")
                f, _ = table_block(tbody, "fall_constraint")
                setup[pname] = (Table(r, lib, None), Table(f, lib, None),
                                pin_of(rel))
                # ต้องรู้ว่า index ไหนคือ clock/data -> ใช้ template ของตาราง
                tmpl = _constraint_template(tbody, lib)
                setup[pname] = (Table(r, lib, tmpl), Table(f, lib, tmpl), pin_of(rel))
            elif "recovery" in ttype:
                r, tm = table_block(tbody, "rise_constraint")
                f, _ = table_block(tbody, "fall_constraint")
                recovery[pname] = max(Table(r, lib, tm).v[0][0], Table(f, lib, tm).v[0][0])
            elif "removal" in ttype:
                r, tm = table_block(tbody, "rise_constraint")
                f, _ = table_block(tbody, "fall_constraint")
                removal[pname] = max(Table(r, lib, tm).v[0][0], Table(f, lib, tm).v[0][0])
            elif "hold" in ttype:
                continue
            else:
                cr, ctm = table_block(tbody, "cell_rise")
                cf, _ = table_block(tbody, "cell_fall")
                rt, _ = table_block(tbody, "rise_transition")
                ft, _ = table_block(tbody, "fall_transition")
                if not cr and not cf:
                    continue
                arcs.append({
                    "rel": pin_of(rel), "out": pname,
                    "sense": at(tbody, "timing_sense") or "non_unate",
                    "type": ttype,
                    "rise": Table(cr, lib, ctm), "fall": Table(cf, lib, ctm),
                    "trise": Table(rt, lib, ctm), "tfall": Table(ft, lib, ctm),
                })

    # ---- ff / latch group: บอกว่าเซลล์นี้เก็บสถานะหรือไม่ และพินไหนทำอะไร ----
    clk_pin, ctrl = None, set()
    next_state = data_in = None
    seq = False
    for _gn, gb in groups(body, "ff"):
        seq = True
        next_state = next_state or at(gb, "next_state")
        for key in ("clocked_on", "clocked_on_also"):
            p = pin_of(at(gb, key))
            if p:
                clk_pin = clk_pin or p
                ctrl.add(p)
        for key in ("clear", "preset", "enable"):
            p = pin_of(at(gb, key))
            if p:
                ctrl.add(p)
        for p in ("SE", "SI", "SCE", "SCD", "CE"):
            if p in pins:
                ctrl.add(p)
    for _gn, gb in groups(body, "latch"):
        seq = True
        data_in = data_in or at(gb, "data_in")
        p = pin_of(at(gb, "enable"))
        if p:
            ctrl.add(p)
            clk_pin = clk_pin or p
        p = pin_of(at(gb, "clear"))
        if p:
            ctrl.add(p)

    data_pins = [p for p, d in pins.items() if d == "in" and p not in ctrl]
    return {
        "pins": pins, "cap": cap, "arcs": arcs, "area": area,
        "setup": setup, "recovery": recovery, "removal": removal,
        "seq": seq, "clk": clk_pin, "ctrl": ctrl, "data_pins": data_pins,
        "next_state": next_state, "data_in": data_in,
    }


def _constraint_template(tbody, lib):
    """หา template ของตาราง constraint เพื่อรู้ว่า index_1 คือ clock หรือ data"""
    for kw in ("rise_constraint", "fall_constraint"):
        m = re.search(re.escape(kw) + r"\s*\(\s*([^)]*?)\s*\)\s*\{", tbody)
        if m:
            return m.group(1).strip().strip('"')
    return None


# ================================================================== netlist graph
def load_netlist(top, verilog):
    """ยอนด์ yosys ให้ JSON ของ netlist (ไม่ต้องอ่าน liberty ซ้ำ —
    เราอ่านตาราง NLDM เองด้วย parse_liberty อยู่แล้ว)"""
    js = f"/tmp/{top}_sta.json"
    r = subprocess.run(["yosys", "-q", "-p",
                        f"read_verilog {verilog}; hierarchy -top {top}; "
                        f"flatten; write_json {js}"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit("yosys อ่าน netlist ไม่สำเร็จ:\n" + r.stderr[-1500:])
    return json.loads(pathlib.Path(js).read_text())


def direction(sense, in_rise, out_rise):
    """คืนทิศการเปลี่ยนสถานะที่พอร์ตออก เมื่อขาเข้าเปลี่ยนตามทิศที่กำหนด"""
    if sense == "positive_unate":
        return out_rise
    if sense == "negative_unate":
        return not out_rise
    return in_rise            # non_unate


def netname_map(mod):
    """yosys JSON ใช้เลข id ของเน็ต — แปลงกลับเป็นชื่อที่อ่านได้"""
    m = {}
    for nm, info in mod.get("netnames", {}).items():
        bits = info.get("bits", [])
        if not isinstance(bits, list):
            bits = [bits]
        for i, b in enumerate(bits):
            if isinstance(b, int):
                m[b] = nm if len(bits) == 1 else f"{nm}[{i}]"
    return m


def flat_conns(c, nmap):
    """แตกบัสเป็นพินเดี่ยว และแปลง id ของเน็ตเป็นชื่อ"""
    out = {}
    for pin, net in c["connections"].items():
        if isinstance(net, list) and len(net) == 1:
            net = net[0]          # เซลล์สเกลาร์: คงชื่อพินเดิม ไม่ต้องเติม [0]
        if isinstance(net, list):
            for i, b in enumerate(net):
                out[f"{pin}[{i}]"] = nmap.get(b, b) if isinstance(b, int) else b
        else:
            out[pin] = nmap.get(net, net) if isinstance(net, int) else net
    return out


# ================================================================== SDC reader
def parse_sdc(path):
    """อ่าน SDC แบบย่อ — รองรับคำสั่งที่จำเป็นต่อการวิเคราะห์เวลา

    รองรับตัวแปรแบบ SDC ด้วย:  set clk_period 20.0  /  create_clock -period $clk_period

    คำสั่งที่อ่านและนำไปใช้จริง
      create_clock          -> งวดนาฬิกา
      set_clock_uncertainty -> ความไม่แน่นอนของนาฬิกา (ลดเวลาที่ต้องการ)
      set_input_delay       -> เวลาที่ข้อมูลมาถึงพอร์ตนำเข้า
      set_output_delay      -> เวลาที่ผู้รับภายนอกยอมรับได้
      set_input_transition  -> slew เริ่มต้นของพอร์ตนำเข้า
      set_false_path        -> พอร์ตที่ไม่ต้องตรวจ (from / to)
    """
    txt = pathlib.Path(path).read_text(encoding="utf-8")
    txt = re.sub(r"#.*", "", txt)
    sdc = {"clock": None, "period": None, "uncert": 0.0,
           "in_delay": 0.0, "out_delay": 0.0, "port": None,
           "in_slew": None, "out_slew": None,
           "in_delay_ports": {}, "out_delay_ports": {},
           "false_from": [], "false_to": [],
           "lines": len([l for l in txt.splitlines() if l.strip()])}

    # ตัวแปรจากคำสั่ง set
    variables = {}
    for m in re.finditer(r"^\s*set\s+([A-Za-z_]\w*)\s+([-\d.]+)", txt, re.M):
        variables[m.group(1)] = m.group(2)
    sdc["variables"] = variables

    def expand(v):
        def rep(m):
            return variables.get(m.group(1), m.group(0))
        return re.sub(r"\$([A-Za-z_]\w*)", rep, v)

    txt = expand(txt)

    m = re.search(r"create_clock[^;]*?-period\s+([\d.]+)", txt)
    if m:
        sdc["period"] = float(m.group(1))
    m = re.search(r"create_clock[^;]*?-name\s+([\w/]+)", txt)
    if m:
        sdc["port"] = m.group(1).lstrip("\\")
    # --- set_clock_uncertainty ----------------------------------------------
    # ให้ความสำคัญกับค่าที่มี "-setup" ถ้ามี มิฉะนั้นเอาค่าแรกที่พบ
    unc_setup = unc_any = None
    for cm in re.finditer(r"set_clock_uncertainty([^;\n]*)", txt):
        body = cm.group(1)
        vm = re.search(r"([\d.]+)", body)
        if not vm:
            continue
        val = float(vm.group(1))
        if unc_any is None:
            unc_any = val
        if "-setup" in body and unc_setup is None:
            unc_setup = val
    if unc_setup is not None:
        sdc["uncert"] = unc_setup
    elif unc_any is not None:
        sdc["uncert"] = unc_any

    # --- set_input_delay / set_output_delay พร้อมรายชื่อพอร์ต -----------------
    def collect(cmd, store, default_key):
        for cm in re.finditer(rf"{cmd}[ \t]+([^;\n]*)", txt):
            body = cm.group(1)
            pm = re.search(r"get_ports\s*\{([^}]*)\}", body)
            head = body[:pm.start()] if pm else body
            vals = re.findall(r"([\d.]+)", head)
            if not vals:
                continue
            val = float(vals[0])
            ports = []
            if pm:
                ports = [p.strip() for p in pm.group(1).split() if p.strip()]
            else:
                pm = re.search(r"get_ports\s+(\S+)", body)
                if pm:
                    ports = [pm.group(1).strip().rstrip("]")]
            if not ports:
                sdc[default_key] = val
            for p in ports:
                store[p] = val

    collect("set_input_delay", sdc["in_delay_ports"], "in_delay")
    collect("set_output_delay", sdc["out_delay_ports"], "out_delay")

    # --- set_false_path ------------------------------------------------------
    for cm in re.finditer(r"set_false_path([^;\n]*)", txt):
        body = cm.group(1)
        for key, store in (("-from", sdc["false_from"]), ("-to", sdc["false_to"])):
            if key not in body:
                continue
            pm = re.search(r"get_ports\s*\{([^}]*)\}", body[key:])
            if pm:
                store.extend(p.strip() for p in pm.group(1).split() if p.strip())
            else:
                pm = re.search(r"get_ports\s+(\S+)", body[key:])
                if pm:
                    store.append(pm.group(1).strip().rstrip("]"))

    m = re.search(r"set_input_transition\s+([\d.]+)", txt)
    if m:
        sdc["in_slew"] = float(m.group(1))
    m = re.search(r"set_output_transition\s+([\d.]+)", txt)
    if m:
        sdc["out_slew"] = float(m.group(1))
    return sdc


# ==================================================================== การวิเคราะห์
LOAD_FLOOR_PF = 0.0005        # 0.5 fF — โหลดขั้นต่ำ (เทียบกับ index แรกของทุก PDK)


def analyse(design, lib, period, top, in_slew=0.050, sdc=None):
    mod = design["modules"].get(top) or next(iter(design["modules"].values()))
    IN_SLEW = in_slew
    sdc = sdc or {}
    in_delay_ports = sdc.get("in_delay_ports", {})
    out_delay_ports = sdc.get("out_delay_ports", {})
    false_from = set(sdc.get("false_from", []))
    false_to = set(sdc.get("false_to", []))

    def delay_for(name, store, default=0.0):
        """ค้น delay ของพอร์ต รองรับรูปแบบบัส เช่น tx_data[*]"""
        if name in store:
            return store[name]
        for k, v in store.items():
            if k.endswith("[*]"):
                base = k[:-3]
                if name == base or name.startswith(base + "["):
                    return v
        return default

    nmap = netname_map(mod)
    drv, load, nff, area = {}, defaultdict(float), 0, 0.0
    unknown = set()
    for cname, c in mod.get("cells", {}).items():
        info = lib.cells.get(c["type"])
        if not info:
            unknown.add(c["type"])
            continue
        if info["seq"]:
            nff += 1
        area += info["area"]
        conns = flat_conns(c, nmap)
        for pin, net in conns.items():
            kind = info["pins"].get(pin)
            if kind == "out":
                drv[net] = (cname, pin, conns, c["type"])
            elif kind == "in":
                load[net] += info["cap"].get(pin, 0.0)

    arrival, slew, rising, frm, state = {}, {}, {}, {}, {}

    for pname, p in mod.get("ports", {}).items():
        bits = p.get("bits", pname)
        if not isinstance(bits, list):
            bits = [bits]
        for i, b in enumerate(bits):
            if isinstance(b, int):
                nm = nmap.get(b, f"{pname}[{i}]")
            else:
                nm = b if isinstance(b, str) else f"{pname}[{i}]"
            if p["direction"] == "input":
                # เวลาที่ข้อมูลมาถึงพอร์ต = set_input_delay ของพอร์ตนั้น
                d = delay_for(pname, in_delay_ports, sdc.get("in_delay", 0.0))
                arrival[nm], slew[nm], rising[nm] = d, IN_SLEW, True
                state[nm] = 2

    def arc_best(ctype, inpin, in_slew, out_load, in_rise):
        """เลือก arc ที่ช้าที่สุดจากขาเข้านี้ -> (delay, out_slew, out_rise)"""
        info = lib.cells[ctype]
        best = (0.0, IN_SLEW, in_rise)
        for a in info["arcs"]:
            if a["rel"] != inpin:
                continue
            orise = direction(a["sense"], in_rise, True)
            tab = a["rise"] if orise else a["fall"]
            ttab = a["trise"] if orise else a["tfall"]
            if tab is None or not tab.v:
                continue
            d = tab.lookup(in_slew, out_load)
            sl = ttab.lookup(in_slew, out_load) if ttab and ttab.v else IN_SLEW
            if d > best[0]:
                best = (d, sl, orise)
        return best

    def drive(net):
        st = state.get(net, 0)
        if st == 2 or net not in drv or st == 1:
            return
        state[net] = 1
        cname, opin, conns, ctype = drv[net]
        info = lib.cells[ctype]
        out_load = max(load.get(net, 0.0), LOAD_FLOOR_PF)
        if info["seq"]:
            # จุดเริ่มต้นของเส้นทาง: เอาต์พุตของฟล็อป
            # เวลามาถึงเริ่มจากขอบนาฬิกา + เวลา clock-to-Q
            clk = info["clk"]
            d, sl, _r = arc_best(ctype, clk, IN_SLEW, out_load, True)
            arrival[net], slew[net], rising[net], frm[net] = d, sl, True, None
            state[net] = 2
            return
        best_tot, best_cand, bfrom = -1.0, (0.0, IN_SLEW, True), None
        for inpin, net_in in conns.items():
            if info["pins"].get(inpin) != "in":
                continue
            if inpin in info["ctrl"]:
                continue
            drive(net_in)
            cand = arc_best(ctype, inpin, slew.get(net_in, IN_SLEW),
                            out_load, rising.get(net_in, True))
            tot = arrival.get(net_in, 0.0) + cand[0]
            if tot > best_tot:
                best_tot, best_cand, bfrom = tot, cand, net_in
        if bfrom is None:
            arrival[net], slew[net], rising[net], frm[net] = 0.0, IN_SLEW, True, None
        else:
            arrival[net] = best_tot
            slew[net], rising[net], frm[net] = best_cand[1], best_cand[2], bfrom
        state[net] = 2

    for net in list(drv.keys()):
        drive(net)

    # ---- จุดปลายทาง: พินข้อมูลของฟล็อป (ตรวจ setup) ----
    def trace_start(net):
        """ไลย้อนกลับไปหาเน็ตต้นทางของเส้นทาง (พอร์ตอินพุต หรือ เอาต์พุตของฟล็อป)"""
        seen = set()
        while net is not None and net not in seen:
            seen.add(net)
            net = frm.get(net)
        return net

    worst_req, worst_net, worst_st, worst_cell = 0.0, None, 0.0, None
    ep = []
    skipped_fp = 0
    for cname, c in mod.get("cells", {}).items():
        ctype = c["type"]
        info = lib.cells.get(ctype)
        if not info or not info["seq"]:
            continue
        conns = flat_conns(c, nmap)
        for pin in info["data_pins"]:
            net = conns.get(pin)
            if net is None:
                continue
            st = 0.0
            if pin in info["setup"]:
                rt, ft, _rel = info["setup"][pin]
                d_slew = slew.get(net, IN_SLEW)
                st = max(rt.lookup_constraint(IN_SLEW, d_slew),
                         ft.lookup_constraint(IN_SLEW, d_slew))
            a = arrival.get(net, 0.0)
            # เส้นทางที่เริ่มจากพอร์ตที่ถูก set_false_path -from ตัดออก
            start = trace_start(net)
            if start in false_from:
                skipped_fp += 1
                continue
            ep.append((a + st, net, st, ctype, pin))
            if a + st > worst_req:
                worst_req, worst_net, worst_st, worst_cell = a + st, net, st, (ctype, pin)

    # ---- เส้นทางฟล็อป -> พอร์ตนำออก (ตรวจด้วย set_output_delay) -----------------
    out_paths = []
    for pname, pp in mod.get("ports", {}).items():
        if pp.get("direction") != "output":
            continue
        if pname in false_to:
            continue
        dly = delay_for(pname, out_delay_ports, sdc.get("out_delay", 0.0))
        bits = pp.get("bits", [])
        if not isinstance(bits, list):
            bits = [bits]
        for i, b in enumerate(bits):
            nm = nmap.get(b, f"{pname}[{i}]") if isinstance(b, int) else \
                (b if isinstance(b, str) else f"{pname}[{i}]")
            a = arrival.get(nm, 0.0)
            out_paths.append((a + dly, nm, a, dly, pname))

    # ---- ย้อนรอยเส้นทางวงจรที่ช้าที่สุด ----
    path, seen = [], set()
    net = worst_net
    while net is not None and net not in seen:
        seen.add(net)
        if net in drv:
            cname, opin, conns, ctype = drv[net]
            path.append((cname, ctype, opin, arrival[net]))
        else:
            path.append(("<port>", "PORT", net, arrival.get(net, 0.0)))
        net = frm.get(net)
    path.reverse()
    return {
        "arrival": arrival, "path": path, "ep": ep, "nff": nff,
        "crit": worst_req, "setup": worst_st, "top": top, "area": area,
        "endpoint": worst_cell, "unknown": unknown,
        "out_paths": out_paths, "skipped_fp": skipped_fp,
        "ncells": len(drv),
        "ncomb": sum(1 for c in mod.get("cells", {}).values()
                     if c["type"] in lib.cells and not lib.cells[c["type"]]["seq"]),
        "period": period, "in_slew": IN_SLEW,
    }


def main():
    ap = argparse.ArgumentParser(add_help=True, description="Static Timing Analysis แบบย่อ")
    ap.add_argument("top")
    ap.add_argument("netlist")
    ap.add_argument("lib")
    ap.add_argument("period", nargs="?", type=float, default=None)
    ap.add_argument("sdc", nargs="?", default=None)
    ap.add_argument("--sdc", dest="sdc_opt", default=None)
    ap.add_argument("--period", dest="period_opt", type=float, default=None)
    ap.add_argument("--pdk", default=None)
    ap.add_argument("--corner", default=None)
    args = ap.parse_args()

    sdc_path = args.sdc_opt or args.sdc
    period = args.period_opt or args.period

    sdc = parse_sdc(sdc_path) if sdc_path else None
    if sdc:
        if sdc.get("period"):
            period = sdc["period"]
        print(f" อ่าน constraint จากไฟล์ SDC: งวดนาฬิกา = {period:.3f} ns, "
              f"ความไม่แน่นอน = {sdc['uncert']:.3f} ns")
    if period is None:
        sys.exit("ต้องระบุงวดนาฬิกา (เป็นอาร์กิวเมนต์ที่ 4 หรือใส่ใน SDC)")
    unc = sdc["uncert"] if sdc else 0.0
    in_slew = (sdc.get("in_slew") if sdc else None) or 0.050

    lib = parse_liberty(args.lib)
    design = load_netlist(args.top, args.netlist)
    r = analyse(design, lib, period, args.top, in_slew, sdc)
    setup = r["setup"]
    data = r["crit"] - setup
    slack = period - unc - r["crit"]

    # เส้นทางฟล็อป -> พอร์ตนำออก (ใช้ set_output_delay)
    out_slack = None
    worst_out = None
    if r["out_paths"]:
        worst_out = max(r["out_paths"])
        out_slack = period - unc - worst_out[0]
        slack = min(slack, out_slack)

    print("=" * 70)
    print(f" รายงาน Static Timing Analysis  ·  top = {args.top}")
    if args.pdk:
        print(f" PDK = {args.pdk}" + (f"  ·  corner = {args.corner}" if args.corner else ""))
    print(f" ไลบรารี = {lib.name}")
    print("=" * 70)
    print(f"  เซลล์ทั้งหมด              : {len(design['modules'][args.top].get('cells', {}))}"
          f"   (ตรรกะ {r['ncomb']} / ฟล็อป {r['nff']})")
    print(f"  พื้นที่รวม (จาก Liberty)    : {r['area']:8.3f} um^2")
    print(f"  slew เริ่มต้นที่พอร์ตอินพุต  : {r['in_slew']:8.3f} ns")
    print(f"  ความหน่วงเส้นทางข้อมูล    : {data:8.3f} ns")
    print(f"  เวลาตั้งต้น (setup)        : {setup:8.3f} ns")
    print(f"  ความต้องการรวม            : {r['crit']:8.3f} ns")
    print(f"  ความไม่แน่นอนของนาฬิกา    : {unc:8.3f} ns")
    print(f"  งวดนาฬิกาที่กำหนด          : {period:8.3f} ns")
    print(f"  ------------------------------------------")
    print(f"  SLACK                     : {slack:+8.3f} ns   "
          f"{'ผ่าน' if slack >= 0 else 'ไม่ผ่าน'}")
    if out_slack is not None:
        print(f"    (เส้นทาง reg->port ที่พอร์ต {worst_out[4]}: "
              f"มาถึง {worst_out[2]:.3f} ns + output_delay {worst_out[3]:.3f} ns"
              f"  -> slack {out_slack:+.3f} ns)")
    print("=" * 70)
    print("  เส้นทางวงจรที่ช้าที่สุด (ทีละส่วน):")
    prev_a = 0.0
    for cname, ctype, opin, a in r["path"]:
        print(f"    {a:8.3f} ns  +{a - prev_a:6.3f}  {ctype:<42} {cname}")
        prev_a = a
    if r["endpoint"]:
        print(f"    endpoint: {r['endpoint'][0]} พิน {r['endpoint'][1]} "
              f"(setup {r['setup']:.3f} ns)")
    if r["skipped_fp"]:
        print(f"    (ข้าม {r['skipped_fp']} เส้นทางตาม set_false_path)")
    if r["unknown"]:
        print("  [คำเตือน] ไม่รู้จักเซลล์: " + ", ".join(sorted(r["unknown"])))
    print("=" * 70)


if __name__ == "__main__":
    main()
