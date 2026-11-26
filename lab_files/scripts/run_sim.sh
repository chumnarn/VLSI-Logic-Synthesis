#!/usr/bin/env bash
# ============================================================================
#  run_sim.sh — จำลองระดับ gate ของ netlist ที่สังเคราะห์แล้ว
#
#  วิธีใช้:
#    ./scripts/run_sim.sh <TOP> <pdk> [corner]
#
#  ตัวอย่าง:
#    ./scripts/run_sim.sh counter4 sky130
#    ./scripts/run_sim.sh uart_tx ihp typ
#
#  สิ่งที่ทำ:
#    1. คอมไพล์โมเดลเซลล์ + netlist + testbench ด้วย iverilog
#    2. รันด้วย vvp แล้วพิมพ์ผลลัพธ์ออกมา
#
#  หมายเหตุ: ต้องใช้ -DGATE_LEVEL เสมอ เพราะ netlist ระดับ gate
#  ไม่มีพารามิเตอร์ของ RTL แล้ว (ถูก "ตรึง" ค่าไว้ในขั้นสังเคราะห์)
# ============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."

TOP="${1:?กรุณาระบุชื่อ top module}"
PDK="${2:?กรุณาระบุชื่อ PDK}"
CORNER="${3:-}"

if [ -z "$CORNER" ]; then
  CORNER="$(python3 scripts/pdk.py default_corner "$PDK")"
fi

CELLS="rtl/cells/${PDK}_cells.v"
NET="netlist/${PDK}/${TOP}.v"
TB="tb/${TOP}_tb.v"

[ -f "$CELLS" ] || { echo "ไม่พบโมเดลเซลล์: $CELLS" >&2; exit 1; }
[ -f "$NET" ]   || { echo "ไม่พบ netlist: $NET" >&2; exit 1; }
[ -f "$TB" ]    || { echo "ไม่พบ testbench: $TB" >&2; exit 1; }

BIN="/tmp/gatesim_${PDK}_${TOP}"
iverilog -g2012 -DGATE_LEVEL -o "$BIN" "$CELLS" "$NET" "$TB"
vvp "$BIN"
