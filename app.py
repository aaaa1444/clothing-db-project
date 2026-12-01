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

CATEGORY_MAP = {
    1: "上衣",
    2: "褲裝",
    3: "裙裝",
    4: "外套",
    5: "洋裝",
    6: "運動服飾",
}

BRAND_MAP = {
    1: "品牌 A",
    2: "品牌 B",
    3: "品牌 C",
    4: "品牌 D",
    5: "品牌 E",
}


def get_connection():
    with tempfile.NamedTemporaryFile(delete=False, suffix=".pem") as f:
        f.write(st.secrets["DB_CA"].encode("utf-8"))
        ca_path = f.name

    return pymysql.connect(
        host=st.secrets["DB_HOST"],
        port=int(st.secrets["DB_PORT"]),
        user=st.secrets["DB_USER"],
        password=st.secrets["DB_PASSWORD"],
        database=st.secrets.get("DB_NAME", "defaultdb"),
        ssl={"ca": ca_path},
        cursorclass=pymysql.cursors.Cursor,
    )


def table_exists(conn, table_name: str) -> bool:
    sql = """
    SELECT COUNT(*)
    FROM information_schema.tables
    WHERE table_schema = DATABASE() AND table_name = %s
    """
    with conn.cursor() as cur:
        cur.execute(sql, (table_name,))
        count = cur.fetchone()[0]
    return count > 0


@st.cache_data(ttl=600)
def load_clothing_data():
    conn = get_connection()
    try:
        has_clothing = table_exists(conn, "clothing")
        has_products = table_exists(conn, "products")
        has_categories = table_exists(conn, "categories")
        has_brands = table_exists(conn, "brands")

        if not has_clothing and not has_products:
            raise RuntimeError("資料庫中找不到 clothing 或 products 資料表。")

        base_table = "clothing" if has_clothing else "products"

        if has_categories and has_brands:
            sql = f"""
            SELECT
                c.product_id,
                c.product_name,
                COALESCE(cat.category_name, CONCAT('類別 ', c.category_id)) AS category_name,
                COALESCE(b.brand_name, CONCAT('品牌 ', c.brand_id)) AS brand_name,
                c.color,
                c.size,
                c.price,
                c.stock_qty,
                c.listed_date,
                c.image_url
            FROM {base_table} c
            LEFT JOIN categories cat ON c.category_id = cat.category_id
            LEFT JOIN brands b ON c.brand_id = b.brand_id
            ORDER BY c.product_id;
            """
            df = pd.read_sql(sql, conn)
        else:
            sql = f"""
            SELECT
                product_id,
                product_name,
                category_id,
                brand_id,
                color,
                size,
                price,
                stock_qty,
                listed_date,
                image_url
            FROM {base_table}
            ORDER BY product_id;
            """
            df = pd.read_sql(sql, conn)
            df["category_name"] = df["category_id"].map(CATEGORY_MAP).fillna(
                df["category_id"].apply(lambda x: f"類別 {x}")
            )
            df["brand_name"] = df["brand_id"].map(BRAND_MAP).fillna(
                df["brand_id"].apply(lambda x: f"品牌 {x}")
            )

        return df
    finally:
        conn.close()


st.title("服飾資料庫 Dashboard")

try:
    df = load_clothing_data()
except Exception as e:
    st.error(f"讀取資料庫時發生錯誤：{e}")
    st.stop()

if df.empty:
    st.warning("目前資料表中沒有任何商品資料。")
    st.stop()

selected_cat = st.selectbox(
    "篩選服飾類別",
    ["全部"] + sorted(df["category_name"].dropna().unique().tolist())
)
filtered_df = df if selected_cat == "全部" else df[df["category_name"] == selected_cat]

m1, m2, m3 = st.columns(3)
m1.metric("商品款數", f"{len(filtered_df)} 款")
m2.metric("平均定價", f"${filtered_df['price'].mean():.0f}")
m3.metric("總庫存數量", f"{int(filtered_df['stock_qty'].sum())} 件")

cols = st.columns(4)
for idx, row in filtered_df.reset_index(drop=True).iterrows():
    with cols[idx % 4]:
        img_url = str(row["image_url"]).strip() if pd.notna(row["image_url"]) else ""
        if "/blob/" in img_url and "github.com/" in img_url:
            img_url = img_url.replace("https://github.com/", "https://raw.githubusercontent.com/").replace("/blob/", "/")

        img_html = (
            f'<img src="{img_url}" class="product-img" alt="{row["product_name"]}">'
            if img_url.startswith("http")
            else '<div class="product-img" style="display:flex;align-items:center;justify-content:center;background:#f3f4f6;color:#9ca3af;">無圖片網址</div>'
        )

        st.markdown(f"""
        <div class="product-card">
            {img_html}
            <div>
                <span class="cat-badge">{row['category_name']}</span>
                <span class="brand-text">{row['brand_name']}</span>
            </div>
            <h4 style="margin:8px 0 4px 0;">{row['product_name']}</h4>
            <p class="meta-text">規格：{row['color']} / {row['size']}｜庫存：{row['stock_qty']} 件</p>
            <div class="price-text">${row['price']:,.0f}</div>
        </div>
        """, unsafe_allow_html=True)
