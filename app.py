import tempfile
import streamlit as st
import pymysql
import pandas as pd

st.set_page_config(page_title="服飾資料庫 Dashboard", layout="wide")

st.markdown("""
<style>
.product-card {
    background: #ffffff;
    border-radius: 12px;
    padding: 14px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    margin-bottom: 18px;
    border: 1px solid #ececec;
}
.product-img {
    width: 100%;
    height: 220px;
    object-fit: cover;
    border-radius: 8px;
    margin-bottom: 10px;
}
.cat-badge {
    display: inline-block;
    background: #eef2ff;
    color: #4338ca;
    padding: 2px 10px;
    border-radius: 999px;
    font-size: 12px;
    font-weight: 600;
    margin-right: 6px;
}
.brand-text {
    font-size: 12px;
    color: #6b7280;
}
.meta-text {
    font-size: 13px;
    color: #4b5563;
    margin: 4px 0;
}
.price-text {
    color: #e11d48;
    font-size: 18px;
    font-weight: 700;
    margin-top: 6px;
}
</style>
""", unsafe_allow_html=True)

@st.cache_data(ttl=600)
def load_clothing_data():
    with tempfile.NamedTemporaryFile(delete=False, suffix=".pem") as f:
        f.write(st.secrets["DB_CA"].encode("utf-8"))
        ca_path = f.name

    conn = pymysql.connect(
        host=st.secrets["DB_HOST"],
        port=int(st.secrets["DB_PORT"]),
        user=st.secrets["DB_USER"],
        password=st.secrets["DB_PASSWORD"],
        database=st.secrets.get("DB_NAME", "clothing_store"),
        ssl={"ca": ca_path}
    )
    sql = """
    SELECT
        c.product_id,
        c.product_name,
        cat.category_name,
        b.brand_name,
        c.color,
        c.size,
        c.price,
        c.stock_qty,
        c.listed_date,
        c.image_url
    FROM clothing c
    JOIN categories cat ON c.category_id = cat.category_id
    JOIN brands b ON c.brand_id = b.brand_id
    ORDER BY c.product_id;
    """
    df = pd.read_sql(sql, conn)
    conn.close()
    return df

st.title("服飾資料庫 Dashboard")
df = load_clothing_data()

selected_cat = st.selectbox("篩選服飾類別", ["全部"] + sorted(df["category_name"].unique().tolist()))
filtered_df = df if selected_cat == "全部" else df[df["category_name"] == selected_cat]

m1, m2, m3 = st.columns(3)
m1.metric("商品款數", f"{len(filtered_df)} 款")
m2.metric("平均定價", f"${filtered_df['price'].mean():.0f}")
m3.metric("總庫存數量", f"{filtered_df['stock_qty'].sum()} 件")

cols = st.columns(4)
for idx, row in filtered_df.reset_index(drop=True).iterrows():
    with cols[idx % 4]:
        st.markdown(f"""
        <div class="product-card">
            <img src="{row['image_url']}" class="product-img" alt="{row['product_name']}">
            <div>
                <span class="cat-badge">{row['category_name']}</span>
                <span class="brand-text">{row['brand_name']}</span>
            </div>
            <h4 style="margin:8px 0 4px 0;">{row['product_name']}</h4>
            <p class="meta-text">規格：{row['color']} / {row['size']}｜庫存：{row['stock_qty']} 件</p>
            <div class="price-text">${row['price']:,.0f}</div>
        </div>
        """, unsafe_allow_html=True)
