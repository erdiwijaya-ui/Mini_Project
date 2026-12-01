**Junior Data Analyst Mini Project: TheLook E-commerce**

Proyek mini analisis data berbasis **SQL** yang mensimulasikan tugas sehari-hari seorang **Junior Data Analyst** di **TheLook E-commerce**. Analisis ini berfokus pada analisis produk, identifikasi produk premium, evaluasi kategori produk, pesanan pelanggan, dan analisis penjualan per kategori untuk menghasilkan rekomendasi bisnis yang berbasis data (*data-driven insights*).

**Tujuan Project**

Sebagai **Junior Data Analyst** di **TheLook E-Commerce**, proyek ini bertujuan untuk membantu tim bisnis (Product, Marketing, CRM, dan Business Manager) dalam memahami katalog produk yang dijual, perilaku pesanan pelanggan, serta mengidentifikasi kategori produk yang memberikan kontribusi pendapatan terbesar.
Hasil dari analisis berbasis SQL ini diharapkan dapat menjadi landasan pengambilan keputusan berbasis data (data-driven decision making) untuk strategi inventaris, kampanye pemasaran produk premium, dan retensi pelanggan.

**Dataset**

Analisis ini menggunakan dataset publik yang tersedia di **Google BigQuery**:
Sumber Dataset : [bigquery-public-data.thelook_ecommerce](https://console.cloud.google.com/bigquery?authuser=2&project=my-project-okt2026&ws=!1m18!1m5!4m3!1sbigquery-public-data!2sthelook_ecommerce!3sorders!23sRESOURCE_LIST!1m6!12m5!1m3!1smy-project-okt2026!2sasia-southeast2!3s8f423d3c-3f6e-4daa-afed-de4b25dda4de!2e1!1m4!3m2!1sbigquery-public-data!2sthelook_ecommerce!23sTREE_NODE_SELECTION)

Tabel yang digunakan : 
1.	**products**: berisi informasi detail mengenai katalog produk (ID, nama, kategori, departemen, merek, harga retail, dll.).
2.	**users**: berisi data profil pelanggan (ID pelanggan, nama depan, nama belakang, demografi, dll.).
3.	**orders**: berisi catatan transaksi pesanan secara umum (ID pesanan, ID pelanggan, status pesanan, waktu pembuatan pesanan, dll.).
4.	**order_items**: berisi rincian item pada setiap pesanan (ID item, ID pesanan, ID produk, harga jual/sale_price, dll.).


**Pertanyaan Bisnis**
[view query](Mini_Project.sql)

**1.	Analisis Karakteristik Produk (Tim Product)**

Pertanyaan Bisnis: Seperti apa karakteristik umum dari 20 produk pertama yang dijual?

Pendekatan SQL: Mengambil nama produk, kategori, department, merek, dan harga retail dari tabel products dengan membatasi output sebanyak 20 baris (LIMIT 20).

**2.	Identifikasi Produk Premium (Tim Marketing)**

Pertanyaan Bisnis: Produk apa saja yang masuk ke dalam kategori premium (harga retail di atas $100) untuk target kampanye pemasaran eksklusif?

Pendekatan SQL: Memfilter tabel products dengan kondisi retail_price > 100, lalu mengurutkannya dari harga tertinggi ke terendah (ORDER BY retail_price DESC).

**3.	Evaluasi Kategori Produk (Tim Product)**

Pertanyaan Bisnis: Kategori produk mana yang memiliki variasi atau jumlah SKU produk terbanyak?

Pendekatan SQL: Melakukan agregasi COUNT(id) berdasarkan category pada tabel products, kemudian mengurutkannya dari jumlah produk terbanyak.

**4.	Pemetaan Pelanggan dan Pesanan (Tim CRM)**

Pertanyaan Bisnis: Siapa saja pelanggan yang telah melakukan pemesanan dan bagaimana status pesanan mereka saat ini?

Pendekatan SQL: Melakukan INNER JOIN antara tabel orders dan users menggunakan user_id untuk menampilkan order_id, status, created_at, serta nama lengkap pelanggan (first_name dan last_name).

**5.	Analisis Kontribusi Penjualan per Kategori (Manajer Bisnis)**

Pertanyaan Bisnis: Kategori produk apa yang menghasilkan total nilai penjualan (revenue) terbesar bagi perusahaan?

Pendekatan SQL: Menggabungkan tabel order_items dan products (JOIN pada product_id), lalu menghitung SUM(sale_price) yang dikelompokkan berdasarkan category dan diurutkan dari nilai pendapatan tertinggi.

**Insight**

Berdasarkan eksplorasi dan analisis data menggunakan Google BigQuery, berikut adalah rangkuman temuan utama (insights) dan rekomendasi strategis:

**1.	Dominasi Kategori Pakaian (Apparel) pada Katalog & Pendapatan**:

Insight: Kategori seperti Intimates, Jeans, Fashion Hoodies & Sweatshirts, dan Tops & Tees mendominasi baik dari segi jumlah variasi produk (SKU) maupun total nilai penjualan (revenue). Kategori Outerwear & Coats dan Jeans sering kali menjadi penyumbang pendapatan tertinggi karena kombinasi antara volume penjualan dan harga jual yang relatif tinggi.

Rekomendasi: Tim Product perlu menjaga ketersediaan stok (inventory) pada kategori-kategori utama ini agar tidak terjadi stockout, terutama pada musim-musim puncak belanja.

**2.	Peluang Kampanye Produk Premium ($100+)**:

Insight: Produk dengan harga di atas $100 didominasi oleh kategori Outerwear & Coats, Suits & Sport Coats, Jeans, dan Accessories dari merek-merek desainer ternama (dengan harga tertinggi mencapai kisaran $900+).

Rekomendasi: Tim Marketing dapat membuat segmen kampanye eksklusif (seperti VIP Loyalty Program atau iklan bertarget) khusus untuk produk-produk bermargin tinggi ini guna memaksimalkan Average Order Value (AOV).

**3.	Pemantauan Status Pesanan Pelanggan (CRM)**:

Insight: Melalui penggabungan data pelanggan dan pesanan, terlihat berbagai distribusi status pesanan mulai dari Complete, Shipped, Processing, hingga Cancelled dan Returned.

Rekomendasi: Tim CRM dapat memanfaatkan data ini untuk mengirimkan notifikasi otomatis (follow-up) bagi pesanan yang masih berstatus Processing serta melakukan survei retensi kepada pelanggan yang melakukan Cancelled atau Returned untuk menekan tingkat pembatalan di masa mendatang.
