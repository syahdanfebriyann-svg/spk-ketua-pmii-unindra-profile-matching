# Sistem Pendukung Keputusan Pemilihan Ketua Organisasi PMII Komisariat UNINDRA

> **Metode: Profile Matching**
> **Program Studi Teknik Informatika - Universitas Indraprasta PGRI (UNINDRA)**
> **Kelas R7X - Kelompok 1**

---

## Anggota Kelompok 1

- **Mochamad Syahdan Febriyan** (202343501824)
- **Andika Saputra** (202343501843)
- **Julian Permana** (202343501822)
- **Muhammad Dzaky Permana** (202343501837)

## Deskripsi Proyek

Sistem Pendukung Keputusan (SPK) untuk pemilihan Ketua Organisasi PMII (Pergerakan Mahasiswa Islam Indonesia) Komisariat UNINDRA berbasis desktop/web Java dengan menerapkan metode **Profile Matching**. Sistem mengevaluasi calon berdasarkan kriteria kompetensi, kepemimpinan, akademik, pengalaman organisasi, visi misi, dan wawancara untuk menghasilkan perangkingan objektif.

## Struktur Proyek

- `database/spk_pmii_unindra.sql` - Skema basis data MySQL
- `docs/Kel1_RPL.pdf` - Dokumentasi analisis, use case, activity, sequence, class diagram, dan laporan RPL
- `src/` - Source code Java (Admin, User, Kriteria, Penilaian, HasilAkhir)

## Fitur Utama

1. Autentikasi Admin & User (Login/Logout)
2. Manajemen Data Calon Ketua (C1 - C5)
3. Manajemen Bobot & Kriteria Penilaian
4. Perhitungan Evaluasi Gap Profile Matching (Core & Secondary Factor)
5. Rekapitulasi, Perangkingan Hasil Akhir & Cetak Laporan
```[cite: 2, 24, 50]