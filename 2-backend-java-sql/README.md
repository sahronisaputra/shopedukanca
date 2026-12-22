# Paket Lengkap Proyek Edukanca - Bahan Kimia & Laboratorium

Folder ini berisi seluruh kumpulan skrip **Frontend**, **Backend Java Spring Boot**, dan **Database SQL** untuk aplikasi toko bahan kimia **Edukanca**.

## Struktur Folder
- `database/schema.sql` — Skrip pembuatan tabel PostgreSQL/MySQL lengkap dengan 24 produk awal dan akun admin.
- `backend-java/pom.xml` — Konfigurasi Maven Spring Boot (Java 17).
- `backend-java/src/main/java/id/edukanca/store/EdukancaApiApplication.java` — REST API lengkap (produk, checkout transaksional anti-timpa, lacak pesanan, update resi).
- `backend-java/src/main/resources/application.properties` — Pengaturan port server & koneksi database.
- `frontend/index.html` — Halaman antarmuka toko Edukanca.

## Cara Menjalankan
1. **Database**: Buat database `edukanca_db` di PostgreSQL (pgAdmin), lalu jalankan `database/schema.sql`.
2. **Backend Java**: Ubah password database pada `application.properties`, lalu jalankan:
   ```bash
   cd backend-java
   mvn spring-boot:run
   ```
   API aktif di `http://localhost:8080/api`.
3. **Frontend**: Buka `frontend/index.html` di browser atau unggah ke GitHub Pages / Cloudflare Pages.

## Info Toko & Akses
- **Alamat**: Cluster Sukamantri Residence Blok D No 11 RT 002 RW 019 Desa/Kel. Sukamantri Kec. Pasar Kemis, Kabupaten Tangerang, Banten
- **WhatsApp**: `085885463681`
- **Admin Seller Centre**: Username `edukanca` | Password `Endu123`
