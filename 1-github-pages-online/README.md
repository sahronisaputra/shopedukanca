# Edukanca - Bahan Kimia & Laboratorium

Website toko online **Edukanca** berbasis **HTML + Tailwind CSS + Firebase Firestore** yang siap dijalankan di **GitHub Pages** (100% gratis, aktif 24 jam).

## Cara Mengaktifkan di GitHub Pages
1. Upload seluruh file di folder ini (`index.html`, `.nojekyll`, `404.html`, `README.md`) ke repository GitHub publik Anda.
2. Buka tab **Settings** > menu **Pages**.
3. Pada bagian **Build and deployment** > **Branch**, pilih **`main`** dan folder **`/ (root)`**, lalu klik **Save**.
4. Tunggu 1-2 menit. Website Anda aktif di:
   `https://<username-github-anda>.github.io/<nama-repository>/`

## Menghubungkan Database Permanen (Firebase)
Agar pesanan pembeli dan perubahan katalog tersimpan permanen lintas perangkat (tidak hanya di browser lokal):
1. Buka `index.html`.
2. Cari bagian `MY_FIREBASE_CONFIG`.
3. Isi `apiKey`, `authDomain`, `projectId`, `storageBucket`, `messagingSenderId`, dan `appId` dari proyek Firebase Anda.
4. Simpan perubahan (`Commit changes`) di GitHub.

## Informasi Toko & Akses Admin
- **Alamat**: Cluster Sukamantri Residence Blok D No 11 RT 002 RW 019 Desa/Kel. Sukamantri Kec. Pasar Kemis, Kabupaten Tangerang, Banten
- **WhatsApp**: `085885463681`
- **Seller Centre (Admin)**: Username `edukanca` | Password `Endu123`
