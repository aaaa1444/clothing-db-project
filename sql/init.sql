CREATE DATABASE IF NOT EXISTS clothing_store
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE clothing_store;

-- 1. 分類表
CREATE TABLE IF NOT EXISTS categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- 2. 品牌表
CREATE TABLE IF NOT EXISTS brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- 3. 服飾商品表（含 image_url 與外鍵）
CREATE TABLE IF NOT EXISTS clothing (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    brand_id INT NOT NULL,
    color VARCHAR(30),
    size VARCHAR(20),
    price DECIMAL(10, 2) NOT NULL,
    stock_qty INT NOT NULL,
    listed_date DATE NOT NULL,
    image_url VARCHAR(255),
    CONSTRAINT fk_clothing_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT fk_clothing_brand
        FOREIGN KEY (brand_id) REFERENCES brands(brand_id)
);

-- 4. 顧客表
CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    member_level VARCHAR(30)
);

-- 5. 訂單表
CREATE TABLE IF NOT EXISTS orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 6. 訂單明細表
CREATE TABLE IF NOT EXISTS order_items (
    item_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    product_id VARCHAR(20) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES clothing(product_id)
);

-- 匯入 categories (6 筆)
INSERT INTO categories (category_id, category_name) VALUES (1, '上衣');
INSERT INTO categories (category_id, category_name) VALUES (2, '褲子');
INSERT INTO categories (category_id, category_name) VALUES (3, '裙子');
INSERT INTO categories (category_id, category_name) VALUES (4, '外套');
INSERT INTO categories (category_id, category_name) VALUES (5, '洋裝');
INSERT INTO categories (category_id, category_name) VALUES (6, '運動服');

-- 匯入 brands (5 筆)
INSERT INTO brands (brand_id, brand_name, country) VALUES (1, 'Urban Leaf', '台灣');
INSERT INTO brands (brand_id, brand_name, country) VALUES (2, 'North Thread', '日本');
INSERT INTO brands (brand_id, brand_name, country) VALUES (3, 'Mode Studio', '韓國');
INSERT INTO brands (brand_id, brand_name, country) VALUES (4, 'Daily Wear', '台灣');
INSERT INTO brands (brand_id, brand_name, country) VALUES (5, 'Peak Active', '美國');

-- 匯入 clothing (60 筆，含各自對應的 image_url)
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0001', '純棉T恤 01款', 1, 1, '白色', 'M', 610.00, 7, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-011.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0002', '直筒牛仔褲 02款', 2, 2, '米色', 'L', 830.00, 14, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-031.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0003', '百褶裙 03款', 3, 3, '藍色', 'XL', 1050.00, 21, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-034.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0004', '防風外套 04款', 4, 4, '灰色', 'S', 1270.00, 28, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-049.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0005', '碎花洋裝 05款', 5, 5, '綠色', 'M', 1490.00, 35, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-001.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0006', '運動上衣 06款', 6, 1, '黑色', 'L', 1710.00, 4, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-054.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0007', '襯衫 07款', 1, 2, '白色', 'XL', 1930.00, 11, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-012.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0008', '休閒長褲 08款', 2, 3, '米色', 'S', 2150.00, 18, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-032.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0009', '牛仔短裙 09款', 3, 4, '藍色', 'M', 2370.00, 25, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-035.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0010', '丹寧外套 10款', 4, 5, '灰色', 'L', 500.00, 32, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-050.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0011', '無袖洋裝 11款', 5, 1, '綠色', 'XL', 720.00, 1, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-002.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0012', '瑜伽褲 12款', 6, 2, '黑色', 'S', 940.00, 8, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-055.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0013', '針織上衣 13款', 1, 3, '白色', 'M', 1160.00, 15, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-013.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0014', '西裝褲 14款', 2, 4, '米色', 'L', 1380.00, 22, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-033.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0015', '長裙 15款', 3, 5, '藍色', 'XL', 1600.00, 29, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-036.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0016', '連帽外套 16款', 4, 1, '灰色', 'S', 1820.00, 36, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-051.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0017', '長袖洋裝 17款', 5, 2, '綠色', 'M', 2040.00, 5, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-003.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0018', '訓練短褲 18款', 6, 3, '黑色', 'L', 2260.00, 12, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-056.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0019', '短袖上衣 19款', 1, 4, '白色', 'XL', 390.00, 19, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-014.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0020', '寬褲 20款', 2, 5, '米色', 'S', 610.00, 26, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-041.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0021', 'A字裙 21款', 3, 1, '藍色', 'M', 830.00, 33, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-037.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0022', '西裝外套 22款', 4, 2, '灰色', 'L', 1050.00, 2, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-052.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0023', '襯衫洋裝 23款', 5, 3, '綠色', 'XL', 1270.00, 9, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-004.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0024', '運動外套 24款', 6, 4, '黑色', 'S', 1490.00, 16, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-024.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0025', '條紋上衣 25款', 1, 5, '白色', 'M', 1710.00, 23, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-015.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0026', '棉質短褲 26款', 2, 1, '米色', 'L', 1930.00, 30, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-042.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0027', '針織裙 27款', 3, 2, '藍色', 'XL', 2150.00, 37, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-038.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0028', '羊毛外套 28款', 4, 3, '灰色', 'S', 2370.00, 6, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-053.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0029', '針織洋裝 29款', 5, 4, '綠色', 'M', 500.00, 13, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-005.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0030', '慢跑長褲 30款', 6, 5, '黑色', 'L', 720.00, 20, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-025.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0031', '純棉T恤 31款', 1, 1, '白色', 'XL', 940.00, 27, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-016.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0032', '直筒牛仔褲 32款', 2, 2, '米色', 'S', 1160.00, 34, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-043.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0033', '百褶裙 33款', 3, 3, '藍色', 'M', 1380.00, 3, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-039.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0034', '防風外套 34款', 4, 4, '灰色', 'L', 1600.00, 10, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-057.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0035', '碎花洋裝 35款', 5, 5, '綠色', 'XL', 1820.00, 17, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-006.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0036', '運動上衣 36款', 6, 1, '黑色', 'S', 2040.00, 24, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-026.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0037', '襯衫 37款', 1, 2, '白色', 'M', 2260.00, 31, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-017.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0038', '休閒長褲 38款', 2, 3, '米色', 'L', 390.00, 38, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-044.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0039', '牛仔短裙 39款', 3, 4, '藍色', 'XL', 610.00, 7, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-040.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0040', '丹寧外套 40款', 4, 5, '灰色', 'S', 830.00, 14, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-058.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0041', '無袖洋裝 41款', 5, 1, '綠色', 'M', 1050.00, 21, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-007.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0042', '瑜伽褲 42款', 6, 2, '黑色', 'L', 1270.00, 28, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-027.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0043', '針織上衣 43款', 1, 3, '白色', 'XL', 1490.00, 35, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-018.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0044', '西裝褲 44款', 2, 4, '米色', 'S', 1710.00, 4, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-045.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0045', '長裙 45款', 3, 5, '藍色', 'M', 1930.00, 11, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-008.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0046', '連帽外套 46款', 4, 1, '灰色', 'L', 2150.00, 18, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-059.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0047', '長袖洋裝 47款', 5, 2, '綠色', 'XL', 2370.00, 25, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-021.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0048', '訓練短褲 48款', 6, 3, '黑色', 'S', 500.00, 32, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-028.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0049', '短袖上衣 49款', 1, 4, '白色', 'M', 720.00, 1, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-019.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0050', '寬褲 50款', 2, 5, '米色', 'L', 940.00, 8, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-046.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0051', 'A字裙 51款', 3, 1, '藍色', 'XL', 1160.00, 15, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-009.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0052', '西裝外套 52款', 4, 2, '灰色', 'S', 1380.00, 22, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-060.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0053', '襯衫洋裝 53款', 5, 3, '綠色', 'M', 1600.00, 29, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-022.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0054', '運動外套 54款', 6, 4, '黑色', 'L', 1820.00, 36, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-029.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0055', '條紋上衣 55款', 1, 5, '白色', 'XL', 2040.00, 5, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/tops/product-020.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0056', '棉質短褲 56款', 2, 1, '米色', 'S', 2260.00, 12, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/pants/product-047.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0057', '針織裙 57款', 3, 2, '藍色', 'M', 390.00, 19, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/skirts/product-010.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0058', '羊毛外套 58款', 4, 3, '灰色', 'L', 610.00, 26, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/outerwear/product-048.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0059', '針織洋裝 59款', 5, 4, '綠色', 'XL', 830.00, 33, '2026-01-01', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/dresses/product-023.jpg');
INSERT INTO clothing (product_id, product_name, category_id, brand_id, color, size, price, stock_qty, listed_date, image_url) VALUES ('P0060', '慢跑長褲 60款', 6, 5, '黑色', 'S', 1050.00, 2, '2025-06-15', 'https://raw.githubusercontent.com/aaaa1444/clothing-db-project/main/images/sportswear/product-030.jpg');

-- 匯入 customers (25 筆)
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C001', '顧客001', '台北', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C002', '顧客002', '新竹', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C003', '顧客003', '台中', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C004', '顧客004', '高雄', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C005', '顧客005', '桃園', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C006', '顧客006', '台北', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C007', '顧客007', '新竹', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C008', '顧客008', '台中', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C009', '顧客009', '高雄', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C010', '顧客010', '桃園', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C011', '顧客011', '台北', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C012', '顧客012', '新竹', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C013', '顧客013', '台中', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C014', '顧客014', '高雄', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C015', '顧客015', '桃園', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C016', '顧客016', '台北', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C017', '顧客017', '新竹', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C018', '顧客018', '台中', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C019', '顧客019', '高雄', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C020', '顧客020', '桃園', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C021', '顧客021', '台北', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C022', '顧客022', '新竹', '銀卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C023', '顧客023', '台中', '金卡');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C024', '顧客024', '高雄', '一般');
INSERT INTO customers (customer_id, customer_name, city, member_level) VALUES ('C025', '顧客025', '桃園', '銀卡');

-- 匯入 orders (45 筆)
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0001', 'C004', '2025-02-02', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0002', 'C007', '2025-03-03', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0003', 'C010', '2025-04-04', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0004', 'C013', '2025-05-05', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0005', 'C016', '2025-06-06', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0006', 'C019', '2025-07-07', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0007', 'C022', '2025-08-08', '已取消');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0008', 'C025', '2025-09-09', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0009', 'C003', '2025-10-10', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0010', 'C006', '2025-11-11', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0011', 'C009', '2025-12-12', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0012', 'C012', '2025-01-13', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0013', 'C015', '2025-02-14', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0014', 'C018', '2025-03-15', '已取消');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0015', 'C021', '2025-04-16', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0016', 'C024', '2025-05-17', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0017', 'C002', '2025-06-18', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0018', 'C005', '2025-07-19', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0019', 'C008', '2026-08-20', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0020', 'C011', '2026-09-21', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0021', 'C014', '2026-10-22', '已取消');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0022', 'C017', '2026-11-23', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0023', 'C020', '2026-12-24', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0024', 'C023', '2026-01-25', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0025', 'C001', '2026-02-26', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0026', 'C004', '2026-03-27', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0027', 'C007', '2026-04-01', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0028', 'C010', '2026-05-02', '已取消');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0029', 'C013', '2026-06-03', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0030', 'C016', '2026-07-04', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0031', 'C019', '2026-08-05', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0032', 'C022', '2026-09-06', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0033', 'C025', '2026-10-07', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0034', 'C003', '2026-11-08', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0035', 'C006', '2026-12-09', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0036', 'C009', '2026-01-10', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0037', 'C012', '2026-02-11', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0038', 'C015', '2026-03-12', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0039', 'C018', '2026-04-13', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0040', 'C021', '2026-05-14', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0041', 'C024', '2026-06-15', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0042', 'C002', '2026-07-16', '已取消');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0043', 'C005', '2026-08-17', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0044', 'C008', '2026-09-18', '已完成');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES ('O0045', 'C011', '2026-10-19', '已完成');

-- 匯入 order_items (90 筆)
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0001', 'O0001', 'P0008', 2, 2150.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0002', 'O0001', 'P0019', 3, 390.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0003', 'O0002', 'P0015', 3, 1600.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0004', 'O0002', 'P0001', 4, 610.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0005', 'O0002', 'P0012', 1, 940.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0006', 'O0003', 'P0022', 4, 1050.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0007', 'O0004', 'P0004', 1, 1270.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0008', 'O0004', 'P0015', 2, 1600.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0009', 'O0005', 'P0011', 2, 720.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0010', 'O0005', 'P0022', 3, 1050.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0011', 'O0005', 'P0008', 4, 2150.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0012', 'O0006', 'P0018', 3, 2260.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0013', 'O0007', 'P0025', 4, 1710.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0014', 'O0007', 'P0011', 1, 720.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0015', 'O0008', 'P0007', 1, 1930.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0016', 'O0008', 'P0018', 2, 2260.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0017', 'O0008', 'P0004', 3, 1270.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0018', 'O0009', 'P0014', 2, 1380.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0019', 'O0010', 'P0021', 3, 830.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0020', 'O0010', 'P0007', 4, 1930.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0021', 'O0011', 'P0003', 4, 1050.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0022', 'O0011', 'P0014', 1, 1380.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0023', 'O0011', 'P0025', 2, 1710.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0024', 'O0012', 'P0010', 1, 500.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0025', 'O0013', 'P0017', 2, 2040.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0026', 'O0013', 'P0003', 3, 1050.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0027', 'O0014', 'P0024', 3, 1490.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0028', 'O0014', 'P0010', 4, 500.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0029', 'O0014', 'P0021', 1, 830.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0030', 'O0015', 'P0006', 4, 1710.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0031', 'O0016', 'P0013', 2, 1160.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0032', 'O0016', 'P0020', 1, 610.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0033', 'O0017', 'P0023', 3, 1270.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0034', 'O0017', 'P0013', 2, 1160.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0035', 'O0017', 'P0006', 3, 1710.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0036', 'O0018', 'P0016', 1, 1820.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0037', 'O0019', 'P0027', 2, 2150.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0038', 'O0019', 'P0016', 3, 1820.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0039', 'O0020', 'P0028', 4, 2370.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0040', 'O0020', 'P0017', 1, 2040.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0041', 'O0020', 'P0023', 2, 1270.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0042', 'O0021', 'P0030', 3, 720.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0043', 'O0022', 'P0029', 4, 500.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0044', 'O0022', 'P0027', 1, 2150.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0045', 'O0023', 'P0032', 1, 1160.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0046', 'O0023', 'P0028', 2, 2370.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0047', 'O0023', 'P0029', 3, 500.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0048', 'O0024', 'P0035', 2, 1820.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0049', 'O0025', 'P0031', 3, 940.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0050', 'O0025', 'P0032', 4, 1160.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0051', 'O0026', 'P0034', 4, 1600.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0052', 'O0026', 'P0035', 1, 1820.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0053', 'O0026', 'P0031', 2, 940.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0054', 'O0027', 'P0037', 3, 2260.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0055', 'O0028', 'P0040', 4, 830.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0056', 'O0028', 'P0034', 1, 1600.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0057', 'O0029', 'P0036', 1, 2040.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0058', 'O0029', 'P0037', 2, 2260.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0059', 'O0029', 'P0040', 3, 830.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0060', 'O0030', 'P0041', 2, 1050.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0061', 'O0031', 'P0042', 3, 1270.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0062', 'O0031', 'P0036', 4, 2040.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0063', 'O0032', 'P0043', 4, 1490.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0064', 'O0032', 'P0041', 1, 1050.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0065', 'O0032', 'P0042', 2, 1270.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0066', 'O0033', 'P0044', 3, 1710.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0067', 'O0034', 'P0046', 4, 2150.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0068', 'O0034', 'P0043', 1, 1490.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0069', 'O0035', 'P0047', 1, 2370.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0070', 'O0035', 'P0044', 2, 1710.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0071', 'O0035', 'P0046', 3, 2150.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0072', 'O0036', 'P0049', 2, 720.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0073', 'O0037', 'P0050', 3, 940.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0074', 'O0037', 'P0047', 4, 2370.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0075', 'O0038', 'P0052', 4, 1380.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0076', 'O0038', 'P0049', 1, 720.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0077', 'O0038', 'P0050', 2, 940.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0078', 'O0039', 'P0053', 3, 1600.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0079', 'O0040', 'P0054', 4, 1820.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0080', 'O0040', 'P0052', 1, 1380.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0081', 'O0041', 'P0055', 1, 2040.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0082', 'O0041', 'P0053', 2, 1600.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0083', 'O0041', 'P0054', 3, 1820.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0084', 'O0042', 'P0058', 2, 610.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0085', 'O0043', 'P0059', 3, 830.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0086', 'O0043', 'P0033', 1, 1380.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0087', 'O0044', 'P0025', 1, 1710.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0088', 'O0044', 'P0038', 2, 390.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0089', 'O0044', 'P0010', 3, 500.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES ('D0090', 'O0045', 'P0030', 2, 720.00);
