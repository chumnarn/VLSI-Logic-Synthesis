# ชุดไฟล์ประกอบแลป — VLSI Logic Synthesis

ทุกไฟล์ในชุดนี้ถูกใช้จริงในคู่มือ และผลลัพธ์ทุกตัวเลขที่ปรากฏในคู่มือ
มาจากการรันบนเครื่องมือเหล่านี้จริง

คู่มือนี้รองรับ **3 เทคโนโลยี** และ **4 มุม** (corner):

| PDK | โหมด | เทคโนโลยี | แรงดัน / อุณหภูมิ | เซลล์ดิบ → ใช้ได้ |
|---|---|---|---|---|
| `sky130` | `tt` | SKY130 high-density (130 nm) | 1.80 V / 25 °C | 452 → 392 |
| `ihp` | `typ` | IHP-SG13G2 (130 nm) | 1.20 V / 25 °C | 89 → 68 |
| `ihp` | `slow` | IHP-SG13G2 (130 nm) | 1.08 V / 125 °C | 89 → 68 |
| `ihp` | `fast` | IHP-SG13G2 (130 nm) | 1.32 V / −40 °C | 89 → 68 |
| `nangate45` | `typ` | Nangate45 (45 nm) | 1.10 V / 25 °C | 135 → 120 |

## โครงสร้าง

```
rtl/                       RTL ทั้งหมด
  counter4.v               แลป 1  ตัวนับ 4 บิต
  alu4.v                   แลป 3  หน่วยคำนวณ 4 บิต
  alu4_nod.v               แลป 5  เวอร์ชันที่ไม่มี default -> เกิด latch
  mult8.v                  แลป 4  ตัวคูณ 8x8 แบบโครงสร้าง (carry-ripple)
  mult8_beh.v              แลป 5  ตัวคูณ 8x8 แบบพฤติกรรม
  uart_tx.v                Capstone  ตัวส่ง UART 8N1
  cells/                   โมเดลเซลล์สำหรับ gate-level sim (สร้างอัตโนมัติ)
    sky130_cells.v  ihp_cells.v  nangate45_cells.v

tb/                       testbench
  counter4_tb.v            ใช้ได้ทั้งกับ RTL และ netlist
  uart_tx_tb.v             ใช้ได้ทั้งกับ RTL และ netlist

sdc/                       ไฟล์ constraint
  uart_tx.sdc              ใช้ได้ทุก PDK (งวดนาฬิกา 10 ns)
  alu4.sdc                 ใช้ได้ทุก PDK (งวดนาฬิกา 10 ns)
  sky130/mult8.sdc         SKY130   งวดนาฬิกา 4.40 ns
  ihp/mult8.sdc            IHP      งวดนาฬิกา 3.55 ns
  nangate45/mult8.sdc      Nangate45 งวดนาฬิกา 2.10 ns

pdk/pdk.json               ทะเบียน PDK — แก้ที่นี่ที่เดียวเพื่อเพิ่ม PDK หรือ corner

lib/                       ไลบรารีดิบของแต่ละ PDK/corner
lib/usable/                ไลบรารีที่ตัดเซลล์ dont_use แล้ว (สร้างอัตโนมัติ)

techmap/                   แผนที่แลตช์ของแต่ละ PDK (แปลง $_DLATCH_* เป็นเซลล์จริง)

scripts/
  pdk.py                   อ่านทะเบียน PDK (list / corners / get / default_corner)
  filter_lib.py            กรองเซลล์ dont_use ออกจากไลบรารี
  gen_cells.py             สร้างโมเดล Verilog ของเซลล์จากไลบรารี
  synth.sh                กระบวนการสังเคราะห์ (Yosys + ABC) รองรับทุก PDK
  sta.py                  การวิเคราะห์เวลาแบบสถิต อ่าน NLDM จาก .lib โดยตรง
  run_sim.sh              จำลองระดับ gate
  check_netlist.sh        ตรวจคุณภาพ netlist ก่อนส่งมอบ (หลาย PDK)
  measure_all.py          รันชุดวัดทั้งหมด -> logs/results.json
  lib_report.py           สรุปคุณสมบัติเซลล์อ้างอิง -> logs/lib_report.json
  inspect_lib.py          เครื่องมือสำรวจไลบรารี

netlist/<pdk>/             ผลลัพธ์ netlist ที่ได้จริง
logs/<pdk>/                log และรายงานจากการรันจริง
```

## วิธีใช้งาน

```bash
# 0) เตรียมไลบรารี (ครั้งเดียวต่อ PDK/corner)
python3 scripts/filter_lib.py sky130 tt
python3 scripts/filter_lib.py ihp   typ
python3 scripts/filter_lib.py ihp   slow
python3 scripts/filter_lib.py ihp   fast
python3 scripts/filter_lib.py nangate45 typ

# 1) สร้างโมเดลเซลล์ (ครั้งเดียวต่อ PDK)
python3 scripts/gen_cells.py --pdk sky130 --corner tt --out rtl/cells/sky130_cells.v
python3 scripts/gen_cells.py --pdk ihp   --corner typ --out rtl/cells/ihp_cells.v
python3 scripts/gen_cells.py --pdk nangate45 --corner typ --out rtl/cells/nangate45_cells.v

# 2) สังเคราะห์
chmod +x scripts/synth.sh
./scripts/synth.sh counter4 --pdk sky130
./scripts/synth.sh uart_tx  --pdk ihp --corner slow
./scripts/synth.sh mult8    --pdk sky130 --out mult8_fast --extra "-fast"
./scripts/synth.sh mult8    --pdk sky130 --out mult8_dff  --extra "-dff"

# 3) วิเคราะห์เวลา
python3 scripts/sta.py uart_tx netlist/sky130/uart_tx.v \
        lib/usable/sky130_tt_usable.lib --sdc sdc/uart_tx.sdc --pdk sky130 --corner tt
python3 scripts/sta.py mult8  netlist/ihp/mult8.v \
        lib/usable/ihp_typ_usable.lib --sdc sdc/ihp/mult8.sdc --pdk ihp --corner typ

# 4) จำลองระดับ gate
./scripts/run_sim.sh counter4 sky130
./scripts/run_sim.sh uart_tx  ihp slow

# 5) ตรวจสอบ netlist ก่อนส่งมอบ
./scripts/check_netlist.sh uart_tx sky130 tt

# 6) รันชุดวัดทั้งหมด (เขียน logs/results.json + logs/lib_report.json)
python3 scripts/measure_all.py
python3 scripts/lib_report.py --json logs/lib_report.json
```

## ผลการวัดจริง

### uart_tx (SDC ชุดเดียวกัน 10 ns ทุก PDK)

| PDK / มุม | เซลล์ | พื้นที่ (µm²) | หน่วง (ns) | slack (ns) | sim |
|---|---|---|---|---|---|
| SKY130 tt | 157 | 1368.813 | 1.527 | +6.833 | 6/6 |
| IHP typ | 173 | 2955.431 | 1.177 | +6.905 | 6/6 |
| IHP slow | 173 | 2955.431 | 1.855 | +6.364 | 6/6 |
| IHP fast | 173 | 2955.431 | 0.801 | +7.191 | 6/6 |
| Nangate45 typ | 163 | 292.866 | 0.400 | +7.542 | 6/6 |

### mult8 (เป้าหมายปิด timing ต่างกันตาม PDK)

| PDK | ปกติ | `-dff` (retiming) | `-fast` | แบบพฤติกรรม |
|---|---|---|---|---|
| SKY130 | 136 / 1171.123 / +0.168 | 136 / 1101.056 / +0.384 | 1019 / 5732.998 / **−0.645** | 259 / 2227.136 / +0.626 |
| IHP typ | 157 / 2177.129 / +0.245 | 154 / 2126.288 / +0.169 | 995 / 9903.751 / **−1.609** | 339 / 4103.719 / +0.448 |
| IHP slow | 157 / 2177.129 / **−1.081** | 154 / 2126.288 / **−1.149** | 1051 / 10293.961 / **−4.271** | 339 / 4103.719 / **−0.763** |
| Nangate45 | 150 / 223.174 / +0.228 | 173 / 242.858 / +0.307 | 999 / 1076.768 / **−0.112** | 338 / 446.348 / +0.355 |

รูปแบบ: เซลล์ / พื้นที่ µm² / slack ns

> **บทเรียนที่สำคัญที่สุดของชุดข้อมูลนี้**
> mult8 ที่มุม typical ของ IHP ผ่าน แต่ที่มุม slow **ไม่ผ่าน**
> วิเคราะห์มุมเดียวจึงไม่พอ — ต้องกวาดทุกมุมที่กำหนด

### counter4 / alu4

| PDK | counter4 เซลล์ | counter4 พื้นที่ | alu4 เซลล์ | alu4 พื้นที่ | alu4_nod เซลล์ | alu4_nod พื้นที่ |
|---|---|---|---|---|---|---|
| SKY130 | 22 | 192.685 | 64 | 462.944 | 72 | 549.277 |
| IHP | 22 | 390.096 | 71 | 885.389 | 74 | 1054.129 |
| Nangate45 | 31 | 48.678 | 76 | 100.282 | 80 | 108.528 |

`alu4_nod` คือเวอร์ชันที่ไม่มี default ใน `always` → เกิด latch
`scripts/check_netlist.sh` จะจับ latch ได้ด้วย

## ข้อจำกัดของ sta.py

- วิเคราะห์เส้นทาง reg→reg และ port→reg (ไม่มี hold check)
- ความจุของสายสัญญาณประมาณจากความจุขาเข้าของเซลล์ (ยังไม่รวม wire cap)
- นาฬิกาสมมติ (ไม่มี clock skew, ไม่มี insertion delay)
- ไม่คิด power
- รองรับ multi-corner ด้วยการรันซ้ำแยกทีละมุม (แต่ยังไม่ทำในไฟล์เดียว)

=> ใช้เพื่อการเรียนรู้และการเปรียบเทียบแนวทาง ไม่ใช่แทน STA เชิงพาณิชย์

## เครื่องมือที่ใช้

Yosys 0.23 · ABC (มากับ Yosys) · Python 3.11 · Icarus Verilog 11.0
