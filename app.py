import os
import pandas as pd
import pymysql
import streamlit as st

st.set_page_config(
    page_title="服飾資料庫 Dashboard",
    page_icon="👗",
    layout="wide",
)

st.markdown(
    """
    <style>
    .hero-title {
        font-size: 2rem;
        font-weight: 800;
        color: #111827;
        margin-bottom: 0.25rem;
    }
    .hero-sub {
        color: #6b7280;
        margin-bottom: 1.25rem;
    }
    .product-card {
        border: 1px solid #e5e7eb;
        border-radius: 14px;
        padding: 12px;
        margin-bottom: 18px;
        background: #ffffff;
        box-shadow: 0 3px 10px rgba(15, 23, 42, 0.05);
        transition: transform 0.15s ease, box-shadow 0.15s ease;
    }
    .product-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(15, 23, 42, 0.09);
    }
    .product-img {
        width: 100%;
        height: 220px;
        object-fit: cover;
        border-radius: 10px;
        background-color: #f3f4f6;
        margin-bottom: 10px;
    }
    .badge-row {
        display: flex;
        gap: 6px;
        flex-wrap: wrap;
        margin-bottom: 6px;
    }
    .badge-cat {
        background: #eef2ff;
        color: #3730a3;
        font-size: 12px;
        font-weight: 600;
        padding: 2px 8px;
        border-radius: 999px;
    }
    .badge-brand {
        background: #ecfdf5;
        color: #065f46;
        font-size: 12px;
        font-weight: 600;
        padding: 2px 8px;
        border-radius: 999px;
    }
    .prod-title {
        font-size: 15px;
        font-weight: 700;
        color: #111827;
        margin-bottom: 4px;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .prod-price {
        font-size: 18px;
        font-weight: 800;
        color: #dc2626;
        margin-bottom: 4px;
    }
    .prod-meta {
        font-size: 12.5px;
        color: #4b5563;
        line-height: 1.5;
    }
    </style>
    """,
    unsafe_allow_html=True,
)


def get_db_config():
    cfg = {}
    for key in ["TIDB_HOST", "TIDB_PORT", "TIDB_USER", "TIDB_PASSWORD", "TIDB_DB"]:
        if key in st.secrets:
            cfg[key] = str(st.secrets[key])
        elif os.getenv(key):
            cfg[key] = os.getenv(key)
    return cfg


@st.cache_data(ttl=60)
def load_from_db(cfg: dict):
    use_ssl = str(cfg.get("TIDB_PORT", "4000")) == "4000" or "tidbcloud" in cfg.get("TIDB_HOST", "").lower()
    connect_kwargs = dict(
        host=cfg["TIDB_HOST"],
        port=int(cfg.get("TIDB_PORT", "4000")),
        user=cfg["TIDB_USER"],
        password=cfg["TIDB_PASSWORD"],
        database=cfg.get("TIDB_DB", "clothing_store"),
        charset="utf8mb4",
    )
    if use_ssl:
        connect_kwargs["ssl"] = {"ssl": {}}

    conn = pymysql.connect(**connect_kwargs)
    try:
        clothing_df = pd.read_sql(
            """
            SELECT
                c.product_id,
                c.product_name,
                c.category_id,
                cat.category_name,
                c.brand_id,
                b.brand_name,
                b.country,
                c.color,
                c.size,
                c.price,
                c.stock_qty,
                c.listed_date,
                c.image_url
            FROM clothing c
            JOIN categories cat ON c.category_id = cat.category_id
            JOIN brands b ON c.brand_id = b.brand_id
            ORDER BY c.product_id
            """,
            conn,
        )
        sales_df = pd.read_sql(
            """
            SELECT
                COUNT(DISTINCT o.order_id) AS completed_orders,
                COALESCE(SUM(oi.quantity), 0) AS completed_qty,
                COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS completed_revenue
            FROM orders o
            JOIN order_items oi ON o.order_id = oi.order_id
            WHERE o.status = '已完成'
            """,
            conn,
        )
    finally:
        conn.close()
    return clothing_df, sales_df


@st.cache_data
def load_fallback_from_github():
    base = "https://raw.githubusercontent.com/aaaa1444/服裝資料庫項目/main/csv_tables"
    cat = pd.read_csv(f"{base}/1_categories.csv")
    brands = pd.read_csv(f"{base}/2_brands.csv")
    clothing = pd.read_csv(f"{base}/3_clothing.csv")
    orders = pd.read_csv(f"{base}/5_orders.csv")
    items = pd.read_csv(f"{base}/6_order_items.csv")

    df = (
        clothing.merge(cat, on="category_id", how="left")
        .merge(brands, on="brand_id", how="left")
        .sort_values("product_id")
    )
    done_orders = orders[orders["status"] == "已完成"]["order_id"]
    done_items = items[items["order_id"].isin(done_orders)].copy()
    done_items["subtotal"] = done_items["quantity"] * done_items["unit_price"]
    sales_df = pd.DataFrame(
        [
            {
                "completed_orders": int(done_orders.nunique()),
                "completed_qty": int(done_items["quantity"].sum()),
                "completed_revenue": float(done_items["subtotal"].sum()),
            }
        ]
    )
    return df, sales_df


st.markdown('<div class="hero-title">服飾商品資料庫與展示 Dashboard</div>', unsafe_allow_html=True)
st.markdown(
    '<div class="hero-sub">串接 TiDB Cloud / GitHub 圖片管理架構 · 60 款服飾卡片檢索與已完成訂單統計</div>',
    unsafe_allow_html=True,
)

cfg = get_db_config()
data_source_label = ""

if {"TIDB_HOST", "TIDB_USER", "TIDB_PASSWORD"}.issubset(cfg.keys()):
    try:
        df_clothing, df_sales = load_from_db(cfg)
        data_source_label = f"已連線資料庫：{cfg.get('TIDB_DB', 'clothing_store')} ({cfg['TIDB_HOST']})"
    except Exception as exc:
        st.warning(f"TiDB Cloud 連線失敗，暫改載入 GitHub CSV 備援資料：{exc}")
        df_clothing, df_sales = load_fallback_from_github()
        data_source_label = "資料來源：GitHub CSV 備援模式"
else:
    st.info("尚未設定 TiDB Cloud 連線資訊（`TIDB_HOST` / `TIDB_USER` / `TIDB_PASSWORD`），目前展示 GitHub CSV 備援資料。")
    df_clothing, df_sales = load_fallback_from_github()
    data_source_label = "資料來源：GitHub CSV 備援模式"

st.caption(data_source_label)

# 頂部統計指標
k1, k2, k3, k4 = st.columns(4)
k1.metric("服飾總款式", f"{len(df_clothing)} 款")
k2.metric("已完成訂單數", f"{int(df_sales['completed_orders'].iloc[0])} 筆")
k3.metric("已完成銷售件數", f"{int(df_sales['completed_qty'].iloc[0]):,} 件")
k4.metric("已完成成交總額", f"NT$ {float(df_sales['completed_revenue'].iloc[0]):,.0f}")

st.divider()

# 篩選與排序列
f1, f2, f3, f4 = st.columns([1.2, 1.2, 1.6, 1.2])
cat_options = ["全部類別"] + sorted(df_clothing["category_name"].dropna().unique().tolist())
brand_options = ["全部品牌"] + sorted(df_clothing["brand_name"].dropna().unique().tolist())

sel_cat = f1.selectbox("服飾類別", cat_options)
sel_brand = f2.selectbox("合作品牌", brand_options)
keyword = f3.text_input("搜尋編號 / 名稱 / 顏色", placeholder="例如：P0001、外套、白色")
sort_by = f4.selectbox("排序方式", ["商品編號 (預設)", "價格：高 → 低", "價格：低 → 高", "庫存：多 → 少"])

filtered = df_clothing.copy()
if sel_cat != "全部類別":
    filtered = filtered[filtered["category_name"] == sel_cat]
if sel_brand != "全部品牌":
    filtered = filtered[filtered["brand_name"] == sel_brand]
if keyword.strip():
    kw = keyword.strip()
    filtered = filtered[
        filtered["product_id"].astype(str).str.contains(kw, case=False, na=False)
        | filtered["product_name"].astype(str).str.contains(kw, case=False, na=False)
        | filtered["color"].astype(str).str.contains(kw, case=False, na=False)
    ]

if sort_by == "價格：高 → 低":
    filtered = filtered.sort_values("price", ascending=False)
elif sort_by == "價格：低 → 高":
    filtered = filtered.sort_values("price", ascending=True)
elif sort_by == "庫存：多 → 少":
    filtered = filtered.sort_values("stock_qty", ascending=False)
else:
    filtered = filtered.sort_values("product_id", ascending=True)

st.subheader(f"商品卡片一覽（顯示 {len(filtered)} / {len(df_clothing)} 件）")

cols_per_row = 4
rows = [filtered.iloc[i : i + cols_per_row] for i in range(0, len(filtered), cols_per_row)]

for row_df in rows:
    cols = st.columns(cols_per_row)
    for idx, (_, item) in enumerate(row_df.iterrows()):
        with cols[idx]:
            img_url = item["image_url"] if pd.notna(item["image_url"]) else ""
            st.markdown(
                f"""
                <div class="product-card">
                    <img class="product-img" src="{img_url}" alt="{item['product_name']}" loading="lazy" />
                    <div class="badge-row">
                        <span class="badge-cat">{item['category_name']}</span>
                        <span class="badge-brand">{item['brand_name']}</span>
                    </div>
                    <div class="prod-title" title="{item['product_id']} {item['product_name']}">
                        {item['product_id']} · {item['product_name']}
                    </div>
                    <div class="prod-price">NT$ {float(item['price']):,.0f}</div>
                    <div class="prod-meta">
                        顏色：{item['color']} ｜ 尺寸：{item['size']}<br/>
                        庫存：{int(item['stock_qty'])} 件 ｜ 上架：{item['listed_date']}
                    </div>
                </div>
                """,
                unsafe_allow_html=True,
            )
