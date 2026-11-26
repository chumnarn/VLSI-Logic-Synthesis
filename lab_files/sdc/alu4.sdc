# ============================================================================
#  alu4.sdc — ไฟล์ constraint ของโมดูล alu4 (ตามมาตรฐาน SDC)
# ---------------------------------------------------------------------------
#  ใช้เป้าหมายพื้นฐานเดียวกันทุก PDK (งวดนาฬิกา 10 ns) เพื่อให้เปรียบเทียบ
#  "พื้นที่/ความเร็ว" ของหน่วยคำนวณข้ามเทคโนโลยีได้ตรง ๆ
#  ส่วนเป้าหมายแบบ "ปิด timing ให้สูสุด" ของแต่ละ PDK อยู่ใน sdc/<pdk>/
# ============================================================================

set clk_period 10.0
create_clock -name clk -period $clk_period [get_ports clk]
set_clock_uncertainty -setup 0.2 [get_clocks clk]
set_clock_uncertainty -hold  0.05 [get_clocks clk]

# ข้อมูลเข้ามาช้ากว่าขอบนาฬิกา 1.0 ns
set_input_delay  -clock clk 1.0 [get_ports {op[*] a[*] b[*] en}]
set_input_delay  -clock clk 0.0 [get_ports rst_n]

# ผู้รับภายนอกต้องการผลลัพธ์ภายใน 1.0 ns หลังขอบนาฬิกา
set_output_delay -clock clk 1.0 [get_ports {y[*] zero carry}]
