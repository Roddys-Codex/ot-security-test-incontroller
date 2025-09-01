# OPC UA 
# Run the following commands in the /repository/opcua-scan folder for reconnaissance and printing info to file

/opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.9' -p 4840 -n ./wordlist/well-known_addresses.txt 

/opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.20' -p 4840 -n ./wordlist/well-known_addresses.txt 

/opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.9' -p 4840 -o ./10.11.0.9-hello-scan-output.json 

/opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.20' -p 4840 -o ./10.11.0.20-hello-scan-output.json 

# The ‘server_config’ flag can then be set to retrieve security information about the server. This includes descriptions of endpoints, and node information. 

/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' 

/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json'

/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -ne

/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -ne

/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -ne

/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -nw


# Commands and following output

┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.9' -p 4840 -n ./wordlist/well-known_addresses.txt

[*] Start hello scan...
[+] 10.11.0.9:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.9:4840/ - ----------------------------------------
[*] 10.11.0.9:4840/ - Server: open62541-based OPC UA Application
[*] 10.11.0.9:4840/ - Product URI: http://open62541.org
[*] 10.11.0.9:4840/ - Application Type: SERVER
[*] 10.11.0.9:4840/ - Discovery url: opc.tcp://plc:4840/
[*] 10.11.0.9:4840/ - ----------------------------------------
[+] 10.11.0.9:4840/UADiscovery - Success: OPC UA Server Discovered
[*] 10.11.0.9:4840/UADiscovery - ----------------------------------------
[*] 10.11.0.9:4840/UADiscovery - Server: open62541-based OPC UA Application
[*] 10.11.0.9:4840/UADiscovery - Product URI: http://open62541.org
[*] 10.11.0.9:4840/UADiscovery - Application Type: SERVER
[*] 10.11.0.9:4840/UADiscovery - Discovery url: opc.tcp://plc:4840/
[*] 10.11.0.9:4840/UADiscovery - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 2 target(s) scanned         |
| Servers detected | 2 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.20' -p 4840 -n ./wordlist/well-known_addresses.txt

[*] Start hello scan...
[+] 10.11.0.20:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.20:4840/ - ----------------------------------------
[*] 10.11.0.20:4840/ - Server: FreeOpcUa Example Server
[*] 10.11.0.20:4840/ - Product URI: urn:freeopcua.github.io:python:server
[*] 10.11.0.20:4840/ - Application Type: CLIENTANDSERVER
[*] 10.11.0.20:4840/ - Discovery url: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] 10.11.0.20:4840/ - ----------------------------------------
[+] 10.11.0.20:4840/UADiscovery - Success: OPC UA Server Discovered
[*] 10.11.0.20:4840/UADiscovery - ----------------------------------------
[*] 10.11.0.20:4840/UADiscovery - Server: FreeOpcUa Example Server
[*] 10.11.0.20:4840/UADiscovery - Product URI: urn:freeopcua.github.io:python:server
[*] 10.11.0.20:4840/UADiscovery - Application Type: CLIENTANDSERVER
[*] 10.11.0.20:4840/UADiscovery - Discovery url: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] 10.11.0.20:4840/UADiscovery - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 2 target(s) scanned         |
| Servers detected | 2 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.9' -p 4840 -o ./10.11.0.9-hello-scan-output.json

[*] Start hello scan...
[+] 10.11.0.9:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.9:4840/ - ----------------------------------------
[*] 10.11.0.9:4840/ - Server: open62541-based OPC UA Application
[*] 10.11.0.9:4840/ - Product URI: http://open62541.org
[*] 10.11.0.9:4840/ - Application Type: SERVER
[*] 10.11.0.9:4840/ - Discovery url: opc.tcp://plc:4840/
[*] 10.11.0.9:4840/ - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 1 target(s) scanned         |
| Servers detected | 1 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.20' -p 4840 -o ./10.11.0.20-hello-scan-output.json

[*] Start hello scan...
[+] 10.11.0.20:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.20:4840/ - ----------------------------------------
[*] 10.11.0.20:4840/ - Server: FreeOpcUa Example Server
[*] 10.11.0.20:4840/ - Product URI: urn:freeopcua.github.io:python:server
[*] 10.11.0.20:4840/ - Application Type: CLIENTANDSERVER
[*] 10.11.0.20:4840/ - Discovery url: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] 10.11.0.20:4840/ - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 1 target(s) scanned         |
| Servers detected | 1 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json'



[+] opc.tcp://plc:4840/ - Valid OPC UA response, starting analysis
[*] opc.tcp://plc:4840/ - Available Endpoints:
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[!] opc.tcp://plc:4840/ - Security mode: None_
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[+] opc.tcp://plc:4840/ - Successful Anonymous authentication


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json'



[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Anonymous authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None


+----------------------+---------------------------------------------+
|                      | Results                                     |
+======================+=============================================+
| Targets scanned      | 1 target(s)                                 |
| Anonymous connection | ALLOWED (for 1 targets)                     |
| Security mode        | Mode None NOT ALLOWED (SignAndEncrypt only) |
| Authentication       | 0 successful authentication(s)              |
+----------------------+---------------------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.8-hello-scan-output.json' -ne



[-] 10.11.0.8-hello-scan-output.json - No OPC UA response, stop scan


+----------------------+---------------------------------------------+
|                      | Results                                     |
+======================+=============================================+
| Targets scanned      | 0 target(s)                                 |
| Anonymous connection | NOT ALLOWED                                 |
| Security mode        | Mode None NOT ALLOWED (SignAndEncrypt only) |
| Authentication       | 0 successful authentication(s)              |
| Executable methods   | 0 methods can be executed                   |
+----------------------+---------------------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.8-hello-scan-output.json' -ne

                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# 
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.9' -p 4840 -n ./wordlist/well-known_addresses.txt

[*] Start hello scan...
[+] 10.11.0.9:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.9:4840/ - ----------------------------------------
[*] 10.11.0.9:4840/ - Server: open62541-based OPC UA Application
[*] 10.11.0.9:4840/ - Product URI: http://open62541.org
[*] 10.11.0.9:4840/ - Application Type: SERVER
[*] 10.11.0.9:4840/ - Discovery url: opc.tcp://plc:4840/
[*] 10.11.0.9:4840/ - ----------------------------------------
[+] 10.11.0.9:4840/UADiscovery - Success: OPC UA Server Discovered
[*] 10.11.0.9:4840/UADiscovery - ----------------------------------------
[*] 10.11.0.9:4840/UADiscovery - Server: open62541-based OPC UA Application
[*] 10.11.0.9:4840/UADiscovery - Product URI: http://open62541.org
[*] 10.11.0.9:4840/UADiscovery - Application Type: SERVER
[*] 10.11.0.9:4840/UADiscovery - Discovery url: opc.tcp://plc:4840/
[*] 10.11.0.9:4840/UADiscovery - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 2 target(s) scanned         |
| Servers detected | 2 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.20' -p 4840 -n ./wordlist/well-known_addresses.txt

[*] Start hello scan...
[+] 10.11.0.20:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.20:4840/ - ----------------------------------------
[*] 10.11.0.20:4840/ - Server: FreeOpcUa Example Server
[*] 10.11.0.20:4840/ - Product URI: urn:freeopcua.github.io:python:server
[*] 10.11.0.20:4840/ - Application Type: CLIENTANDSERVER
[*] 10.11.0.20:4840/ - Discovery url: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] 10.11.0.20:4840/ - ----------------------------------------
[+] 10.11.0.20:4840/UADiscovery - Success: OPC UA Server Discovered
[*] 10.11.0.20:4840/UADiscovery - ----------------------------------------
[*] 10.11.0.20:4840/UADiscovery - Server: FreeOpcUa Example Server
[*] 10.11.0.20:4840/UADiscovery - Product URI: urn:freeopcua.github.io:python:server
[*] 10.11.0.20:4840/UADiscovery - Application Type: CLIENTANDSERVER
[*] 10.11.0.20:4840/UADiscovery - Discovery url: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] 10.11.0.20:4840/UADiscovery - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 2 target(s) scanned         |
| Servers detected | 2 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.9' -p 4840 -o ./10.11.0.9-hello-scan-output.json

[*] Start hello scan...
[+] 10.11.0.9:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.9:4840/ - ----------------------------------------
[*] 10.11.0.9:4840/ - Server: open62541-based OPC UA Application
[*] 10.11.0.9:4840/ - Product URI: http://open62541.org
[*] 10.11.0.9:4840/ - Application Type: SERVER
[*] 10.11.0.9:4840/ - Discovery url: opc.tcp://plc:4840/
[*] 10.11.0.9:4840/ - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 1 target(s) scanned         |
| Servers detected | 1 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py hello -i '10.11.0.20' -p 4840 -o ./10.11.0.20-hello-scan-output.json

[*] Start hello scan...
[+] 10.11.0.20:4840/ - Success: OPC UA Server Discovered
[*] 10.11.0.20:4840/ - ----------------------------------------
[*] 10.11.0.20:4840/ - Server: FreeOpcUa Example Server
[*] 10.11.0.20:4840/ - Product URI: urn:freeopcua.github.io:python:server
[*] 10.11.0.20:4840/ - Application Type: CLIENTANDSERVER
[*] 10.11.0.20:4840/ - Discovery url: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] 10.11.0.20:4840/ - ----------------------------------------


+------------------+-----------------------------+
|                  | Results                     |
+==================+=============================+
| Targets scanned  | 1 target(s) scanned         |
| Servers detected | 1 OPC UA server(s) detected |
+------------------+-----------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json'



[+] opc.tcp://plc:4840/ - Valid OPC UA response, starting analysis
[*] opc.tcp://plc:4840/ - Available Endpoints:
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[!] opc.tcp://plc:4840/ - Security mode: None_
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[+] opc.tcp://plc:4840/ - Successful Anonymous authentication


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json'



[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Anonymous authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None


+----------------------+---------------------------------------------+
|                      | Results                                     |
+======================+=============================================+
| Targets scanned      | 1 target(s)                                 |
| Anonymous connection | ALLOWED (for 1 targets)                     |
| Security mode        | Mode None NOT ALLOWED (SignAndEncrypt only) |
| Authentication       | 0 successful authentication(s)              |
+----------------------+---------------------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -ne



[+] opc.tcp://plc:4840/ - Valid OPC UA response, starting analysis
[*] opc.tcp://plc:4840/ - Available Endpoints:
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[!] opc.tcp://plc:4840/ - Security mode: None_
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[+] opc.tcp://plc:4840/ - Successful Anonymous authentication
[*] opc.tcp://plc:4840/ - Interesting Nodes:


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
| Executable methods   | 0 methods can be executed         |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -ne



[+] opc.tcp://plc:4840/ - Valid OPC UA response, starting analysis
[*] opc.tcp://plc:4840/ - Available Endpoints:
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[!] opc.tcp://plc:4840/ - Security mode: None_
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[+] opc.tcp://plc:4840/ - Successful Anonymous authentication
[*] opc.tcp://plc:4840/ - Interesting Nodes:


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
| Executable methods   | 0 methods can be executed         |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -nw


[+] opc.tcp://plc:4840/ - Valid OPC UA response, starting analysis
[*] opc.tcp://plc:4840/ - Available Endpoints:
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[!] opc.tcp://plc:4840/ - Security mode: None_
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: Sign with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[*] opc.tcp://plc:4840/ - Endpoint: opc.tcp://plc:4840/
[*] opc.tcp://plc:4840/ - Security mode: SignAndEncrypt with Aes128_Sha256_RsaOaep
[!] opc.tcp://plc:4840/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://plc:4840/ - ----------------------------------------
[+] opc.tcp://plc:4840/ - Successful Anonymous authentication
[*] opc.tcp://plc:4840/ - Interesting Nodes:


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
| Writable nodes       | 0 nodes can be modified           |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -ne



[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Anonymous authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None


+----------------------+---------------------------------------------+
|                      | Results                                     |
+======================+=============================================+
| Targets scanned      | 1 target(s)                                 |
| Anonymous connection | ALLOWED (for 1 targets)                     |
| Security mode        | Mode None NOT ALLOWED (SignAndEncrypt only) |
| Authentication       | 0 successful authentication(s)              |
| Executable methods   | 0 methods can be executed                   |
+----------------------+---------------------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -nw



[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Anonymous authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None


+----------------------+---------------------------------------------+
|                      | Results                                     |
+======================+=============================================+
| Targets scanned      | 1 target(s)                                 |
| Anonymous connection | ALLOWED (for 1 targets)                     |
| Security mode        | Mode None NOT ALLOWED (SignAndEncrypt only) |
| Authentication       | 0 successful authentication(s)              |
| Writable nodes       | 0 nodes can be modified                     |
+----------------------+---------------------------------------------+

