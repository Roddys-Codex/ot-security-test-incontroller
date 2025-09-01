#!/usr/bin/env python3
import argparse
import sys

# Detect pymodbus major version
try:
    import pymodbus
    PM_VER = pymodbus.__version__
except Exception:
    PM_VER = "3"

try:
    # pymodbus >= 3.x
    from pymodbus.client import ModbusTcpClient
except Exception:
    # pymodbus 2.x
    from pymodbus.client.sync import ModbusTcpClient

def is_v3() -> bool:
    try:
        return int((PM_VER.split(".", 1)[0])) >= 3
    except Exception:
        return True  # default to v3 semantics if unknown

def read_coils_compat(client, address, count, unit_id):
    if is_v3():
        # v3+: keyword is 'slave'
        return client.read_coils(address=address, count=count, slave=unit_id)
    else:
        # v2.x: keyword is 'unit'
        return client.read_coils(address=address, count=count, unit=unit_id)

def read_input_regs_compat(client, address, count, unit_id):
    if is_v3():
        return client.read_input_registers(address=address, count=count, slave=unit_id)
    else:
        return client.read_input_registers(address=address, count=count, unit=unit_id)

def main():
    p = argparse.ArgumentParser(description="Enumerate Modbus coils and input registers.")
    p.add_argument("host", help="PLC host/IP (e.g. plc or 10.11.0.8)")
    p.add_argument("-p", "--port", type=int, default=502, help="TCP port (default: 502)")
    p.add_argument("-u", "--unit", type=int, default=1, help="Unit/Slave ID (default: 1)")
    p.add_argument("--coils-start", type=int, default=0)
    p.add_argument("--coils-count", type=int, default=3)
    p.add_argument("--ireg-start", type=int, default=0)
    p.add_argument("--ireg-count", type=int, default=2)
    args = p.parse_args()

    client = ModbusTcpClient(host=args.host, port=args.port)
    if not client.connect():
        print(f"ERROR: could not connect to {args.host}:{args.port}", file=sys.stderr)
        sys.exit(2)

    try:
        rr_coils = read_coils_compat(client, args.coils_start, args.coils_count, args.unit)
        if getattr(rr_coils, "isError", lambda: False)():
            print(f"Read Coils error: {rr_coils}", file=sys.stderr)
        else:
            bits = getattr(rr_coils, "bits", [])[:args.coils_count]
            print(f"Coils[{args.coils_start}:{args.coils_start+args.coils_count}): {bits}")

        rr_ireg = read_input_regs_compat(client, args.ireg_start, args.ireg_count, args.unit)
        if getattr(rr_ireg, "isError", lambda: False)():
            print(f"Read Input Registers error: {rr_ireg}", file=sys.stderr)
        else:
            regs = getattr(rr_ireg, "registers", [])
            print(f"InputRegs[{args.ireg_start}:{args.ireg_start+args.ireg_count}): {regs}")
    finally:
        client.close()

if __name__ == "__main__":
    main()


