# INFO 
# IPs are dynamic in the testbed. Meaning they will change upon being taken down/recreated.
# Look at the 'docker-network-info.md' for IPs of each container in this folders network capture/logs.

msfconsole 

use modbus_findunitid 

show options

# Check the IP of the target in the docker network by running 
# 'docker network inspect ot-security-testbed_net-testbed' on the host
SET RHOSTS 10.11.0.9

run

# module begins executing request with output as follows:
[*] Running module against 10.11.0.9
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  1
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  2
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  3
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  4
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  5
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  6
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  7
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  8
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  9
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  10
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  11
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  12
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  13
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  14
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  15
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  16
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  17
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  18
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  19
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  20
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  21
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  22
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  23
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  24
[+] 10.11.0.9:502 - Received: correct MODBUS/TCP from stationID  25
