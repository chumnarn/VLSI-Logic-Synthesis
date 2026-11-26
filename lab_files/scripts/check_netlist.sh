#!/usr/bin/env bash
# ============================================================================
#  check_netlist.sh — ตรวจคุณภาพ netlist ระดับ gate ก่อนส่งมอบ (หลาย PDK)
#
#  วิธีใช้:
#    ./scripts/check_netlist.sh <TOP> <pdk> [corner]
#
#  ตัวอย่าง:
#    ./scripts/check_netlist.sh counter4 sky130 tt
#    ./scripts/check_netlist.sh uart_tx  ihp   slow
#    ./scripts/check_netlist.sh mult8   nangate45
#
#  สิ่งที่ตรวจ (รายละเอียดใน scripts/check_netlist.py):
#    1. yosys check ไม่มีปัญหา
#    2. ไม่มีเซลล์ dont_use ของ PDK นั้น
#    3. ไม่มีเซลล์ภายในของ yosys ค้าง
#    4. ไม่มี latch ที่ไม่ได้ตั้งใจ
#    5. ผ่านเกณฑ์เวลาตาม SDC
#    6. gate-level simulation ผ่านทุกเคส
# ============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."
exec python3 scripts/check_netlist.py "$@"
