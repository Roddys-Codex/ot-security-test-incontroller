# INFO 
# IPs are dynamic in the testbed. Meaning they will change upon being taken down/recreated.
# Look at the 'docker-network-info.md' for IPs of each container in this folders network capture/logs.

msfconsole 

use auxiliary/scanner/scada/modbusdetect

show options

# Check the IP of the target in the docker network by running 
# 'docker network inspect ot-security-testbed_net-testbed' on the host
SET RHOSTS 10.11.0.9

run

# module begins executing request with output as follows:
[+] 10.11.0.9:502         - 10.11.0.9:502 - MODBUS - received correct MODBUS/TCP header (unit-ID: 1)
[*] 10.11.0.9:502         - Scanned 1 of 1 hosts (100% complete)
[*] Auxiliary module execution completed

# Scan the industrial process
SET RHOSTS 10.11.0.9

run
# output
[+] 10.11.0.20:502        - 10.11.0.20:502 - MODBUS - received correct MODBUS/TCP header (unit-ID: 1)
[*] 10.11.0.20:502        - Scanned 1 of 1 hosts (100% complete)
[*] Auxiliary module execution completed

