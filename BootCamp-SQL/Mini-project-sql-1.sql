-- MINI PROJECT SQL: TheLook E-commerce
-- Dataset: bigquery-public-data.thelook_ecommerce
-- ============================================================

-- ------------------------------------------------------------
-- 1. Analisis Produk
-- Menampilkan 20 produk pertama dengan detail dasarnya
-- ------------------------------------------------------------
SELECT 
    name,
    category,
    department,
    brand,
    retail_price
FROM 
    `bigquery-public-data.thelook_ecommerce.products`
LIMIT 20;

-- ------------------------------------------------------------
-- 2. Identifikasi Produk Premium
-- Mencari produk dengan harga retail > 100, diurutkan termahal
-- ------------------------------------------------------------

SELECT 
    name,
    category,
    brand,
    retail_price
FROM 
    `bigquery-public-data.thelook_ecommerce.products`
WHERE 
    retail_price > 100
ORDER BY retail_price DESC;


-- ------------------------------------------------------------
-- 3. Evaluasi Kategori Produk
-- Hitung jumlah produk per kategori, diurutkan dari yang terbanyak
-- ------------------------------------------------------------

SELECT 
    category,
    COUNT(id) AS total_produk
FROM 
    `bigquery-public-data.thelook_ecommerce.products`
GROUP BY 
    category
ORDER BY 
    total_produk DESC;

-- ------------------------------------------------------------
-- 4. Mengenal Pelanggan dan Pesanan
-- Gabungkan tabel users dan orders untuk melihat detail pesanan pelanggan
-- ------------------------------------------------------------
SELECT 
    o.order_id,
    o.status AS order_status,
    o.created_at AS order_date,
    u.first_name,
    u.last_name
FROM 
    `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN 
    `bigquery-public-data.thelook_ecommerce.users` AS u
    ON o.user_id = u.id;

-- ------------------------------------------------------------
-- 5. Analisis Penjualan per Kategori
-- Hitung total penjualan (sale_price) berdasarkan kategori produk
-- ------------------------------------------------------------

SELECT 
    p.category,
    SUM(oi.sale_price) AS total_penjualan
FROM 
    `bigquery-public-data.thelook_ecommerce.order_items` AS oi
INNER JOIN 
    `bigquery-public-data.thelook_ecommerce.products` AS p
    ON oi.product_id = p.id
GROUP BY 
    p.category
ORDER BY 
    total_penjualan DESC;


