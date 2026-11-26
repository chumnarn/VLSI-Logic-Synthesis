---
title: "ติดตั้งเครื่องมือและชุดข้อมูลเทคโนโลยี"
part: "แลป 0"
lang: th
---

← [สารบัญ](README.md)

# ภาคที่ 2ภาคปฏิบัติ

เจ็ดแลปที่เรียงตามลำดับการทำงานจริง ตั้งแต่ติดตั้งเครื่องมือ ไปจนถึงการตรวจสอบ netlist ก่อนส่งมอบ ทุกแลปมีตัวเลขผลลัพธ์จริงที่วัดได้ ให้เทียบกับค่าที่คาดไว้ในคู่มือ

-   แลป 0  ·  ติดตั้งเครื่องมือและชุดข้อมูลเทคโนโลยี
-   แลป 1  ·  จาก RTL สู่ Netlist และอ่านรายงานครั้งแรก
-   แลป 2  ·  สำรวจไลบรารีเทคโนโลยีและ Timing Corner
-   แลป 3  ·  เขียน SDC อย่างถูกต้อง
-   แลป 4  ·  ปิด Timing Violation
-   แลป 5  ·  ลดพื้นที่และเพิ่มประสิทธิภาพ
-   แลป 6  ·  ตรวจสอบคุณภาพ Netlist ก่อนส่งมอบ

# ติดตั้งเครื่องมือและชุดข้อมูลเทคโนโลยี

*ภาคปฏิบัติ · แลป 0* · *เตรียมสภาพแวดล้อมให้พร้อมก่อนเริ่มสังเคราะห์ครั้งแรก*

**Lab 0** — *ใช้เวลาประมาณ 45–60 นาที · ไม่มีผลต่อคะแนน แต่ทำก่อนทุกคน*

## วัตถุประสงค์
- ติดตั้ง Yosys และ iverilog ให้ใช้งานได้
- ดาวน์โหลดชุดข้อมูลเทคโนโลยี ทั้งสามชุด — SKY130, IHP-SG13G2 และ Nangate45
- กรองเซลล์ที่ห้ามใช้ (dont_use) ออกจากไลบรารี
- สร้างโมเดลเซลล์สำหรับจำลองระดับ gate ของแต่ละเทคโนโลยี
- สร้างโครงสร้างโครงการและสคริปต์พื้นฐาน
- ตรวจสอบว่าทุกอย่างทำงานได้ ก่อนเริ่มแลปที่ 1

## 1. ติดตั้งเครื่องมือ

คู่มือนี้ใช้สองเครื่องมือหลัก เพราะเป็นโอเพนซอร์สที่ติดตั้งได้ทันที

| เครื่องมือ | หน้าที่ | วิธีติดตั้ง |
| --- | --- | --- |
| **Yosys** | สังเคราะห์ RTL เป็น netlist | `sudo apt install yosys` หรือ `pip install yosys` บน Windows |

ตารางที่ L0.1 — เครื่องมือที่ต้องมี

``` bash
$ yosys -V
Yosys 0.23 (git sha1 7ce5011c24e)

$ iverilog -V
Icarus Verilog version 11.0 (stable)

$ python3 --version
Python 3.11.2
```

> **ถ้าคุณมีเครื่องมือเชิงพาณิชย์อยู่แล้ว**
>
> แลปทั้งหมดในคู่มือนี้เขียนให้ทำได้บนเส้นทางโอเพนซอร์ส เพราะตัวเลขที่ได้จึงถูกตรวจสอบได้ทุกคน หากคุณต้องการทำซ้ำด้วย Design Compiler ใช้หลักการเดียวกันทุกขั้นตอน คำสั่งจะต่างกันเล็กน้อยตามที่แสดงในภาคผนวก ง

## 2. ดาวน์โหลดชุดข้อมูลเทคโนโลยี

คู่มือนี้ทำงานบน **ชุดข้อมูลเทคโนโลยีสามชุด** ที่เผยแพร่ภายใต้สัญญาอนุญาตเสรี แต่ละชุดอยู่คนละเทคโนโลยีและคนละโหลดดิบกัน ในทุกแลปเราจะ **สังเคราะห์แยกกันทีละ PDK** เพื่อให้เห็นว่าตัวเลขที่ต่างกันเกิดจากอะไรบ้าง
- [ ] SKY130 — sky130_fd_sc_hd เทคโนโลยี 130 nm ของ SkyWater/Google มุม typical (1.80 V, 25 °C)
- [ ] IHP-SG13G2 — sg13g2_stdcell Open Power PDK ของ IHP เทคโนโลยี 130 nm มีครบสามมุม (typ 1.20 V/25 °C, slow 1.08 V/125 °C, fast 1.32 V/−40 °C)
- [ ] Nangate45 — NangateOpenCellLibrary ไลบรารีอ้างอิง 45 nm ของ Nangate มุม typical (1.10 V, 25 °C)

``` bash
mkdir -p project/lib && cd project/lib

curl -LO https://raw.githubusercontent.com/\
The-OpenROAD-Project/OpenROAD-flow-scripts/\
master/flow/platforms/sky130hd/lib/\
sky130_fd_sc_hd__tt_025C_1v80.lib

# ตรวจสอบว่าได้ไฟล์จริง (ประมาณ 12.8 MB)
ls -lh sky130_fd_sc_hd__tt_025C_1v80.lib
```

``` bash
curl -LO https://raw.githubusercontent.com/\
The-OpenROAD-Project/OpenROAD-flow-scripts/\
master/flow/platforms/ihp-sg13g2/lib/\
sg13g2_stdcell_typ_1p20V_25C.lib

curl -LO https://raw.githubusercontent.com/\
The-OpenROAD-Project/OpenROAD-flow-scripts/\
master/flow/platforms/ihp-sg13g2/lib/\
sg13g2_stdcell_slow_1p08V_125C.lib

curl -LO https://raw.githubusercontent.com/\
The-OpenROAD-Project/OpenROAD-flow-scripts/\
master/flow/platforms/ihp-sg13g2/lib/\
sg13g2_stdcell_fast_1p32V_m40C.lib

# ตรวจสอบว่าได้ไฟล์จริง (ไฟล์ละประมาณ 1.7 MB)
ls -lh sg13g2_stdcell_*.lib
```

``` bash
curl -LO https://raw.githubusercontent.com/\
The-OpenROAD-Project/OpenROAD-flow-scripts/\
master/flow/platforms/nangate45/lib/\
NangateOpenCellLibrary_typical.lib

# ตรวจสอบว่าได้ไฟล์จริง (ประมาณ 6.7 MB)
ls -lh NangateOpenCellLibrary_typical.lib
```

> **ทำไมต้องมีหลายมุม**
>
> ไฟล์หนึ่งไฟล์คือ **มุม (corner)** หนึ่งมุมของเทคโนโลยี ซึ่งบอกว่า “ที่แรงดันและอุณหภูมินี้ วงจรจะช้าหรือเร็วแค่ไหน” IHP มีครบสามมุมเพราะเราจะใช้การวิเคราะห์หลายมุมในแลปที่ 6 ส่วน SKY130 และ Nangate45 ใช้มุม typical ล้วนในคู่มือนี้

## 3. กรองเซลล์ dont_use ออกจากไลบรารี

ไลบรารีจริงของทุก PDK มีเซลล์ที่ **ไม่ควรถูกเลือก** โดยเครื่องมือสังเคราะห์ เช่น เซลล์สำหรับระบบหลายโดเมนไฟเลี้ยง เซลล์สำหรับวงจรทดสอบแบบ DFT และเซลล์ probe สำหรับวัดสัญญาณ  
เครื่องมือสังเคราะห์ในคู่มือนี้ไม่มีกลไก `dont_use` แบบเดียวกับ Design Compiler เราจึงต้อง **กรองไลบรารีก่อน** ให้เหลือแต่เซลล์ที่ใช้งานได้จริง

``` bash
python3 scripts/filter_lib.py sky130 tt
python3 scripts/filter_lib.py ihp typ
python3 scripts/filter_lib.py ihp slow
python3 scripts/filter_lib.py ihp fast
python3 scripts/filter_lib.py nangate45 typ
```

> **เหตุผลที่ต้องกันเซลล์ออก — ต่างกันในแต่ละ PDK**
>
> **SKY130** — มีตระกูล `lpflow_*` ซึ่งเป็นเซลล์สำหรับระบบ **หลายโดเมนไฟเลี้ยง** (เช่น level shifter และ isolation cell ระหว่างโดเมนไฟเลี้ยงต่างกัน) รวมถึงเซลล์ `probe_p_*` / `probec_p_*` สำหรับแทรกจุดวัดสัญญาณ เซลล์เหล่านี้ไม่ใช่ตรรกะทั่วไป จึงไม่ควรโผล่ใน netlist  
> **IHP-SG13G2** — มี **scan-flop** (`sdfrbp*`, `sdfrbpq*`) และเซลล์ **clock-gating เฉพาะ** (`lgcp_1`, `slgcp_1`) ซึ่งออกแบบมาให้ทำงานร่วมกับวงจรทดสอบแบบ DFT นอกจากนี้ยังมีเซลล์เติมและแอนเทนนาที่ไม่ควรเลือกมาแมปตรรกะ  
> **Nangate45** — มี `TBUF_*` (tri-state buffer) ซึ่งต้องขับสัญญาณ enable และไม่เข้ากับการสังเคราะห์แบบ synchronous ทั่วไป รวมถึงเซลล์ fill, tap และ antenna ที่เป็นเซลล์เสริมของกระบวนการผลิต

> **จำนวนเซลล์ก่อนและหลังการกรอง**
>
> **SKY130**: 452 → **392** เซลล์  
> **IHP-SG13G2**: 89 → **68** เซลล์  
> **Nangate45**: 135 → **120** เซลล์  
> ไลบรารีที่ผ่านการกรองแล้วจะถูกเขียนไว้ที่ `lib/usable/_<corner>_usable.lib` และสคริปต์ `synth.sh` จะเลือกไฟล์นี้ให้อัตโนมัติ (ถ้ายังไม่มี สคริปต์จะเรียกกรองให้เองก่อนสังเคราะห์)

## 4. สร้างโมเดลเซลล์สำหรับจำลองระดับ gate

เพื่อจำลอง netlist ระดับ gate เราต้องมีโมเดล Verilog ของเซลล์แต่ละตัว ชุดข้อมูลที่ดาวน์โหลดมามีเฉพาะไลบรารี ไม่มีโมเดล Verilog มาให้  
เราจึงเขียนสคริปต์สร้างโมเดลจากไลบรารีโดยตรง สคริปต์เดียวใช้ได้กับทุก PDK เพียงบอกชื่อเทคโนโลยีและมุมเท่านั้น

``` text
import argparse, pathlib, re

# ... (ดูไฟล์เต็มในชุดไฟล์ประกอบแลป) ...

# แปลงนิพจน์ตรรกะจากรูปแบบ Liberty เป็น Verilog
def to_verilog(expr):
    """Liberty เขียน AND ได้ทั้งแบบ &, * และช่องว่าง
       การแทนที่ช่องว่างด้วย & ตรง ๆ จะทำให้นิพจน์ที่มี & แล้วผิดพลาด
       จึงต้องแยก token อย่างระมัดระวัง"""
    ...

# อ่านชื่อเซลล์และพินจากไฟล์ .lib ทุกตัว แล้วเขียนโมเดล
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pdk",    help="ชื่อ PDK ใน pdk/pdk.json")
    ap.add_argument("--corner", help="ชื่อ corner")
    ap.add_argument("--out",    help="ไฟล์ .v ที่จะเขียน")
    ...
    # เขียน rtl/cells/_cells.v
```

``` bash
cd project

python3 scripts/gen_cells.py --pdk sky130    --corner tt  --out rtl/cells/sky130_cells.v
python3 scripts/gen_cells.py --pdk ihp      --corner typ --out rtl/cells/ihp_cells.v
python3 scripts/gen_cells.py --pdk nangate45 --corner typ --out rtl/cells/nangate45_cells.v

# ผลลัพธ์
generated 410 cell models -> rtl/cells/sky130_cells.v
generated 74 cell models -> rtl/cells/ihp_cells.v
generated 119 cell models -> rtl/cells/nangate45_cells.v

# ตรวจว่าไฟล์คอมไพล์ผ่านจริง
iverilog -g2012 -o /tmp/cellchk rtl/cells/sky130_cells.v && \
  echo "ทุกโมเดลคอมไพล์ผ่าน"
```

> **ผลลัพธ์ที่ต้องได้**
>
> ไฟล์ `rtl/cells/_cells.v` ของแต่ละเทคโนโลยี ประกอบด้วยโมเดลเชิงหน้าที่ของเซลล์ — SKY130 410 ตัว IHP-SG13G2 74 ตัว และ Nangate45 119 ตัว เช่น `sky130_fd_sc_hd__nand2_1`, `sg13g2_nand2_1`, `NAND2_X1` รวมถึงฟล็อปของแต่ละชุด และคอมไพล์ผ่านโดยไม่มีข้อผิดพลาด  
> **โมเดลเหล่านี้เป็นเชิงหน้าที่เท่านั้น (ไม่มีค่า delay)** จึงใช้ตรวจสอบว่า netlist ทำงานถูกต้องหรือไม่ แต่ใช้วัดเวลาไม่ได้

> **ทำไมจำนวนโมเดลไม่เท่ากับจำนวนเซลล์หลังกรอง**
>
> `gen_cells.py` อ่าน **ไลบรารีดิบ** จึงได้โมเดลมากกว่า จำนวนเซลล์ที่ผ่านการกรองแล้ว (เช่น SKY130 ได้ 410 โมเดล แต่ไลบรารีที่ใช้สังเคราะห์จริงมีเพียง 392 เซลล์) และบางเซลล์ในไลบรารีเป็นเซลล์พิเศษที่สร้างโมเดลเชิงหน้าที่ไม่ได้ จึงถูกข้ามไป  
> ไม่เป็นไร เพราะ netlist ที่สังเคราะห์ได้จะมีแต่เซลล์ที่ผ่านการกรองเท่านั้น

## 5. เขียนสคริปต์สังเคราะห์

สคริปต์นี้จะถูกใช้ตลอดทุกแลปที่เหลือ เวอร์ชันนี้รองรับการเลือกเทคโนโลยีและมุมได้จากบรรทัดคำสั่ง จึงใช้สคริปต์เดียวกันสังเคราะห์ทั้งสาม PDK ได้

``` text
#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

# --- ตัวเลือกบนบรรทัดคำสั่ง ---
TOP=""; PDK="sky130"; CORNER=""
RTL=""; EXTRA=""; NAME=""

while [ $# -gt 0 ]; do
  case "$1" in
    --pdk)    PDK="${2:?ต้องมีชื่อ PDK}";        shift 2 ;;
    --corner) CORNER="${2:?ต้องมีชื่อ corner}";    shift 2 ;;
    --rtl)    RTL="${2:?ต้องมีชื่อไฟล์}";       shift 2 ;;
    --extra)  EXTRA="${2:?ต้องมีค่า}";             shift 2 ;;
    --out)    NAME="${2:?ต้องมีชื่อไฟล์ผลลัพธ์}"; shift 2 ;;
    *)  [ -z "$TOP" ] && TOP="$1"; shift ;;
  esac
done

# --- เลือกไลบรารีที่ผ่านการกรอง dont_use แล้ว ---
[ -z "$CORNER" ] && CORNER=$(python3 scripts/pdk.py default_corner "$PDK")
LIB=$(python3 scripts/pdk.py get "$PDK" "$CORNER" usable_lib)

mkdir -p "netlist/$PDK" "logs/$PDK"
NAME="${NAME:-$TOP}"
NET="netlist/$PDK/${NAME}.v"
```

``` tcl
yosys -l "$LOG" -p "
  read_liberty -lib $LIB
  read_verilog -sv $RTL
  hierarchy -check -top $TOP
  proc
  opt_expr
  opt_clean
  fsm
  opt
  techmap
  opt -full
  dfflibmap -liberty $LIB
  abc -liberty $LIB $EXTRA          # รอบที่ 1
  opt_clean
  techmap
  opt -full
  abc -liberty $LIB $EXTRA          # รอบที่ 2
  opt_clean -purge
  write_verilog -noattr $NET
  tee -o logs/$PDK/${NAME}_stat.txt stat -liberty $LIB
  check -noinit
"
```

> **ทำไมต้องรัน ABC สองรอบ**
>
> รอบแรก ABC แมปตรรกะที่เหลืออยู่ในรูปแบบ gate พื้นฐานให้เป็นเซลล์จริงของไลบรารี แต่มีเซลล์ **coarse-grain** บางตัว (เช่น `$mux` หรือฟล็อปที่ยังไม่ถูกแมป) ค้างอยู่ เพราะ ABC มองเห็นเฉพาะตรรกะสองอินพุตขึ้นไป  
> รอบที่สองจึงทำ `techmap` อีกครั้งเพื่อแตกเซลล์ค้างเหล่านั้น แล้วเรียก ABC ซ้ำ เพื่อแปลงส่วนที่เหลือให้กลายเป็นเซลล์จริงของไลบรารีทั้งหมด  
> **ถ้าไม่มีรอบที่สอง** ไฟล์ netlist จะมีเซลล์ภายในของ Yosys (ขึ้นต้นด้วย `$`) ปนอยู่ ซึ่งไม่ใช่ netlist ระดับ gate ที่สมบูรณ์ และจำลองระดับ gate ไม่ได้

> **ข้อควรระวังเรื่องพอร์ตของ netlist**
>
> คำสั่ง `splitnets -ports` ที่อยู่ในสูตรมาตรฐาน จะแยกพอร์ตแบบบิตออกเป็นบิตเดี่ยว เช่น `tx_data[0]` … `tx_data[7]` ทำให้ testbench เดิมเชื่อมต่อไม่ได้ คู่มือนี้จึง **ไม่ใช้** คำสั่งนี้ เพื่อให้ gate-level simulation เชื่อมต่อได้ตรง ๆ

## 6. ทดสอบว่าทุกอย่างพร้อม

สร้างไฟล์ทดสอบง่าย ๆ แล้วสังเคราะห์:

``` verilog
// rtl/counter4.v — ตัวนับ 4 บิต นับขึ้น/ลง พร้อมสัญญาณ enable
module counter4 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       en,
    input  wire       up,
    output reg  [3:0] count,
    output wire       carry
);
    assign carry = up & (count == 4'hF);

    always @(posedge clk) begin
        if (!rst_n)  count <= 4'h0;
        else if (en) count <= up ? (count + 4'h1) : (count - 4'h1);
    end
endmodule
```

``` bash
chmod +x scripts/synth.sh
./scripts/synth.sh counter4 --pdk sky130

# ผลลัพธ์ที่ต้องเห็น
==============================================================
 เสร็จสิ้น: netlist/sky130/counter4.v
 PDK=sky130 corner=tt  lib=lib/usable/sky130_tt_usable.lib
 log: logs/sky130/counter4.log
==============================================================

# ตรวจว่า netlist ถูกสร้างจริง
ls -lh netlist/sky130/counter4.v
```

``` bash
# แต่ละครั้งได้ netlist คนละโฟลเดอร์ จึงเทียบกันได้โดยไม่ชนกัน
./scripts/synth.sh counter4 --pdk sky130
./scripts/synth.sh counter4 --pdk ihp
./scripts/synth.sh counter4 --pdk nangate45

# ดูรายการ PDK และมุมที่รองรับ
python3 scripts/pdk.py list
python3 scripts/pdk.py corners sky130
```

## 7. ตรวจสอบว่า netlist ทำงานเหมือน RTL

``` bash
# ต้องมี testbench ที่ใช้ได้ทั้งกับ RTL และ netlist
iverilog -g2012 -DGATE_LEVEL -o /tmp/sim_gl \
    rtl/cells/sky130_cells.v netlist/sky130/counter4.v tb/counter4_tb.v
vvp /tmp/sim_gl

# หรือใช้สคริปต์ที่เตรียมไว้ (เลือก PDK ได้)
./scripts/run_sim.sh counter4 sky130
./scripts/run_sim.sh counter4 nangate45
```

> **รูปแบบ testbench ที่ใช้ได้ทั้งสองทาง**
>
> ใช้ `ifdef` เพื่อสลับการเรียกโมดูล เพราะ netlist ไม่มีพารามิเตอร์แล้ว

``` text
`ifdef GATE_LEVEL
    // netlist ไม่มีพารามิเตอร์ (ถูกตรึงค่าไว้แล้ว)
    counter4 dut ( .clk(clk), .rst_n(rst_n), .en(en),
                   .up(up), .count(count), .carry(carry) );
`else
    counter4 dut ( .clk(clk), .rst_n(rst_n), .en(en),
                   .up(up), .count(count), .carry(carry) );
`endif
```

## 8. ผลการจำลองและผลลัพธ์อ้างอิงของแลป 0

``` text
=========================================
 Counter4 testbench
=========================================
=========================================
 PASS : 28/28 cases
=========================================
```

| เทคโนโลยี | ไลบรารีที่ใช้ | จำนวนเซลล์ | พื้นที่ (µm²) | ความหน่วง (ns) | เวลาตั้งต้น (ns) |
| --- | --- | --- | --- | --- | --- |
| **SKY130** sky130_fd_sc_hd | lib/usable/sky130_tt_usable.lib | **22** | 192.685 | 0.919 | 0.108 |

ตารางที่ L0.2 — ผลที่ควรได้เมื่อทำถูกต้อง (counter4)

> **อ่านตาราง L0.2 อย่างไร**
>
> ทั้งสามเทคโนโลยีสังเคราะห์วงจรเดียวกันได้จำนวนเซลล์ในช่วงเดียวกัน (22–31 เซลล์) เพราะ RTL เป็นตัวเดียวกัน แต่ **พื้นที่ต่างกันหลายเท่า** เพราะแต่ละเทคโนโลยีมีขนาดเซลล์และความหนาแกนต่างกัน ในขณะที่ความหน่วงต่างกันเพราะความเร็วของทรานซิสเตอร์ต่างกัน  
> รายละเอียดของการเปรียบเทียบทั้งสามชุดอยู่ในแลปที่ 1

> **ถ้าตัวเลขไม่ตรงกัน**
>
> เวอร์ชันของเครื่องมือที่ต่างกันอาจให้ผลต่างกันเล็กน้อย ให้เทียบ “รูปแบบ” ของผลลัพธ์ ไม่ใช่ตัวเลขเป๊ะ ๆ เช่น จำนวนเซลล์อาจต่างกัน 1–2 ตัว แต่พื้นที่และการจำแนกเซลล์ต้องสมเหตุสมผล  
> ถ้าต่างกันมาก แสดงว่ามีขั้นตอนใดผิดไป เช่น ลืมกรองเซลล์ `dont_use` หรือสังเคราะห์ด้วยไลบรารีคนละมุม

## คำถามท้ายแลป

1.  เซลล์ที่สังเคราะห์ได้ใน netlist ของคุณมีกี่ตัว และอยู่ในตระกูลใดบ้าง แต่ละเทคโนโลยีต่างกันอย่างไร
2.  ถ้าไฟล์ `.lib` ที่ระบุผิดทาง คำสั่ง `stat` จะรายงานพื้นที่อย่างไร และทำไม
3.  ทำไมแต่ละ PDK ต้องกันเซลล์คนละชนิดออก และถ้าไม่กันออกจะเกิดอะไรขึ้นกับ netlist
4.  โมเดลเซลล์ที่เราสร้างจาก Liberty มีข้อจำกัดอะไร และมีผลต่อการทดสอบอย่างไร
5.  ทำไมต้องแยกโฟลเดอร์ `netlist/` ออกจาก `rtl/`
6.  ถ้าเปลี่ยนมาใช้ Design Compiler ต้องเปลี่ยนสคริปต์ตรงไหนบ้าง และอะไรที่ไม่ต้องเปลี่ยน
