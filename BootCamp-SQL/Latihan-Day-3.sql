-- Soal 1 — Memeriksa Pesanan Terbaru (SELECT, FROM, ORDER BY, LIMIT)
-- Konteks Bisnis: Tim Operasional ingin memantau 10 transaksi pesanan paling baru yang masuk ke sistem untuk memastikan alur pencatatan berjalan normal.
-- Mas, saya mau liat 10 transaksi yang paling baru nih, bisa kapan ya dikasih
-- Instruksi: Tampilkan kolom order_id, user_id, status, dan created_at dari tabel orders. Urutkan dari pesanan yang paling baru (created_at terbaru) dan batasi hasilnya hanya 10 baris.

SELECT 
  order_id, 
  user_id, 
  status, 
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
ORDER BY created_at DESC
LIMIT 10;


-- Soal 2 — Memfilter Pesanan Selesai dengan Banyak Item (WHERE, AND)
-- Konteks Bisnis: Tim Gudang & Pengiriman ingin mengevaluasi pesanan yang sudah selesai dikirim (Complete) dan memiliki jumlah barang lebih dari 2 item dalam satu kali transaksi.
-- Instruksi: Tampilkan order_id, status, num_of_item, dan created_at dari tabel orders dengan syarat statusnya adalah 'Complete' DAN jumlah item (num_of_item) lebih besar dari 2. Batasi hasilnya 15 baris.

SELECT 
  order_id, 
  status, 
  num_of_item, 
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
  AND num_of_item > 2
LIMIT 15;


-- Soal 3 — Mengecek Daftar Status Pesanan (DISTINCT)
-- Konteks Bisnis: Sebagai analis baru, Anda perlu mengetahui apa saja jenis status pesanan yang tercatat di sistem The Look agar tidak salah mengetik nilai filter di kemudian hari.
-- Instruksi: Tampilkan daftar nilai unik (tanpa duplikasi) dari kolom status pada tabel orders.


SELECT DISTINCT status
FROM `bigquery-public-data.thelook_ecommerce.orders`;


-- Bagian A2: Tabel users (Profil & Demografi Pelanggan)
-- Soal 4 — Mengidentifikasi Sumber Akuisisi Pelanggan (DISTINCT)
-- Konteks Bisnis: Tim Marketing ingin melihat daftar seluruh kanal pemasaran (traffic source) yang berhasil mendatangkan pengguna baru ke aplikasi/web The Look.
-- Instruksi: Tampilkan daftar unik dari kolom traffic_source pada tabel users.

SELECT DISTINCT traffic_source
FROM `bigquery-public-data.thelook_ecommerce.users`;


-- Soal 5 — Mencari Segmen Pelanggan Muda dari Negara Tertentu (WHERE, AND, >=)
-- Konteks Bisnis: Tim Kampanye Regional sedang merancang promo khusus pelanggan berusia muda (18 hingga 25 tahun) yang berdomisili di Amerika Serikat ('United States').
-- Mas, saya mau buat campaign, untuk naikin traffic user, caranya gimana ?
-- Kirakira, marketing team punya rentang usia yang mau penetrasikan ga ya ?
-- Mau target campaign dari mana ? 
-- Summary: Marketing butuh campaign di usia (coba explore dulu deh, apakah banyak di 18 atau 25) dan campaignnya di domisili US
-- Instruksi: Tampilkan kolom id, first_name, age, gender, dan country dari tabel users untuk pelanggan yang berasal dari 'United States' DAN memiliki usia (age) minimal 18 (>= 18) serta maksimal 25 (<= 25). Batasi hasilnya 20 baris.

SELECT 
  id, 
  first_name, 
  age, 
  gender, 
  country
FROM `bigquery-public-data.thelook_ecommerce.users`
WHERE country = 'United States'
  AND age >= 18
  AND age <= 25
LIMIT 20;


-- Soal 6 — Mengurutkan Pelanggan Paling Senior (WHERE, ORDER BY DESC, LIMIT)
-- Konteks Bisnis: Tim Riset Pelanggan ingin mengetahui profil pelanggan perempuan ('F') dengan usia tertua yang terdaftar di platform.
-- Instruksi: Tampilkan id, first_name, last_name, age, dan country dari tabel users khusus untuk gender = 'F'. Urutkan berdasarkan usia (age) dari yang paling tua ke paling muda, lalu tampilkan 10 baris teratas.

SELECT 
  id, 
  first_name, 
  last_name, 
  age, 
  country
FROM `bigquery-public-data.thelook_ecommerce.users`
WHERE gender = 'F'
ORDER BY age DESC
LIMIT 10;


-- Bagian A3: Tabel events (Perilaku Pengunjung Website)
-- Soal 7 — Melacak Aktivitas Pembelian di Website (WHERE, ORDER BY, LIMIT)
-- Konteks Bisnis: Tim Produk ingin memeriksa log aktivitas pengunjung yang berhasil mencapai tahap pembelian ('purchase') di situs web untuk melihat waktu kejadian dan browser yang mereka gunakan.
-- Instruksi: Tampilkan kolom id, user_id, event_type, browser, dan created_at dari tabel events khusus untuk event_type = 'purchase'. Urutkan dari kejadian paling baru dan batasi hasilnya 15 baris.

SELECT 
  id, 
  user_id, 
  event_type, 
  browser, 
  created_at
FROM `bigquery-public-data.thelook_ecommerce.events`
WHERE event_type = 'purchase'
ORDER BY created_at DESC
LIMIT 15;


-- Soal 8 — Mengamati Pengunjung dari Mobile Browser Populer (WHERE, OR, LIMIT)
-- Konteks Bisnis: Tim UI/UX sedang menguji tampilan halaman utama ('home') dan ingin mengambil sampel pengunjung yang menggunakan browser 'Safari' ATAU 'Firefox'.
-- Instruksi: Tampilkan id, session_id, browser, traffic_source, dan event_type dari tabel events dengan kondisi browser = 'Safari' ATAU browser = 'Firefox'. Batasi hasilnya 20 baris.

SELECT 
  id, 
  session_id, 
  browser, 
  traffic_source, 
  event_type
FROM `bigquery-public-data.thelook_ecommerce.events`
WHERE browser = 'Safari'
   OR browser = 'Firefox'
LIMIT 20;


-- Soal 9 — Melihat Jenis Interaksi Web yang Tersedia (DISTINCT)
-- Konteks Bisnis: Tim Web Analytics meminta daftar seluruh tahapan aktivitas (event type) yang direkam oleh sistem pelacakan website.
-- Instruksi: Tampilkan daftar unik dari kolom event_type pada tabel events.

SELECT DISTINCT event_type
FROM `bigquery-public-data.thelook_ecommerce.events`;


-- Bagian B: Soal Tantangan / NICE TO HAVE (Bonus Exercises)
-- Bagian ini bersifat opsional bagi peserta yang sudah menyelesaikan Bagian A lebih cepat dan ingin melatih ketelitian dalam menggabungkan beberapa kondisi filter (AND, OR, !=) sekaligus pengurutan.
-- Nice to Have 1 — Pesanan Bermasalah dengan Kuantitas Tinggi (Tabel orders)
-- Konteks Bisnis: Tim Quality Control ingin menginvestigasi pesanan besar (num_of_item >= 3) yang statusnya bukan 'Complete' (misalnya dibatalkan, dikembalikan, atau masih tertahan) untuk mencari tahu potensi kendala operasional.
-- Instruksi: Tampilkan order_id, user_id, status, num_of_item, dan created_at dari tabel orders dengan syarat status != 'Complete' DAN num_of_item >= 3. Urutkan berdasarkan num_of_item terbanyak (DESC), lalu berdasarkan created_at terbaru (DESC), dan batasi 15 baris.



SELECT 
  order_id, 
  user_id, 
  status, 
  num_of_item, 
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status != 'Complete'
  AND num_of_item >= 3
ORDER BY num_of_item DESC, created_at DESC
LIMIT 15;


-- Nice to Have 2 — Evaluasi Trafik Berbayar / Kampanye pada Pelanggan Non-AS (Tabel users)
-- Konteks Bisnis: Tim Growth ingin melihat pengguna dari luar Amerika Serikat (country != 'United States') yang datang melalui sumber trafik 'Facebook' ATAU 'Display'.
-- Instruksi: Tampilkan id, first_name, country, traffic_source, dan created_at dari tabel users untuk pengguna yang country != 'United States' DAN memiliki traffic_source = 'Facebook' atau traffic_source = 'Display'. Urutkan dari pengguna terbaru (created_at DESC) dan tampilkan 20 baris.
-- (Catatan bagi peserta: Perhatikan penggunaan tanda kurung (...) saat menggabungkan operator AND dan OR agar logika filter berjalan akurat!)

SELECT 
  id, 
  first_name, 
  country, 
  traffic_source, 
  created_at
FROM `bigquery-public-data.thelook_ecommerce.users`
WHERE country != 'United States'
  AND (traffic_source = 'Facebook' OR traffic_source = 'Display')
ORDER BY created_at DESC
LIMIT 20;


-- Nice to Have 3 — Pemantauan Drop-off / Pembatalan di Website pada Jam/Hari Tertentu (Tabel events)
-- Konteks Bisnis: Tim Digital Experience ingin memeriksa aktivitas pengunjung yang melakukan pembatalan (event_type = 'cancel') atau meninggalkan item di keranjang (event_type = 'cart') khusus dari sumber trafik 'Email'.
-- Instruksi: Tampilkan id, user_id, session_id, event_type, browser, dan created_at dari tabel events dengan kriteria traffic_source = 'Email' DAN (event_type = 'cancel' ATAU event_type = 'cart'). Urutkan dari kejadian paling baru (created_at DESC) dan batasi 15 baris.

SELECT 
  id, 
  user_id, 
  session_id, 
  event_type, 
  browser, 
  created_at
FROM `bigquery-public-data.thelook_ecommerce.events`
WHERE traffic_source = 'Email'
  AND (event_type = 'cancel' OR event_type = 'cart')
ORDER BY created_at DESC
LIMIT 15;

