#!/usr/bin/env bash
# ============================================================================
#  synth.sh — เรียก Yosys สังเคราะห์ RTL ให้เป็น gate-level netlist
#  ใช้ร่วมกันทุกแลปในคู่มือนี้ และรองรับ PDK ได้หลายเทคโนโลยี
#
#  วิธีใช้:
#    ./scripts/synth.sh <TOP> [--pdk <ชื่อ>] [--corner <ชื่อ>]
#                         [--rtl <ไฟล์>] [--extra "<ตัวเลือก abc>"]
#
#  ตัวอย่าง:
#    ./scripts/synth.sh counter4 --pdk sky130
#    ./scripts/synth.sh uart_tx  --pdk ihp --corner slow
#    ./scripts/synth.sh mult8    --pdk sky130 --extra "-D 2"
#
#  ผลลัพธ์:
#    netlist/<pdk>/<TOP>.v      gate-level netlist (Verilog)
#    logs/<pdk>/<TOP>.log       log ทั้งหมดของการสังเคราะห์
#    logs/<pdk>/<TOP>_stat.txt  สรุปจำนวนเซลล์และพื้นที่
#
#  หมายเหตุเรื่อง PDK
#  ------------------
#  ไลบรารีที่ใช้จริงคือไฟล์ที่ผ่าน scripts/filter_lib.py กรองแล้ว
#  (ตัดเซลล์ dont_use ออก เช่น lpflow_* ของ SKY130, scan-flop ของ IHP)
#  ถ้ายังไม่มีไฟล์ที่กรองแล้ว สคริปต์นี้จะสร้างให้อัตโนมัติ
# ============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."

TOP=""
PDK="sky130"
CORNER=""
RTL=""
EXTRA=""
NAME=""

while [ $# -gt 0 ]; do
  case "$1" in
    --pdk)    PDK="${2:?--pdk ต้องมีชื่อ PDK}"; shift 2 ;;
    --corner) CORNER="${2:?--corner ต้องมีชื่อ corner}"; shift 2 ;;
    --rtl)    RTL="${2:?--rtl ต้องมีชื่อไฟล์}"; shift 2 ;;
    --extra)  EXTRA="${2:?--extra ต้องมีค่า}"; shift 2 ;;
    --out)    NAME="${2:?--out ต้องมีชื่อไฟล์ผลลัพธ์}"; shift 2 ;;
    -h|--help)
      sed -n '2,25p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*) echo "ตัวเลือกที่ไม่รู้จัก: $1" >&2; exit 1 ;;
    *)  [ -z "$TOP" ] && TOP="$1" || { echo "ระบุ TOP เกินหนึ่งครั้ง" >&2; exit 1; }
         shift ;;
  esac
done

[ -n "$TOP" ] || { echo "กรุณาระบุชื่อ top module เช่น: ./scripts/synth.sh counter4" >&2; exit 1; }
RTL="${RTL:-rtl/${TOP}.v}"

# ---------------------------------------------------------------------------
#  หาไลบรารีที่ใช้จริง (ไลบรารีที่ผ่านการกรอง dont_use แล้ว)
# ---------------------------------------------------------------------------
if [ -z "$CORNER" ]; then
  CORNER="$(python3 scripts/pdk.py default_corner "$PDK")"
fi

RAW_LIB="$(python3 scripts/pdk.py get "$PDK" "$CORNER" lib)"
LIB="$(python3 scripts/pdk.py get "$PDK" "$CORNER" usable_lib)"

[ -f "$RTL" ] || { echo "ไม่พบไฟล์ RTL: $RTL" >&2; exit 1; }
[ -f "$RAW_LIB" ] || { echo "ไม่พบไลบรารี: $RAW_LIB" >&2; exit 1; }

if [ ! -f "$LIB" ]; then
  echo "[กรองไลบรารี] สร้าง $LIB"
  python3 scripts/filter_lib.py "$PDK" "$CORNER" | sed 's/^/  /'
fi

mkdir -p "netlist/$PDK" "logs/$PDK"
NAME="${NAME:-$TOP}"
NET="netlist/$PDK/${NAME}.v"
LOG="logs/$PDK/${NAME}.log"

# ไฟล์ techmap สำหรับแลตช์ (ถ้ามี) — บอก Yosys ว่าจะแปลงแลตช์ที่อนุมานได้
# ให้เป็นเซลล์จริงของไลบรารี ไม่เช่นนั้น netlist จะมี always block ค้างอยู่
# และกลายเป็น netlist ระดับ gate ที่ไม่สมบูรณ์
LATCH_MAP="techmap/${PDK}_latch.v"
TECHMAP_LATCH=""
if [ -f "$LATCH_MAP" ]; then
  TECHMAP_LATCH="techmap -map $LATCH_MAP"
fi

# ---------------------------------------------------------------------------
#  ขั้นตอนของการสังเคราะห์ (อธิบายได้ทีละบรรทัด — ดูคู่มือบทที่ 4)
#
#    1. read_liberty  : โหลดไลบรารีเซลล์ (ตัวกำหนดเวลา/พื้นที่/พลังงาน)
#    2. read_verilog  : อ่าน RTL เข้ามาเป็น RTLIL (ตัวแทนกลางของ yosys)
#    3. hierarchy     : ตรวจว่าโมดูล hierarchy ครบและถูกต้อง
#    4. proc          : แปลง always/combinational เป็นตรรกะเชิงพื้นฐาน
#    5. opt_expr/opt  : ตัดตรรกะที่ซ้ำซ้อนและไม่มีผล
#    6. fsm           : สกัดและเข้ารหัส FSM ให้อัตโนมัติ
#    7. techmap       : แปลง gate พื้นฐานให้เป็นรูปแบบมาตรฐานเดียวกัน
#    8. opt -full     : ตัดตรรกะตายและรวม gate
#    9. dfflibmap     : เลือกฟล็อปจริงจากไลบรารี (เช่น dfxtp_1 / dfrbpq_1 / DFF_X1)
#   10. abc (รอบ 1)  : แมปตรรกะเข้าสู่เซลล์จริง โดยเลือกจากพื้นที่/ความเร็ว
#   11. techmap+abc   : รอบสอง จัดการเซลล์ coarse-grain ที่รอบแรกเหลือค้าง
#                      (เช่น $mux) ให้กลายเป็นเซลล์จริงของไลบรารี
#   12. write_verilog : เขียน netlist ระดับ gate ออกมา
#
#  หมายเหตุ: การวิเคราะห์เวลาทำแยกอีกขั้นด้วย scripts/sta.py
#  (อ่าน NLDM จากไฟล์ .lib โดยตรง) เพราะ yosys รุ่นนี้ยังจัดการ
#  เซลล์ที่มีพารามิเตอร์ของไลบรารีไม่ได้
# ---------------------------------------------------------------------------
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
  $TECHMAP_LATCH
  opt -full
  dfflibmap -liberty $LIB
  abc -liberty $LIB $EXTRA
  opt_clean
  techmap
  $TECHMAP_LATCH
  opt -full
  abc -liberty $LIB $EXTRA
  opt_clean -purge
  write_verilog -noattr $NET
  tee -o logs/$PDK/${NAME}_stat.txt stat -liberty $LIB
  check -noinit
"

echo ""
echo "=============================================================="
echo " เสร็จสิ้น: $NET"
echo " PDK=$PDK corner=$CORNER  lib=$LIB"
echo " log: $LOG"
echo "=============================================================="
