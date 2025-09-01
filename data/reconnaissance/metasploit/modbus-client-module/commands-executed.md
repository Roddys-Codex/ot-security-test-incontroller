# INFO 
# IPs are dynamic in the testbed. Meaning they will change upon being taken down/recreated.
# Look at the 'docker-network-info.md' for IPs of each container in this folders network capture/logs.

msfconsole 

use auxiliary/scanner/scada/modbusclient

show options

# Check the IP of the target in the docker network by running 
# 'docker network inspect ot-security-testbed_net-testbed' on the host
set RHOSTS 10.11.0.9

# Read temperature registers
set action READ_INPUT_REGISTERS

set DATA_ADDRESS 0

run

# module begins executing request with output as follows:
[*] Running module against 10.11.0.9
[*] 10.11.0.9:502 - Sending READ INPUT REGISTERS...
[+] 10.11.0.9:502 - 1 register values from address 0 : 
[+] 10.11.0.9:502 - [95]
[*] Auxiliary module execution completed

# Read button on coil
set action READ_COILS

run

# module begins executing request with output as follows:
[*] Running module against 10.11.0.9
[*] 10.11.0.9:502 - Sending READ COILS...
[+] 10.11.0.9:502 - 1 coil values from address 0 : 
[+] 10.11.0.9:502 - [1]
[*] Auxiliary module execution completed


