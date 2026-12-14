from pathlib import Path
import duckdb
import streamlit as st

st.set_page_config(page_title="คลังข้อมูล Northwind - App 2", layout="wide")

# ส่วนที่ 1: Hello World และแนะนำตัว (ชื่อ-รหัสสีอิฐ)
st.markdown(
    '<h1>Hello World: This is my first Streamlit app: <span style="color: #A73B24;">Mr. Surayut Phoseema Id 683020598-9</span></h1>',
    unsafe_allow_html=True
)
st.write("เว็บแอปพลิเคชันแสดงรายการตารางทั้งหมดในคลังข้อมูล Northwind แยกตาม Schema")
st.divider()

# เชื่อมต่อฐานข้อมูล DuckDB แบบอ่านอย่างเดียว
DB_PATH = Path(__file__).resolve().parent.parent / "northwind.duckdb"

def query(sql):
    con = duckdb.connect(str(DB_PATH), read_only=True)
    try:
        return con.execute(sql).df()
    finally:
        con.close()

# ส่วนที่ 2: ดึงรายการชื่อตารางในแต่ละ Schema
st.header("รายการตารางในคลังข้อมูล")

tables = query("""
    select table_schema as schema,
           table_name as "table",
           table_type as type
    from information_schema.tables
    where table_schema in ('raw', 'staging', 'warehouse', 'main_staging', 'main_warehouse')
    order by table_schema, table_name
""")

# นับจำนวนแถวของแต่ละตาราง
counts = []
for schema, table in zip(tables["schema"], tables["table"]):
    n = query(f'select count(*) as n from "{schema}"."{table}"')["n"][0]
    counts.append(n)
tables["rows"] = counts

# แสดงตัวเลขสรุปจำนวนตารางแยกตามแต่ละ Schema
schemas = tables["schema"].unique().tolist()
if schemas:
    cols = st.columns(len(schemas))
    for col, s in zip(cols, schemas):
        count_tables = (tables["schema"] == s).sum()
        col.metric(f"Schema: {s}", f"{count_tables} ตาราง")

# แสดงตารางสรุปทั้งหมด
st.dataframe(tables, hide_index=True, use_container_width=True)

# แสดงรายการตารางแยกเป็นหมวดหมู่ตามแต่ละ Schema
st.subheader("รายละเอียดตารางแยกตาม Schema")
for s in schemas:
    with st.expander(f"Schema: {s} ({(tables['schema'] == s).sum()} ตาราง)", expanded=True):
        sub_df = tables[tables["schema"] == s][["table", "type", "rows"]]
        st.dataframe(sub_df, hide_index=True, use_container_width=True)