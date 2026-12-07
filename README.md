# 🛍️ The Look E-Commerce: Exploratory SQL Analysis

![BigQuery](https://img.shields.io/badge/Google%20BigQuery-4285F4?style=for-the-badge&logo=google-cloud&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-CC2927?style=for-the-badge&logo=postgresql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

> *Hands-on SQL portfolio project exploring e-commerce sales performance, product catalog distribution, and customer order behavior using Google BigQuery.*

---

## 📌 Deskripsi & Tujuan Project
Project ini merupakan eksplorasi data berbasis SQL untuk membedah performa bisnis pada platform e-commerce fiktif **TheLook**. Fokus utama analisis ini adalah mempraktikkan teknik *querying*—mulai dari *filtering*, *aggregation*, hingga *table joins*—untuk menjawab pertanyaan bisnis terkait katalog produk, profil pelanggan, dan kontribusi pendapatan (*revenue*).

---

## 🗄️ Dataset & Skema Tabel
Analisis menggunakan dataset publik dari Google Cloud BigQuery:  
`bigquery-public-data.thelook_ecommerce`

| Nama Tabel | Deskripsi Singkat | Peran dalam Analisis |
| :--- | :--- | :--- |
| **`products`** | Katalog master produk (nama, kategori, brand, harga retail) | Analisis variasi stok & identifikasi produk premium |
| **`orders`** | Riwayat transaksi pesanan pelanggan | Melacak status dan detail transaksi |
| **`users`** | Data profil & demografi pelanggan | Menghubungkan transaksi dengan identitas pembeli |
| **`order_items`** | Detail item per transaksi beserta harga jual aktual | Menghitung total pendapatan (*revenue*) per kategori |

---

## 🔍 Pertanyaan Bisnis & Metodologi SQL

### 1. Eksplorasi Katalog Produk
* **Tujuan:** Menampilkan 20 sampel produk pertama beserta atribut utama (nama, kategori, departemen, merek, dan harga retail).
* **Teknik SQL:** `SELECT`, `LIMIT`

### 2. Identifikasi Produk Premium
* **Tujuan:** Menyaring produk dengan harga retail di atas `$100` dan mengurutkannya dari harga tertinggi untuk melihat segmen barang mewah.
* **Teknik SQL:** `WHERE`, `ORDER BY ... DESC`

### 3. Evaluasi Distribusi Kategori Produk
* **Tujuan:** Mengelompokkan dan menghitung total variasi SKU/produk pada setiap kategori dari yang terbanyak.
* **Teknik SQL:** `COUNT()`, `GROUP BY`, `ORDER BY`

### 4. Pemetaan Pelanggan & Pesanan
* **Tujuan:** Menggabungkan data transaksi dengan profil pembeli untuk melihat detail pesanan beserta nama pelanggan secara utuh.
* **Teknik SQL:** `INNER JOIN` / `LEFT JOIN` (`orders` + `users`)

### 5. Analisis Pendapatan (*Revenue*) per Kategori
* **Tujuan:** Menghitung total nilai penjualan kotor berdasarkan masing-masing kategori produk untuk menemukan penyumbang omzet terbesar.
* **Teknik SQL:** `SUM()`, `JOIN`, `GROUP BY`

> 🔗 **Akses Full Query:** [Lihat & Jalankan Query di Google Cloud Console](https://console.cloud.google.com/bigquery?sq=724966768458:9857975c230d4bc8916e127a6d744d91)

---

## 💡 Key Business Insights & Rekomendasi

### 📊 Temuan Utama: Dominasi Variasi Produk vs. Kontribusi Revenue
Berdasarkan perbandingan hasil **Evaluasi Kategori (Poin 3)** dan **Analisis Revenue (Poin 5)**:
* **Volume ≠ Revenue:** Kategori dengan variasi produk (SKU) terbanyak di katalog tidak otomatis menjadi penyumbang pendapatan terbesar.
* **Dampak *High-Ticket Items*:** Kategori bernilai tinggi atau produk khusus mampu menghasilkan total *revenue* yang jauh lebih besar meskipun pilihan produknya lebih sedikit.

### 🎯 Rekomendasi Bisnis
* **Optimasi Alokasi Inventaris (*Inventory Allocation*):** Seimbangkan alokasi modal dan ruang gudang dengan memprioritaskan ketersediaan stok pada kategori ber-margin dan ber-*revenue* tinggi, alih-alih sekadar memperbanyak variasi pada kategori berharga rendah.

---

## 🛠️ Tools & Environment
* **Data Warehouse:** Google BigQuery (Sandbox
