#!/usr/bin/env python3
import argparse
from opcua import Client

def build_endpoint(host_or_url: str, port: int) -> str:
    # If a full endpoint was provided, use it as-is
    if host_or_url.startswith("opc.tcp://"):
        return host_or_url
    # Otherwise, build opc.tcp URL from host/IP + port
    return f"opc.tcp://{host_or_url}:{port}"

def main():
    parser = argparse.ArgumentParser(
        description="List top-level OPC UA nodes from the Objects folder."
    )
    parser.add_argument(
        "host",
        help="OPC UA host/IP or full endpoint (e.g. 'plc' or '10.11.0.8' or 'opc.tcp://plc:4840')",
    )
    parser.add_argument(
        "-p", "--port", type=int, default=4840,
        help="OPC UA TCP port (ignored if you pass a full opc.tcp:// endpoint). Default: 4840"
    )
    parser.add_argument(
        "-u", "--username", help="Username for OPC UA (optional)"
    )
    parser.add_argument(
        "-P", "--password", help="Password for OPC UA (optional)"
    )
    args = parser.parse_args()

    endpoint = build_endpoint(args.host, args.port)
    client = Client(endpoint)

    # Optional username/password
    if args.username is not None:
        client.set_user(args.username)
        client.set_password(args.password or "")

    try:
        client.connect()
        root = client.get_objects_node()
        for child in root.get_children():
            print(child)
    finally:
        try:
            client.disconnect()
        except Exception:
            pass

if __name__ == "__main__":
    main()
