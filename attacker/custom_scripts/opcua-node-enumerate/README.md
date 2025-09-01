When using opcua-node-enumerate-basic.py the host is hardcode (needs changed manually)

wWhen using opcua-node-enumerate.py:
Example with name of host on docker network

/opt/.venv/bin/python3 opcua-node-enumerate.py list_nodes.py plc


By IP with custom port:

opt/.venv/bin/python3 opcua-node-enumerate.py list_nodes.py 10.11.0.8 -p 4840


With a full endpoint:

opt/.venv/bin/python3 opcua-node-enumerate.py list_nodes.py opc.tcp://plc:4840


With credentials:

opt/.venv/bin/python3 opcua-node-enumerate.py list_nodes.py plc -u openplc -P openplc
