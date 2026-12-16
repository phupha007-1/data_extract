import streamlit as st
import pandas as pd
import numpy as np
import duckdb
from pathlib import Path

st.set_page_config(page_title="Northwind Data Warehouse", layout="wide")

st.title("Hello world: This is my first streamlit app: Mister :green[phupha bunkhen] Id :blue[683020591-3]")

DB_PATH = "northwind.duckdb"

def query(sql):
    con = duckdb.connect(str(DB_PATH), read_only=True)
    try:
        return con.execute(sql).df()
    finally:
        con.close()

# 1. แสดงรายชื่อตารางทั้งหมดในฐานข้อมูล
st.header("ชื่อตารางใน คลังข้อมูล Northwind")
tables_df = query("SHOW TABLES")
st.dataframe(tables_df, use_container_width=True)

st.divider()

# 2. ดึงผลลัพธ์จากไฟล์ SQL ทั้ง 3 ไฟล์ในโปรเจกต์มาแสดงผลและพล็อตกราฟ
sql_files = [
    ("Q1: Revenue by Category & Year", "q1_revenue_by_category_year.sql"),
    ("Q2: Top Customers", "q2_top_customers.sql"),
    ("Q3: Employee Revenue by Year", "q3_employee_revenue_year.sql"),
]

for title, filename in sql_files:
    st.subheader(title)
    file_path = Path(filename)
    if file_path.exists():
        sql_text = file_path.read_text(encoding="utf-8")
        try:
            df = query(sql_text)
            col1, col2 = st.columns([1, 1])
            with col1:
                st.dataframe(df, use_container_width=True)
            with col2:
                # สร้างกราฟแท่งอัตโนมัติหากมีคอลัมน์ตัวเลข
                num_cols = df.select_dtypes(include="number").columns.tolist()
                cat_cols = df.select_dtypes(exclude="number").columns.tolist()
                if num_cols and cat_cols:
                    st.bar_chart(df.set_index(cat_cols[0])[num_cols[0]])
        except Exception as e:
            st.error(f"เกิดข้อผิดพลาดในการรัน {filename}: {e}")
    else:
        st.warning(f"ไม่พบไฟล์ {filename}")