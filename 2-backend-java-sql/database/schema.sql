-- ============================================================
-- DATABASE SCHEMA EDUKANCA - BAHAN KIMIA & LABORATORIUM
-- Kompatibel PostgreSQL (default) & MySQL (sesuaikan SERIAL -> AUTO_INCREMENT)
-- ============================================================

-- 1. Tabel Profil Toko & Pengaturan Admin (1 Baris Permanen)
CREATE TABLE store_settings (
    id INT PRIMARY KEY,
    store_name VARCHAR(150) NOT NULL,
    whatsapp VARCHAR(30) NOT NULL,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    admin_username VARCHAR(50) NOT NULL,
    admin_password VARCHAR(255) NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Tabel Katalog Produk Bahan Kimia & Alat Lab
CREATE TABLE products (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    category VARCHAR(100) NOT NULL,
    grade VARCHAR(100) NOT NULL,
    packaging VARCHAR(100) NOT NULL,
    hazard VARCHAR(50) NOT NULL,
    price BIGINT NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    sold INT NOT NULL DEFAULT 0,
    image_url TEXT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Tabel Pesanan Pembeli (Tersimpan permanen per ID Pesanan, anti-timpa)
CREATE TABLE orders (
    id VARCHAR(50) PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    customer_phone VARCHAR(30) NOT NULL,
    customer_address TEXT NOT NULL,
    shipping_name VARCHAR(150) NOT NULL,
    shipping_cost BIGINT NOT NULL DEFAULT 0,
    payment_method VARCHAR(100) NOT NULL,
    total_amount BIGINT NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Menunggu Konfirmasi',
    tracking_number VARCHAR(100) DEFAULT '',
    courier_driver VARCHAR(100) DEFAULT '',
    safety_checked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Tabel Rincian Item yang Dibeli pada Setiap Pesanan
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id VARCHAR(50) NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id VARCHAR(50) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    packaging VARCHAR(100),
    price BIGINT NOT NULL,
    qty INT NOT NULL
);

-- 5. Tabel Riwayat Progres Pengiriman (Timeline Log)
CREATE TABLE order_timeline (
    id SERIAL PRIMARY KEY,
    order_id VARCHAR(50) NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    status VARCHAR(50) NOT NULL,
    note TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- DATA AWAL PERMANEN EDUKANCA
-- ============================================================
INSERT INTO store_settings (id, store_name, whatsapp, address, city, admin_username, admin_password)
VALUES (
    1,
    'Edukanca - Bahan Kimia & Laboratorium',
    '085885463681',
    'Cluster Sukamantri Residence Blok D No 11 RT 002 RW 019 Desa/Kel. Sukamantri Kec. Pasar Kemis, Kabupaten Tangerang, Banten',
    'Kab. Tangerang - Pasar Kemis',
    'edukanca',
    'Endu123'
);

INSERT INTO products (id, name, category, grade, packaging, hazard, price, stock, sold, description) VALUES
('chem-001', 'Asam Klorida (HCl) 32% Teknis', 'Asam & Basa', 'Teknis (Industrial Grade)', 'Jerigen HDPE 1 Liter', 'Korosif', 18000, 45, 128, 'Larutan HCl 32% untuk pembersih kerak berat dan pengolahan air.'),
('chem-002', 'Natrium Hidroksida (NaOH) Caustic Soda Flake 98%', 'Asam & Basa', 'Teknis 98%', 'Plastik PE Tebal 1 Kg', 'Korosif', 22000, 60, 215, 'Soda api flake 98% untuk pembuatan sabun padat dan pelancar saluran air.'),
('chem-003', 'Asam Sulfat (H2SO4) 98% Pekat', 'Asam & Basa', 'Teknis 98%', 'Botol HDPE Khusus Asam 1 Liter', 'Korosif', 28000, 30, 84, 'Asam Sulfat pekat untuk kebutuhan laboratorium, industri kimia, dan pengolahan limbah.'),
('chem-004', 'Asam Asetat Glasial (CH3COOH) 99.8%', 'Asam & Basa', 'Teknis Murni 99.8%', 'Jerigen 1 Liter', 'Korosif', 32000, 35, 62, 'Asam cuka pekat (glacial acetic acid) untuk pelarut organik dan industri tekstil.'),
('chem-005', 'Kalium Hidroksida (KOH) Flake 90%', 'Asam & Basa', 'Teknis 90%', 'Standing Pouch Tebal 1 Kg', 'Korosif', 38000, 40, 97, 'Basa kuat flake putih untuk bahan baku sabun cair alami dan elektrolit.'),
('chem-006', 'Etanol (Ethanol) 96% Teknis Murni', 'Pelarut / Solvent', 'Teknis 96%', 'Jerigen 1 Liter', 'Mudah Terbakar', 27000, 80, 340, 'Pelarut alkohol 96% jernih untuk parfum dan pembersih alat lab.'),
('chem-007', 'Isopropyl Alcohol (IPA) 99.9%', 'Pelarut / Solvent', 'Pure 99.9%', 'Jerigen 1 Liter', 'Mudah Terbakar', 35000, 55, 190, 'Isopropanol murni cepat menguap tanpa residu, ideal untuk elektronik dan disinfeksi.'),
('chem-008', 'Aseton (Acetone) 99.5% Teknis', 'Pelarut / Solvent', 'Teknis 99.5%', 'Jerigen HDPE 1 Liter', 'Mudah Terbakar', 29000, 42, 112, 'Pelarut keton murni untuk membersihkan resin fiberglass, cat, dan alat gelas lab.'),
('chem-009', 'Methanol (Metanol) 99.8% Industri', 'Pelarut / Solvent', 'Teknis 99.8%', 'Jerigen 1 Liter', 'Mudah Terbakar', 19000, 70, 265, 'Pelarut metanol murni untuk campuran parfum laundry dan spiritus lab.'),
('chem-010', 'Toluene / Toluena Teknis Murni', 'Pelarut / Solvent', 'Teknis Murni', 'Jerigen 1 Liter', 'Mudah Terbakar', 33000, 28, 53, 'Pelarut aromatik daya larut tinggi untuk pengencer cat khusus dan lem industri.'),
('chem-011', 'Texapon N70 (SLES 70%) Bahan Sabun', 'Bahan Kimia Industri & Sabun', 'Cosmetic Grade', 'Pot Plastik 1 Kg', 'Aman / Non-B3', 31000, 90, 410, 'Bahan dasar pembuatan sabun cuci piring, deterjen cair, dan sampo.'),
('chem-012', 'Citric Acid (Asam Sitrat) Monohydrate', 'Bahan Kimia Industri & Sabun', 'Food Grade', 'Plastik Klip 1 Kg', 'Serbuk', 26000, 75, 280, 'Kristal asam sitrat serbaguna untuk pengatur keasaman dan pembersih kerak.'),
('chem-013', 'Sodium Bicarbonate (Soda Kue / NaHCO3)', 'Bahan Kimia Industri & Sabun', 'Food / Technical Grade', 'Plastik Klip 1 Kg', 'Serbuk', 16000, 85, 195, 'Serbuk halus Natrium Bikarbonat untuk penyangga pH kolam dan pembersih.'),
('chem-014', 'Gliserin (Glycerin) USP 99.7% Nabati', 'Bahan Kimia Industri & Sabun', 'USP Grade 99.7%', 'Botol HDPE 1 Liter', 'Cairan', 36000, 50, 148, 'Gliserin kental nabati untuk pelembap sabun, kosmetik, dan pengental cairan.'),
('chem-015', 'Hidrogen Peroksida (H2O2) 50%', 'Bahan Kimia Industri & Sabun', 'Teknis 50%', 'Jerigen Vented 1 Liter', 'Oksidator', 24000, 48, 176, 'Oksidator kuat dengan tutup berventilasi khusus untuk pemutih tekstil dan sterilisasi.'),
('chem-016', 'Kaporit Tablet / Granular TCCA 90%', 'Bahan Kimia Industri & Sabun', 'Water Treatment 90%', 'Toples / Pouch 1 Kg', 'Oksidator', 39000, 65, 220, 'Klorin aktif 90% untuk penjernihan air kolam renang dan disinfeksi tandon.'),
('chem-017', 'Aquades (Air Suling Murni) TDS 0 ppm', 'Reagen Laboratorium', 'Lab Grade', 'Jerigen 5 Liter', 'Aman / Non-B3', 20000, 100, 510, 'Air destilasi murni bebas mineral untuk pelarut reagen kimia.'),
('chem-018', 'Indikator Phenolphthalein (PP) 1% Siap Pakai', 'Reagen Laboratorium', 'Analytical Reagent', 'Botol Tetes 100 mL', 'Cairan', 25000, 40, 134, 'Larutan indikator titrasi asam-basa dalam botol tetes praktis.'),
('chem-019', 'Set Larutan Buffer Kalibrasi pH (4.01, 7.00, 10.01)', 'Reagen Laboratorium', 'Lab Calibration Standard', '3 Botol x 100 mL', 'Aman / Non-B3', 55000, 32, 89, 'Paket 3 botol larutan standar kalibrasi pH meter digital akurasi tinggi.'),
('chem-020', 'Kalium Permanganat (KMnO4) Kristal PA', 'Reagen Laboratorium', 'Pro Analis (PA)', 'Botol Gelap 100 Gram', 'Oksidator', 45000, 25, 74, 'Kristal ungu gelap Kalium Permanganat untuk titrasi permanganometri.'),
('chem-021', 'Sarung Tangan Nitril (Nitrile Gloves)', 'Alat Lab & APD', 'Powder-Free Lab Grade', '1 Box Isi 100 Pcs', 'Aman / Non-B3', 68000, 50, 165, 'Sarung tangan nitril bebas bedak tahan cipratan bahan kimia.'),
('chem-022', 'Gelas Beaker Borosilicate 500 mL', 'Alat Lab & APD', 'Borosilicate 3.3', '1 Pcs (Box + Bubble)', 'Aman / Non-B3', 42000, 38, 142, 'Gelas piala kaca borosilikat tahan panas untuk laboratorium.'),
('chem-023', 'Labu Erlenmeyer Borosilicate 250 mL', 'Alat Lab & APD', 'Borosilicate 3.3', '1 Pcs (Box + Bubble)', 'Aman / Non-B3', 37000, 44, 118, 'Labu Erlenmeyer leher sempit untuk proses titrasi dan pencampuran larutan.'),
('chem-024', 'Kertas Lakmus & pH Universal Strip (0-14)', 'Alat Lab & APD', 'Lab Testing Kit', '1 Box (100 Strip)', 'Aman / Non-B3', 23000, 70, 290, 'Paket strip uji pH universal rentang 0-14 lengkap dengan bagan warna.');
