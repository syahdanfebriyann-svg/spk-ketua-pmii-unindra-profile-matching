# SPK Pemilihan Ketua Organisasi PMII Komisariat UNINDRA (Profile Matching)

Sistem Pendukung Keputusan (SPK) untuk membantu proses evaluasi dan pemilihan calon ketua organisasi **PMII Komisariat UNINDRA** menggunakan metode **Profile Matching** (analisis selisih/*gap* nilai, pemetaan *Core Factor* dan *Secondary Factor*, serta perankingan alternatif kandidat).

## Identitas Proyek & Tim

* **Program Studi:** Teknik Informatika — Universitas Indraprasta PGRI (UNINDRA)
* **Kelas:** R7X
* **Kelompok:** Kelompok 1
* **Anggota Kelompok:**
  * Mochamad Syahdan Febriyan 1824
  * Andika Saputra 1843
  * Julian Permana 1822
  * Muhammad Dzaky Permana 1837

## Struktur Repositori

* `database/spk_pmii_unindra.sql` — Skema database dan data awal (kriteria, kandidat, penilaian, dan hasil akhir)
* `src/` — Kode sumber aplikasi berbasis Java (`Admin.java`, `User.java`, `Kriteria.java`, `Penilaian.java`, `HasilAkhir.java`)
* `docs/` — Dokumen pendukung dan dokumentasi proyek kelompok
* `.gitignore` — Aturan pengabaian berkas build, konfigurasi lokal, dan berkas sementara
* `README.md` — Dokumentasi utama repositori

## Ringkasan Alur Metode Profile Matching

1. Menentukan daftar kriteria penilaian beserta nilai target dan pembagian faktor (*Core Factor* & *Secondary Factor*).
2. Menginput data kandidat dan nilai penilaian pada setiap kriteria.
3. Menghitung nilai *gap* antara nilai kandidat dan nilai target, lalu mengonversinya menjadi bobot nilai *gap*.
4. Menghitung rata-rata *Core Factor* (CF) dan *Secondary Factor* (SF), kemudian menghitung nilai total dan menentukan peringkat kandidat.

## Cara Menggunakan

1. **Database:** Impor berkas `database/spk_pmii_unindra.sql` ke server database MySQL/MariaDB Anda.
2. **Kode Sumber:** Buka dan kompilasi berkas Java di dalam folder `src/` menggunakan IDE atau compiler Java pilihan Anda.
3. **Dokumentasi:** Periksa berkas pendukung pada folder `docs/` untuk detail rancangan sistem.
