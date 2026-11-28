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

## Screenshot Aplikasi

### 1. Home Screen (Daftar Pengumuman)
![Home Screen](screenshots/home.png)

### 2. Detail Screen (Detail Pengumuman & Komentar)
![Detail Screen](screenshots/detail&komentar.png)

### 3. Add Post Screen (Form Tambah Pengumuman)
![Add Post Screen](screenshots/tambahpengumuman.png)

### 4. Notifikasi SnackBar Setelah Pengumuman Berhasil Dibuat
![SnackBar Berhasil](screenshots/snackbarPengumumanDibuat.png)

### 5. Tampilan Error Saat Koneksi Internet Mati & Tombol Coba Lagi
![Error Koneksi](screenshots/internetMati.png)