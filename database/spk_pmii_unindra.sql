CREATE DATABASE IF NOT EXISTS spk_pmii_unindra;
USE spk_pmii_unindra;

-- Tabel Kriteria Penilaian
CREATE TABLE IF NOT EXISTS kriteria (
    id_kriteria INT AUTO_INCREMENT PRIMARY KEY,
    kode_kriteria VARCHAR(10) NOT NULL UNIQUE,
    nama_kriteria VARCHAR(100) NOT NULL,
    faktor ENUM('CF', 'SF') NOT NULL, -- CF = Core Factor, SF = Secondary Factor
    bobot_persen DECIMAL(5,2) NOT NULL,
    nilai_target INT NOT NULL
);

-- Tabel Kandidat / Alternatif Calon Ketua
CREATE TABLE IF NOT EXISTS kandidat (
    id_kandidat INT AUTO_INCREMENT PRIMARY KEY,
    nim VARCHAR(20) NOT NULL UNIQUE,
    nama_lengkap VARCHAR(100) NOT NULL,
    prodi VARCHAR(80) NOT NULL,
    angkatan VARCHAR(10) NOT NULL,
    status_kader VARCHAR(50) NOT NULL
);

-- Tabel Penilaian Kandidat per Kriteria (Skala 1 - 5)
CREATE TABLE IF NOT EXISTS penilaian (
    id_penilaian INT AUTO_INCREMENT PRIMARY KEY,
    id_kandidat INT NOT NULL,
    id_kriteria INT NOT NULL,
    nilai_input INT NOT NULL CHECK (nilai_input BETWEEN 1 AND 5),
    gap_nilai INT NOT NULL,
    bobot_gap DECIMAL(4,2) NOT NULL,
    FOREIGN KEY (id_kandidat) REFERENCES kandidat(id_kandidat) ON DELETE CASCADE,
    FOREIGN KEY (id_kriteria) REFERENCES kriteria(id_kriteria) ON DELETE CASCADE,
    UNIQUE KEY uq_kandidat_kriteria (id_kandidat, id_kriteria)
);

-- Tabel Rekap Hasil Akhir Profile Matching
CREATE TABLE IF NOT EXISTS hasil_akhir (
    id_hasil INT AUTO_INCREMENT PRIMARY KEY,
    id_kandidat INT NOT NULL UNIQUE,
    nilai_cf DECIMAL(6,3) NOT NULL,
    nilai_sf DECIMAL(6,3) NOT NULL,
    nilai_total DECIMAL(6,3) NOT NULL,
    peringkat INT NOT NULL,
    FOREIGN KEY (id_kandidat) REFERENCES kandidat(id_kandidat) ON DELETE CASCADE
);

-- Data Awal Kriteria (Contoh Core Factor & Secondary Factor)
INSERT INTO kriteria (kode_kriteria, nama_kriteria, faktor, bobot_persen, nilai_target) VALUES
('K1', 'Pemahaman Nilai & Ideologi PMII (Aswaja)', 'CF', 30.00, 4),
('K2', 'Kepemimpinan & Manajemen Organisasi', 'CF', 30.00, 4),
('K3', 'Kaderisasi & Pengelolaan Anggota', 'SF', 15.00, 4),
('K4', 'Komunikasi, Advokasi & Jejaring Eksternal', 'SF', 15.00, 4),
('K5', 'Rekam Jejak & Kedisiplinan Kegiatan', 'SF', 10.00, 4);

-- Data Contoh Kandidat (Silakan sesuaikan dengan data sebenarnya)
INSERT INTO kandidat (nim, nama_lengkap, prodi, angkatan, status_kader) VALUES
('202343500101', 'Kandidat 01', 'Teknik Informatika', '2023', 'Kader Aktif'),
('202343500102', 'Kandidat 02', 'Pendidikan Ekonomi', '2023', 'Kader Aktif'),
('202343500103', 'Kandidat 03', 'Bimbingan dan Konseling', '2023', 'Kader Aktif');