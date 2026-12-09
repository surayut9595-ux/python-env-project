import sys
from pathlib import Path
import duckdb

con = duckdb.connect("northwind.duckdb", read_only=True)
arg = sys.argv[1]
sql = Path(arg).read_text(encoding="utf-8") if arg.endswith(".sql") else arg
rows = con.execute(sql).fetchall()
for r in rows:
    print(r)