#!/usr/bin/env python3
"""
pdk.py — ตัวช่วยอ่านทะเบียน PDK (pdk/pdk.json)

  python3 scripts/pdk.py list
  python3 scripts/pdk.py corners <pdk>
  python3 scripts/pdk.py get <pdk> <corner> lib
  python3 scripts/pdk.py get <pdk> <corner> usable_lib
  python3 scripts/pdk.py get <pdk> <corner> meta
  python3 scripts/pdk.py dontuse <pdk>
"""
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
REG = ROOT / "pdk" / "pdk.json"


def load():
    return json.loads(REG.read_text(encoding="utf-8"))


def pdk_entry(reg, name):
    if name not in reg:
        sys.exit(f"ไม่รู้จัก PDK '{name}' — มี: {', '.join(k for k in reg if not k.startswith('_'))}")
    return reg[name]


def usable_lib(pdk, corner):
    return f"lib/usable/{pdk}_{corner}_usable.lib"


def main():
    reg = load()
    cmd = sys.argv[1] if len(sys.argv) > 1 else "list"

    if cmd == "list":
        for k, v in reg.items():
            if k.startswith("_"):
                continue
            print(f"{k:12s} {v['label']}")
            print(f"{'':12s} corners: {', '.join(v['corners'])}  (default: {v['default_corner']})")
        return

    if cmd == "corners":
        e = pdk_entry(reg, sys.argv[2])
        for c, info in e["corners"].items():
            print(f"{c:6s} {info['label']:16s} V={info['voltage_v']:.2f}  "
                  f"T={info['temperature_c']:+.0f}C  {info['lib']}")
        return

    if cmd == "dontuse":
        e = pdk_entry(reg, sys.argv[2])
        for c in e.get("dont_use", []):
            print(c)
        return

    if cmd == "default_corner":
        e = pdk_entry(reg, sys.argv[2])
        print(e["default_corner"])
        return

    if cmd == "get":
        pdk, corner = sys.argv[2], sys.argv[3]
        what = sys.argv[4]
        e = pdk_entry(reg, pdk)
        if corner not in e["corners"]:
            sys.exit(f"ไม่รู้จัก corner '{corner}' ของ {pdk} — มี: {', '.join(e['corners'])}")
        ci = e["corners"][corner]
        if what == "lib":
            print(ci["lib"])
        elif what == "usable_lib":
            print(usable_lib(pdk, corner))
        elif what == "meta":
            print(f"PDK={pdk}")
            print(f"LABEL={e['label']}")
            print(f"CORNER={corner}")
            print(f"CORNER_LABEL={ci['label']}")
            print(f"VOLTAGE={ci['voltage_v']}")
            print(f"TEMPERATURE={ci['temperature_c']}")
            print(f"NODE_NM={e['node_nm']}")
            print(f"RAW_LIB={ci['lib']}")
        else:
            sys.exit("get: ต้องระบุ lib | usable_lib | meta")
        return

    sys.exit(__doc__)


if __name__ == "__main__":
    main()
