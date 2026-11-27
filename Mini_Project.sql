-- Analisis Produk
SELECT
    p.id AS product_id,
    p.name AS product_name,
    p.category AS category,
    p.department AS department,
    p.brand AS brand,
    p.retail_price AS retail_price
FROM `bigquery-public-data.thelook_ecommerce.products` AS p
order by p.retail_price desc
LIMIT 20;

-- Identifikasi Produk Premium
SELECT
    p.name AS product_name,
    p.category AS category,
    p.brand AS brand,
    p.retail_price AS retail_price
FROM `bigquery-public-data.thelook_ecommerce.products` AS p
WHERE p.retail_price > 100
ORDER BY p.retail_price DESC;

-- Evaluasi Kategori Produk
SELECT
    category,
    COUNT(id) AS jumlah_produk
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY jumlah_produk DESC;

-- Mengenal Pelanggan dan Pesanan
SELECT
    o.order_id AS order_id,
    o.status AS order_status,
    o.created_at AS order_created_at,
    u.first_name,
    u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN
    `bigquery-public-data.thelook_ecommerce.users` AS u
ON o.user_id = u.id
ORDER BY o.created_at DESC;

-- Analisis Penjualan per Kategori
SELECT
    u.category,
    SUM(o.sale_price) AS total_penjualan
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS o
JOIN
    `bigquery-public-data.thelook_ecommerce.products` AS u
ON o.product_id = u.id
GROUP BY u.category
ORDER BY total_penjualan DESC;