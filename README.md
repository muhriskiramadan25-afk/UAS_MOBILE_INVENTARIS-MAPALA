# INVENTARIS MAPALA SUTHA

<p align="center">
  <strong>Aplikasi Manajemen Inventaris dan Peminjaman Perlengkapan Mapala Sutha</strong>
</p>

<p align="center">
  Aplikasi Android berbasis Flutter untuk membantu pengelolaan barang, peminjaman, dan pengembalian perlengkapan organisasi secara lebih terstruktur.
</p>

---

## IDENTITAS PENGEMBANG

- **Nama:** MUHAMMAD RISKI RAMADAN
- **NIM:** 701240092
- **Kelas:** SI 5
- **Mata Kuliah:** Pemrograman Mobile (SIF65005)
- **Dosen Pengampu:** Ahmad Nasukha, S.Hum., M.S.I.

---

## TENTANG APLIKASI

Inventaris MAPALA SUTHA merupakan aplikasi berbasis Android yang dikembangkan untuk membantu proses pendataan dan pengelolaan perlengkapan organisasi Mapala Sutha.

Aplikasi ini menyediakan fasilitas bagi admin dan anggota untuk mengakses informasi barang, mengelola data inventaris, serta melakukan proses peminjaman dan pengembalian perlengkapan.

Pengembangan aplikasi ini bertujuan untuk membuat pengelolaan inventaris menjadi lebih praktis, terorganisasi, dan mudah diakses.

## FITUR APLIKASI

### Admin
- Login administrator.
- Melihat dashboard.
- Melihat dan mengelola data barang.
- Menambahkan data barang.
- Melihat detail barang.
- Memantau peminjaman dan riwayat transaksi.

### Anggota
- Login anggota.
- Melihat daftar inventaris.
- Melihat detail dan ketersediaan barang.
- Mengajukan peminjaman barang.
- Melihat riwayat peminjaman.

### Fitur Pendukung
- Validasi formulir.
- Pencarian dan penyaringan kategori barang.
- Penyimpanan dan pengelolaan data.
- Pemilihan gambar melalui kamera atau galeri.

---

## TAMPILAN APLIKASI

Berikut dokumentasi hasil implementasi aplikasi Inventaris MAPALA SUTHA.

### 1. Halaman Login

![Halaman Login](screenshots/01-login.png)

### 2. Dashboard Admin

![Dashboard Admin](screenshots/02-dashboard-admin.png)

### 3. Dashboard Anggota

![Dashboard Anggota](screenshots/03-dashboard-anggota.jpeg)

### 4. Data Barang Admin

![Data Barang Admin](screenshots/04-data-barang-admin.png)

### 5. Data Barang Anggota

![Data Barang Anggota](screenshots/05-data-barang-anggota.png)

### 6. Form Tambah Barang

![Form Tambah Barang](screenshots/06-form-tambah-barang.png)

### 7. Detail Barang

![Detail Barang](screenshots/07-detail-barang.png)

### 8. Form Peminjaman

![Form Peminjaman](screenshots/08-form-peminjaman.png)

### 9. Riwayat Peminjaman

![Riwayat Peminjaman](screenshots/09-riwayat-peminjaman.png)

---

## TEKNOLOGI YANG DIGUNAKAN

- **Flutter** — Framework pengembangan aplikasi.
- **Dart** — Bahasa pemrograman.
- **Provider** — Pengelolaan state aplikasi.
- **SQLite (sqflite)** — Penyimpanan data lokal.
- **Firebase Authentication** — Autentikasi pengguna.
- **Cloud Firestore** — Layanan basis data Firebase.
- **image_picker** — Pengambilan gambar dari kamera atau galeri.

---

## STRUKTUR PROYEK

```text
UAS_MOBILE_INVENTARIS-GITHUB/
├── android/
├── assets/
│   ├── icon/
│   └── images/
├── lib/
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── services/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── screenshots/
├── test/
├── pubspec.yaml
├── pubspec.lock
├── README.md
└── .gitignore
```

---

## CARA MENJALANKAN APLIKASI

Pastikan Flutter dan Android SDK sudah terpasang.

1. Clone repositori:

```bash
git clone https://github.com/muhriskiramadan25-afk/UAS_MOBILE_INVENTARIS-MAPALA.git
```

2. Masuk ke folder proyek:

```bash
cd UAS_MOBILE_INVENTARIS-MAPALA
```

3. Instal dependensi:

```bash
flutter pub get
```

4. Jalankan aplikasi:

```bash
flutter run
```

**Catatan:** Konfigurasi Firebase diperlukan agar layanan autentikasi dan Firestore dapat digunakan.

---

## DOWNLOAD APLIKASI

File APK versi rilis dapat diperiksa melalui halaman GitHub Releases:

[**Buka GitHub Release v1.0.0**](https://github.com/muhriskiramadan25-afk/UAS_MOBILE_INVENTARIS-MAPALA/releases/tag/v1.0.0)

## REPOSITORI GITHUB

[**Inventaris MAPALA SUTHA - GitHub**](https://github.com/muhriskiramadan25-afk/UAS_MOBILE_INVENTARIS-MAPALA)

---

<p align="center">
  <strong>INVENTARIS MAPALA SUTHA</strong>
  <br>
  Dokumentasi Proyek UAS Pemrograman Mobile
  <br>
  2026
</p>
