# NusaInfo — Aplikasi Portal Pengumuman (Flutter HTTP & REST API)

**NusaInfo** adalah aplikasi Flutter sederhana yang mengintegrasikan layanan REST API publik (`https://jsonplaceholder.typicode.com`) menggunakan package `http` untuk menampilkan daftar pengumuman, detail pengumuman beserta komentar, serta menambahkan pengumuman baru.

---

## Fitur Utama

* **Daftar Pengumuman (`GET /posts`)**: Menampilkan daftar pengumuman menggunakan `FutureBuilder` dan `ListView.builder` (dipanggil di `initState()`).
* **Pull-to-Refresh**: Menggunakan `RefreshIndicator` pada Home Screen untuk memuat ulang daftar pengumuman terbaru.
* **Detail Pengumuman & Komentar (`GET /posts/{id}/comments`)**: Menampilkan isi lengkap pengumuman yang dipilih beserta daftar komentar terkait.
* **Tambah Pengumuman (`POST /posts`)**: Form input judul dan isi pengumuman dengan validasi `GlobalKey<FormState>` dan pengiriman data JSON (`jsonEncode()`).
* **Notifikasi & Penanganan Error**:
  * Menampilkan `SnackBar` pada Home Screen setelah pengumuman berhasil dibuat menggunakan `await Navigator.push()`.
  * Menampilkan pesan error beserta tombol **"Coba Lagi"** ketika koneksi internet terputus atau gagal memuat data.

---

## Struktur Folder

```text
lib/
├── models/
│   ├── comment.dart
│   └── post.dart
├── services/
│   └── post_service.dart
├── screens/
│   ├── home_screen.dart
│   ├── detail_screen.dart
│   └── add_post_screen.dart
└── main.dart
```

---

## Cara Menjalankan Aplikasi

1. Clone repository ini:
   ```bash
   git clone <URL_REPOSITORY_GITHUB_ANDA>
   cd <NAMA_FOLDER_PROJECT>
   ```
2. Pasang seluruh dependensi:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi di emulator, perangkat fisik, atau browser:
   ```bash
   flutter run
   ```

---

## Screenshot Aplikasi

> **Catatan:** Letakkan file gambar hasil tangkapan layar aplikasi ke dalam folder `screenshots/` di root repository sesuai nama file di bawah ini agar gambar tampil di GitHub.


### 1. Home Screen (Daftar Pengumuman)
![Home Screen](C:\Users\resth\project\ppm_sesi2\ppm6\ppm_sesi6\screenshots\home.png)

### 2. Detail Screen (Detail Pengumuman & Komentar)
![Detail Screen](C:\Users\resth\project\ppm_sesi2\ppm6\ppm_sesi6\screenshots\detail&komentar.png)

### 3. Add Post Screen (Form Tambah Pengumuman)
![Add Post Screen](C:\Users\resth\project\ppm_sesi2\ppm6\ppm_sesi6\screenshots\tambah pengumuman.png)

### 4. Notifikasi SnackBar Setelah Pengumuman Berhasil Dibuat
![SnackBar Berhasil](C:\Users\resth\project\ppm_sesi2\ppm6\ppm_sesi6\screenshots\snackbar pengumuman dibuat.png)

### 5. Tampilan Error Saat Koneksi Internet Mati & Tombol Coba Lagi
![Error Koneksi](C:\Users\resth\project\ppm_sesi2\ppm6\ppm_sesi6\screenshots\internet mati.png)