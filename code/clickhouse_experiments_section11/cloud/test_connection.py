import clickhouse_connect
from getpass import getpass

client = clickhouse_connect.get_client(
    host=input("ClickHouse host: ").strip(),
    port=8443,
    username=input("Username: ").strip(),
    password=getpass("Password: "),
    secure=True,
    database="bitmap_research"
)

print("Connected successfully")

print(client.query("SELECT version()").result_rows)

print(client.query("""
    SELECT name
    FROM system.tables
    WHERE database = 'bitmap_research'
    ORDER BY name
""").result_rows)