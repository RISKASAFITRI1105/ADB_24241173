Nama : Riska Safitri
Nim  : 24241173
Kelas: PTI/E
Modul: 2

-- ============================================================
--  FILE    : tr_penjualan_dqlab.sql
--  DESKRIPSI: Skrip MySQL lengkap untuk data transaksi penjualan DQLab
--  DIBUAT  : 2026
--  CARA PAKAI:
--    1. Buka MySQL Workbench / phpMyAdmin / terminal MySQL
--    2. Jalankan skrip ini (Run / SOURCE tr_penjualan_dqlab.sql)
-- ============================================================


-- ============================================================
-- 1. BUAT DAN PILIH DATABASE
-- ============================================================

CREATE DATABASE IF NOT EXISTS db_dqlab
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE db_dqlab;


-- ============================================================
-- 2. BUAT TABEL
-- ============================================================

DROP TABLE IF EXISTS tr_penjualan;

CREATE TABLE tr_penjualan (
    kode_urut_transaksi  INT            NOT NULL AUTO_INCREMENT,
    kode_transaksi       VARCHAR(20)    NOT NULL,
    kode_pelanggan       VARCHAR(20)    NOT NULL,
    tgl_transaksi        DATETIME       NOT NULL,
    no_urut              INT            NOT NULL,
    kode_produk          VARCHAR(20)    NOT NULL,
    nama_produk          VARCHAR(100)   NOT NULL,
    qty                  INT            NOT NULL DEFAULT 0,
    harga                DECIMAL(15,2)  NOT NULL DEFAULT 0.00,
    diskon_persen        DECIMAL(5,2)   NOT NULL DEFAULT 0.00,

    -- Kolom kalkulasi otomatis
    subtotal             DECIMAL(15,2)  GENERATED ALWAYS AS (
                             ROUND(qty * harga * (1 - diskon_persen / 100), 2)
                         ) STORED,

    PRIMARY KEY (kode_urut_transaksi),
    INDEX idx_kode_transaksi  (kode_transaksi),
    INDEX idx_kode_pelanggan  (kode_pelanggan),
    INDEX idx_tgl_transaksi   (tgl_transaksi),
    INDEX idx_kode_produk     (kode_produk)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='Tabel transaksi penjualan DQLab';


-- ============================================================
-- 3. INSERT DATA (15 baris dari file CSV)
-- ============================================================

INSERT INTO tr_penjualan
    (kode_urut_transaksi, kode_transaksi, kode_pelanggan, tgl_transaksi,
     no_urut, kode_produk, nama_produk, qty, harga, diskon_persen)
VALUES
    (1,  'tr-001', 'dqlabcust07', '2020-05-01 00:00:00', 1, 'prod-01', 'Kotak Pensil DQLab',              5,  62500.00,  0.00),
    (2,  'tr-001', 'dqlabcust07', '2020-05-01 00:00:00', 2, 'prod-03', 'Flash disk DQLab 32 GB',          1, 100000.00, 25.00),
    (3,  'tr-001', 'dqlabcust07', '2020-05-01 00:00:00', 3, 'prod-09', 'Buku Planner Agenda DQSQuad',     3,  92000.00,  0.00),
    (4,  'tr-001', 'dqlabcust07', '2020-05-01 00:00:00', 4, 'prod-04', 'Flashdisk DQLab 32 GB',           3,  40000.00,  0.00),
    (5,  'tr-002', 'dqlabcust00', '2020-05-01 00:00:00', 1, 'prod-03', 'Gift Voucher DQLab 100rb',        2, 100000.00,  0.00),
    (6,  'tr-002', 'dqlabcust00', '2020-05-01 00:00:00', 2, 'prod-10', 'Sticky Notes DQLab 500 sheets',   4,  55000.00,  0.00),
    (7,  'tr-002', 'dqlabcust00', '2020-05-01 00:00:00', 3, 'prod-07', 'Tas Travel Organizer DQLab',      1,  48000.00,  0.00),
    (8,  'tr-003', 'dqlabcust03', '2020-05-03 00:00:00', 1, 'prod-02', 'Flashdisk DQLab 64 GB',           2,  55000.00, 12.50),
    (9,  'tr-004', 'dqlabcust03', '2020-05-03 00:00:00', 1, 'prod-10', 'Sticky Notes DQLab 500 sheets',   5,  55000.00,  0.00),
    (10, 'tr-004', 'dqlabcust03', '2020-05-03 00:00:00', 2, 'prod-04', 'Flashdisk DQLab 32 GB',           4,  40000.00,  0.00),
    (11, 'tr-005', 'dqlabcust00', '2020-06-12 00:00:00', 1, 'prod-09', 'Buku Planner Agenda DQSQuad',     3,  92000.00,  0.00),
    (12, 'tr-005', 'dqlabcust00', '2020-06-12 00:00:00', 2, 'prod-01', 'Kotak Pensil DQLab',              1,  62500.00,  5.00),
    (13, 'tr-005', 'dqlabcust00', '2020-06-12 00:00:00', 3, 'prod-04', 'Flashdisk DQLab 32 GB',           2,  40000.00,  0.00),
    (14, 'tr-006', 'dqlabcust02', '2020-06-19 00:00:00', 1, 'prod-05', 'Gift Voucher DQLab 250rb',        4, 250000.00,  0.00),
    (15, 'tr-006', 'dqlabcust02', '2020-06-19 00:00:00', 2, 'prod-08', 'Gantungan Kunci DQLab',           2,  15800.00,  0.00);


-- ============================================================
-- 4. VERIFIKASI DATA
-- ============================================================

-- Cek jumlah baris (harus: 15)
SELECT COUNT(*) AS total_baris FROM tr_penjualan;

-- Lihat semua data beserta subtotal otomatis
SELECT
    kode_urut_transaksi,
    kode_transaksi,
    kode_pelanggan,
    DATE(tgl_transaksi)  AS tanggal,
    no_urut,
    kode_produk,
    nama_produk,
    qty,
    harga,
    diskon_persen,
    subtotal
FROM tr_penjualan
ORDER BY kode_urut_transaksi;


-- ============================================================
-- 5. CONTOH QUERY ANALISIS
-- ============================================================

-- 5a. Total penjualan per transaksi
SELECT
    kode_transaksi,
    kode_pelanggan,
    DATE(tgl_transaksi)       AS tanggal,
    COUNT(no_urut)            AS jumlah_item,
    SUM(qty)                  AS total_qty,
    SUM(subtotal)             AS total_bayar
FROM tr_penjualan
GROUP BY kode_transaksi, kode_pelanggan, tgl_transaksi
ORDER BY tgl_transaksi, kode_transaksi;

-- 5b. Total penjualan per pelanggan
SELECT
    kode_pelanggan,
    COUNT(DISTINCT kode_transaksi)  AS jumlah_transaksi,
    SUM(qty)                         AS total_qty,
    SUM(subtotal)                    AS total_belanja
FROM tr_penjualan
GROUP BY kode_pelanggan
ORDER BY total_belanja DESC;

-- 5c. Produk terlaris (berdasarkan qty)
SELECT
    kode_produk,
    nama_produk,
    SUM(qty)          AS total_terjual,
    SUM(subtotal)     AS total_pendapatan
FROM tr_penjualan
GROUP BY kode_produk, nama_produk
ORDER BY total_terjual DESC;

-- 5d. Penjualan per bulan
SELECT
    DATE_FORMAT(tgl_transaksi, '%Y-%m')  AS bulan,
    COUNT(DISTINCT kode_transaksi)        AS jumlah_transaksi,
    SUM(subtotal)                         AS total_pendapatan
FROM tr_penjualan
GROUP BY bulan
ORDER BY bulan;

-- ============================================================
-- SELESAI
-- ============================================================






-- ============================================================
--  FILE    : ms_produk_dqlab.sql
--  DESKRIPSI: Skrip MySQL lengkap untuk master data produk DQLab
--  DIBUAT  : 2026
--  CARA PAKAI:
--    1. Buka MySQL Workbench / phpMyAdmin / terminal MySQL
--    2. Pastikan database db_dqlab sudah ada (jalankan tr_penjualan_dqlab.sql dulu)
--    3. Jalankan skrip ini (Run / SOURCE ms_produk_dqlab.sql)
-- ============================================================


-- ============================================================
-- 1. PILIH DATABASE
-- ============================================================

CREATE DATABASE IF NOT EXISTS db_dqlab
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE db_dqlab;


-- ============================================================
-- 2. BUAT TABEL MASTER PRODUK
-- ============================================================

DROP TABLE IF EXISTS ms_produk;

CREATE TABLE ms_produk (
    kode_produk      VARCHAR(20)    NOT NULL,
    no_urut          INT            NOT NULL,
    kategori_produk  VARCHAR(50)    NOT NULL,
    nama_produk      VARCHAR(100)   NOT NULL,
    harga            DECIMAL(15,2)  NOT NULL DEFAULT 0.00,

    PRIMARY KEY (kode_produk),
    UNIQUE KEY uq_no_urut      (no_urut),
    INDEX      idx_kategori    (kategori_produk),
    INDEX      idx_nama_produk (nama_produk)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='Master data produk DQLab';


-- ============================================================
-- 3. INSERT DATA (10 produk dari file CSV)
-- ============================================================

INSERT INTO ms_produk
    (kode_produk, no_urut, kategori_produk, nama_produk, harga)
VALUES
    ('prod-01', 1,  'Alat Tulis Kantor',  'Kotak Pensil DQLab',                    62500.00),
    ('prod-02', 2,  'Aksesoris Komputer', 'Flashdisk DQLab 64 GB',                 55000.00),
    ('prod-03', 3,  'Gift & Voucher',     'Gift Voucher DQLab 100rb',              100000.00),
    ('prod-04', 4,  'Aksesoris Komputer', 'Flashdisk DQLab 32 GB',                 40000.00),
    ('prod-05', 5,  'Gift & Voucher',     'Gift Voucher DQLab 250rb',              250000.00),
    ('prod-06', 6,  'Alat Tulis Kantor',  'Pulpen Multifunction + Laser DQLab',    92500.00),
    ('prod-07', 7,  'Gift & Voucher',     'Tas Travel Organizer DigiSkills.id',    48000.00),
    ('prod-08', 8,  'Gift & Voucher',     'Gantungan Kunci DQLab',                 15800.00),
    ('prod-09', 9,  'Alat Tulis Kantor',  'Buku Planner Agenda DQLab',             92000.00),
    ('prod-10', 10, 'Alat Tulis Kantor',  'Sticky Notes DQLab 500 sheets',         55000.00);


-- ============================================================
-- 4. VERIFIKASI DATA
-- ============================================================

-- Cek jumlah baris (harus: 10)
SELECT COUNT(*) AS total_produk FROM ms_produk;

-- Lihat semua produk
SELECT
    kode_produk,
    no_urut,
    kategori_produk,
    nama_produk,
    FORMAT(harga, 0, 'id_ID') AS harga_rupiah
FROM ms_produk
ORDER BY no_urut;


-- ============================================================
-- 5. CONTOH QUERY ANALISIS
-- ============================================================

-- 5a. Jumlah produk per kategori
SELECT
    kategori_produk,
    COUNT(*)            AS jumlah_produk,
    MIN(harga)          AS harga_termurah,
    MAX(harga)          AS harga_termahal,
    AVG(harga)          AS rata_rata_harga
FROM ms_produk
GROUP BY kategori_produk
ORDER BY jumlah_produk DESC;

-- 5b. Produk paling mahal sampai termurah
SELECT
    kode_produk,
    kategori_produk,
    nama_produk,
    harga
FROM ms_produk
ORDER BY harga DESC;

-- 5c. JOIN dengan tabel transaksi (jika tr_penjualan sudah ada)
--     Melihat produk mana saja yang pernah terjual
SELECT
    p.kode_produk,
    p.kategori_produk,
    p.nama_produk,
    p.harga                           AS harga_satuan,
    COALESCE(SUM(t.qty), 0)           AS total_terjual,
    COALESCE(SUM(t.subtotal), 0)      AS total_pendapatan
FROM ms_produk p
LEFT JOIN tr_penjualan t ON p.kode_produk = t.kode_produk
GROUP BY p.kode_produk, p.kategori_produk, p.nama_produk, p.harga
ORDER BY total_pendapatan DESC;

-- 5d. Produk yang BELUM pernah terjual
SELECT
    p.kode_produk,
    p.kategori_produk,
    p.nama_produk,
    p.harga
FROM ms_produk p
LEFT JOIN tr_penjualan t ON p.kode_produk = t.kode_produk
WHERE t.kode_produk IS NULL;


-- ============================================================
-- SELESAI
-- ============================================================





-- Hapus database
DROP DATABASE IF EXISTS pti_mart;

-- Buat database
CREATE DATABASE pti_mart;

-- Gunakan database
USE pti_mart;

-- Buat tabel pelanggan
CREATE TABLE pelanggan (
    kode_pelanggan VARCHAR(20) PRIMARY KEY,
    no_urut INT NOT NULL,
    nama_pelanggan VARCHAR(50),
    alamat VARCHAR(100)
);

-- Insert 1 data awal
INSERT INTO pelanggan (
    kode_pelanggan,
    no_urut,
    nama_pelanggan,
    alamat
) VALUES
('dqlabcust', 0, 'Pelanggan Non Member', '-');

-- Insert multiple data
INSERT INTO pelanggan (
    kode_pelanggan,
    no_urut,
    nama_pelanggan,
    alamat
) VALUES
('dqlabcust01', 1, 'Eva Novianti, S.H.', 'Villa Sempilan, No. 67 - Kota B'),
('dqlabcust02', 2, 'Heidi Goh', 'Villa Sempilan, No. 11 - Kota B'),
('dqlabcust03', 3, 'Unang Handoko', 'Villa Sempilan, No. 1 - Kota B'),
('dqlabcust05', 5, 'Tommy Sinaga', 'Villa Permata Intan Berkilau, Blok A1/2'),
('dqlabcust06', 6, 'Irwan Setianto', 'Villa Gunung Seribu, Blok O1 - No. 1 - Kota C'),
('dqlabcust07', 7, 'Agus Cahyono', 'Villa Gunung Seribu, Blok F4 - No. 8'),
('dqlabcust08', 8, 'Maria Sirait', 'Villa Bukit Sagittarius, Gang. Sawit No. 3'),
('dqlabcust09', 9, 'Ir. Ita Nugraha', 'Villa Bukit Sagittarius, Gang. Kelapa No. 6'),
('dqlabcust10', 10, 'Djoko Wardoyo, Drs.', 'Villa Bukit Sagittarius, Blok A1 No. 1');

-- Cek hasil
SELECT * FROM pelanggan;
