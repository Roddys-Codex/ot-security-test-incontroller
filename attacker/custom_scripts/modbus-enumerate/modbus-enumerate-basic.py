from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient('plc', port=502)
client.connect()

rr_coils = client.read_coils(address=0, count=3, unit=1)
rr_iregs = client.read_input_registers(address=0, count=2, unit=1)

print("coils:", getattr(rr_coils, "bits", [])[:3])
print("iregs:", getattr(rr_iregs, "registers", []))

client.close()
