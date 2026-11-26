# VLSI Logic Synthesis: From RTL to Gate-Level Netlist

คู่มือประกอบการอบรมฉบับภาษาไทย — จาก RTL จนถึง gate-level netlist

ฉบับนี้มีทั้งภาคทฤษฎี (12 บท) ภาคปฏิบัติ (7 แลป) โครงการ Capstone (UART TX) และภาคผนวกอ้างอิง

ทุกตัวเลขในเอกสารมาจากการรันเครื่องมือจริง (Yosys + ABC + SKY130 / IHP-SG13G2 / Nangate45) ดูรายละเอียดที่หัวข้อ “ผลลัพธ์อ้างอิง” ของแต่ละแลป

> ฉบับ PDF มีแผนภาพ SVG และการจัดหน้าแบบสิ่งพิมพ์ หากต้องการดูภาพประกอบ ให้เปิดฉบับ PDF

---

## สารบัญ

| # | หัวข้อ | ไฟล์ |
| --- | --- | --- |
| 1 | ส่วนนำ — คู่มือนี้ให้อะไรคุณ และใช้อย่างไร | [00-introduction.md](00-introduction.md) |
| 2 | บทที่ 1 — ทำไมต้องมี Logic Synthesis | [01-why-logic-synthesis.md](01-why-logic-synthesis.md) |
| 3 | บทที่ 2 — RTL ที่สังเคราะห์ได้และแบบจำลองการตัดสินใจ | [02-synthesisable-rtl.md](02-synthesisable-rtl.md) |
| 4 | บทที่ 3 — เทคโนโลยีไลบรารี: .lib / .lef / .gdb และมุมมองกระบวนการ | [03-technology-libraries.md](03-technology-libraries.md) |
| 5 | บทที่ 4 — กระบวนการสังเคราะห์ทั้งสาย | [04-synthesis-flow.md](04-synthesis-flow.md) |
| 6 | บทที่ 5 — การเพิ่มประสิทธิภาพระดับ Boolean | [05-boolean-optimization.md](05-boolean-optimization.md) |
| 7 | บทที่ 6 — การเพิ่มประสิทธิภาพระดับ Sequential | [06-sequential-optimization.md](06-sequential-optimization.md) |
| 8 | บทที่ 7 — การทำ Technology Mapping ลงเซลล์จริง | [07-technology-mapping.md](07-technology-mapping.md) |
| 9 | บทที่ 8 — การพัฒนา Constraint: SDC ทั้งสี่ระดับ | [08-constraints-sdc.md](08-constraints-sdc.md) |
| 10 | บทที่ 9 — การวิเคราะห์เวลาแบบสถิต (STA) | [09-static-timing-analysis.md](09-static-timing-analysis.md) |
| 11 | บทที่ 10 — การปิด Timing และการลดพื้นที่/กำลังไฟ | [10-timing-closure.md](10-timing-closure.md) |
| 12 | บทที่ 11 — DFM, DFT, ECO และการส่งมอบ Netlist | [11-dfm-dft-eco.md](11-dfm-dft-eco.md) |
| 13 | บทที่ 12 — เครื่องมือและ Flow ที่ใช้ในงานจริง | [12-tools-and-flows.md](12-tools-and-flows.md) |
| 14 | แลป 0 — ติดตั้งเครื่องมือและชุดข้อมูลเทคโนโลยี | [13-lab-00-setup.md](13-lab-00-setup.md) |
| 15 | แลป 1 — จาก RTL สู่ Netlist และอ่านรายงานครั้งแรก | [14-lab-01-rtl-to-netlist.md](14-lab-01-rtl-to-netlist.md) |
| 16 | แลป 2 — สำรวจไลบรารีเทคโนโลยีและ Timing Corner | [15-lab-02-library.md](15-lab-02-library.md) |
| 17 | แลป 3 — เขียน SDC อย่างถูกต้อง | [16-lab-03-sdc.md](16-lab-03-sdc.md) |
| 18 | แลป 4 — ปิด Timing Violation | [17-lab-04-timing-closure.md](17-lab-04-timing-closure.md) |
| 19 | แลป 5 — ลดพื้นที่และเพิ่มประสิทธิภาพ | [18-lab-05-area.md](18-lab-05-area.md) |
| 20 | แลป 6 — ตรวจสอบคุณภาพ Netlist ก่อนส่งมอบ | [19-lab-06-netlist-qc.md](19-lab-06-netlist-qc.md) |
| 21 | Capstone — สังเคราะห์ UART TX จาก RTL สู่ Netlist | [20-capstone-uart-tx.md](20-capstone-uart-tx.md) |
| 22 | ภาคผนวก — เอกสารอ้างอิง | [21-appendices.md](21-appendices.md) |

---

## วิธีใช้เอกสารนี้

1. อ่านบททฤษฎีก่อน แล้วค่อยทำแลปที่เกี่ยวข้อง
2. ทำแลปตามลำดับ แต่ละแลปต่อยอดผลจากแลปก่อนหน้า
3. ตอบคำถามท้ายแลปทุกข้อ — นี่คือสิ่งที่ผู้สอบและผู้ตรวจงานจริงถาม
4. เก็บ log และรายงานทุกครั้งที่สังเคราะห์

## การรันแลปด้วยตัวเอง

```bash
unzip lab-files.zip -d vlsilab && cd vlsilab

# สร้างโมเดลเซลล์ (ครั้งเดียว)
python3 scripts/gen_cells.py lib/nangate45_typ.lib rtl/Nangate45_cells.v

# สังเคราะห์
chmod +x scripts/synth.sh && ./scripts/synth.sh uart_tx

# วิเคราะห์เวลา
python3 scripts/sta.py uart_tx netlist/uart_tx.v lib/nangate45_typ.lib 10.0 sdc/uart_tx.sdc

# ตรวจสอบด้วย gate-level simulation
iverilog -g2012 -DGATE_LEVEL -o /tmp/sim_gl \
    rtl/Nangate45_cells.v netlist/uart_tx.v tb/uart_tx_tb.v && vvp /tmp/sim_gl
```

## ผลลัพธ์อ้างอิง

| โมดูล | เซลล์ | พื้นที่ (µm²) | เวลา (ns) | หมายเหตุ |
| --- | ---: | ---: | ---: | --- |
| counter4 | 31 | 46.816 | 0.242 | gate-level sim ผ่าน 28/28 |
| alu4 | 76 | 100.282 | 0.213 | slack +4.601 ns @ 5 ns |
| mult8 (โครงสร้าง) | 150 | 223.174 | 0.732 | retiming → 0.655 ns, พื้นที่ +8.8% |
| mult8 (พฤติกรรม) | — | 446.348 | 0.606 | ใหญ่กว่า 2 เท่า เร็วกว่า 17% |
| **uart_tx (Capstone)** | **163** | **292.866** | **0.390** | slack +9.373 ns, sim ผ่าน 6/6 |

---

## ข้อจำกัด

เครื่องมือ `sta.py` เป็นเครื่องมือประกอบการเรียนรู้ — วิเคราะห์เฉพาะเส้นทาง reg-to-reg ที่มุม typical ประมาณความจุสายจากความจุขาเข้าของเซลล์ ไม่มีการตรวจ hold และไม่มี multi-corner ตัวเลขเวลาทั้งหมดเป็นค่าประมาณก่อนวางผัง ไม่รวมความจุของสายสัญญาณ
