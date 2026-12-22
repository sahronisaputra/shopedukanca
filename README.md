# Paket Lengkap Proyek Edukanca - Bahan Kimia & Laboratorium

Arsip ini berisi **seluruh versi kode** aplikasi toko online **Edukanca** dalam satu folder utama:

## 1. Folder `1-github-pages-online/` (Paling Praktis — Gratis & Online 24 Jam)
Cocok untuk langsung diunggah ke **GitHub Pages** atau **Cloudflare Pages** tanpa perlu menyalakan komputer server:
- `index.html` — Aplikasi web lengkap (24 katalog bahan kimia & alat lab, filter sifat bahan, keranjang, pengiriman, COD/QRIS/Transfer Bank, lacak pesanan, Seller Centre Admin, & koneksi Firebase Firestore)
- `.nojekyll` — Penanda agar GitHub Pages menyajikan file HTML statis secara langsung
- `404.html` — Pengalihan otomatis ke `index.html`
- `README.md` — Panduan upload GitHub Pages & pengisian `MY_FIREBASE_CONFIG`

## 2. Folder `2-backend-java-sql/` (Versi Server Mandiri — Java Spring Boot + PostgreSQL)
Cocok jika Anda ingin menjalankan server backend dan database PostgreSQL sendiri:
- `database/schema.sql` — Skrip pembuatan tabel database permanen beserta 24 produk awal & akun admin
- `backend-java/` — Proyek Maven Spring Boot (Java 17) dengan REST API lengkap
- `frontend/index.html` — Template halaman depan toko
- `README.md` — Panduan instalasi database & menjalankan `mvn spring-boot:run`

## Info Toko & Akses Admin
- **Alamat**: Cluster Sukamantri Residence Blok D No 11 RT 002 RW 019 Desa/Kel. Sukamantri Kec. Pasar Kemis, Kabupaten Tangerang, Banten
- **WhatsApp**: `085885463681`
- **Seller Centre (Admin)**: Username `edukanca` | Password `Endu123`
