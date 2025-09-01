from opcua import Client  
client = Client("opc.tcp://<OPCUA-server-ip>:4840")  
client.connect()  # (Assuming anonymous or known credentials)  
root = client.get_objects_node()  
for child in root.get_children():  
    print(child)  # list top-level nodes (e.g. "Heater")  
