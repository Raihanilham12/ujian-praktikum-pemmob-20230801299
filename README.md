# Ujian Praktikum Pemrograman Mobile - Paket 1 (Katalog Buku)

## Identitas Mahasiswa
* **Nama Lengkap:** [Muhammad Raihan Ilham]
* **NIM:** 20230801299
* **Kategori NIM:** NIM Ganjil (Paket 1 - Katalog Buku)
* **Kelas:** [Isi Kelas Anda, misal: CR001]
* **Program Studi:** Teknik Informatika - Universitas Esa Unggul

---

## Deskripsi Aplikasi
Aplikasi **Katalog Buku** berbasis Flutter yang dikembangkan untuk memenuhi Ujian Praktikum Pemrograman Mobile (Paket 1 - NIM Ganjil). Aplikasi ini mendukung pengelolaan daftar bacaan pribadi dengan fitur-fitur utama:
1. **Integrasi REST API (`http`):** Mengambil data katalog buku awal secara asinkron dari endpoint publik (`JSONPlaceholder`) saat penyimpanan lokal belum terisi.
2. **Penyimpanan Lokal Persisten (`path_provider`):** Menyimpan data perubahan, penambahan, penghapusan, dan status baca buku ke dalam file lokal `books.json`.
3. **Location-Based Service (`geolocator`):** Mengambil koordinat GPS (*Latitude* & *Longitude*) saat pengguna menambahkan buku baru dengan mekanisme *fallback* otomatis.
4. **Internasionalisasi / i18n (`flutter_localizations`):** Mendukung pergantian bahasa secara dinamis antara **Bahasa Inggris (EN)** dan **Bahasa Indonesia (ID)**.
5. **Tema Adaptif (Light & Dark Mode):** Mendukung perubahan tema terang dan gelap langsung dari bilah navigasi utama.

---

## Dokumentasi Tampilan Aplikasi (Screenshots)

### 1. Halaman Splash / Onboarding
![Halaman Splash](screenshots/1_splash.png)!

### 2. Halaman Utama Katalog Buku (Light Mode - EN)
![Katalog Light Mode](screenshots/2_home_light_en.png)

### 3. Halaman Utama Katalog Buku (Dark Mode - ID)
![Katalog Dark Mode](screenshots/3_home_dark_id.png)

### 4. Halaman Tambah Buku Baru & Lokasi GPS (LBS)
![Tambah Buku](screenshots/4_add_book.png)

### 5. Halaman Detail Buku
![Detail Buku](screenshots/5_detail_book.png)

### 6. Halaman Ringkasan Statistik & Pengaturan
![Ringkasan dan Pengaturan](screenshots/6_summary_settings.png)

---

## Hasil Pengujian Otomatis (`flutter test`)
Pengujian unit dan widget dilakukan menggunakan perintah `flutter test` dengan status seluruh pengujian berhasil (*All tests passed!*).

![Hasil Flutter Test](screenshots/7_flutter_test.png)

---

## Cara Menjalankan Proyek & Unduh APK
1. Jalankan `flutter pub get` untuk mengunduh seluruh dependensi.
2. Jalankan `flutter run` pada emulator Android atau perangkat fisik.
3. File installer Android (`app-release.apk`) dapat diunduh langsung pada bagian **Releases** di sisi kanan halaman repositori ini.
