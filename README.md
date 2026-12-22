@'

\# INVENTARIS MAPALA SUTHA



Aplikasi mobile untuk membantu pengelolaan inventaris, peminjaman, dan pengembalian perlengkapan UKM Mapala Sutha.



\## Identitas Mahasiswa



\- \*\*Nama:\*\* MUHAMMAD RISKI RAMADAN

\- \*\*NIM:\*\* 701240092

\- \*\*Kelas:\*\* SI 5

\- \*\*Mata Kuliah:\*\* Pemrograman Mobile (SIF65005)

\- \*\*Dosen Pengampu:\*\* Ahmad Nasukha, S.Hum., M.S.I

\- \*\*GitHub:\*\* muhriskiramadan25-afk



\## Latar Belakang



Pengelolaan inventaris organisasi membutuhkan pencatatan yang terstruktur agar informasi jumlah barang, kondisi, ketersediaan, serta riwayat peminjaman dapat diketahui dengan mudah.



Aplikasi Inventaris MAPALA SUTHA dikembangkan untuk membantu pengurus mengelola data barang dan transaksi peminjaman. Aplikasi menyediakan akses berdasarkan peran pengguna, yaitu Admin dan Anggota.



\## Fitur Aplikasi



\### Admin

\- Login menggunakan Firebase Authentication.

\- Menambah, melihat, mengubah, dan menghapus data barang.

\- Mengunggah foto barang melalui kamera atau galeri.

\- Melihat detail dan ketersediaan inventaris.

\- Mengelola transaksi peminjaman dan pengembalian.

\- Melihat riwayat peminjaman.



\### Anggota

\- Login menggunakan akun anggota.

\- Melihat daftar dan detail inventaris.

\- Melihat ketersediaan stok barang.

\- Mengajukan peminjaman barang.

\- Melihat informasi dan riwayat peminjaman.



\### Fitur Pendukung

\- Validasi formulir.

\- Pencarian barang berdasarkan nama.

\- Filter berdasarkan kategori.

\- Pengurangan stok saat peminjaman.

\- Penambahan stok saat pengembalian.

\- Penanganan kondisi loading, data kosong, dan error.

\- Penyimpanan data inventaris menggunakan SQLite.



\## Screenshot Aplikasi



\### Login dan Dashboard



| Login | Dashboard Admin | Dashboard Anggota |

|---|---|---|

| !\[Login](screenshots/01-login.png) | !\[Dashboard Admin](screenshots/02-dashboard-admin.png) | !\[Dashboard Anggota](screenshots/03-dashboard-anggota.png) |



\### Data Inventaris



| Data Barang Admin | Data Barang Anggota |

|---|---|

| !\[Data Barang Admin](screenshots/04-data-barang-admin.png) | !\[Data Barang Anggota](screenshots/05-data-barang-anggota.png) |



| Form Tambah Barang | Detail Barang |

|---|---|

| !\[Form Tambah Barang](screenshots/06-form-tambah-barang.png) | !\[Detail Barang](screenshots/07-detail-barang.png) |



\### Peminjaman



| Form Peminjaman | Riwayat Peminjaman |

|---|---|

| !\[Form Peminjaman](screenshots/08-form-peminjaman.png) | !\[Riwayat Peminjaman](screenshots/09-riwayat-peminjaman.png) |



\## Teknologi yang Digunakan



| Teknologi | Kegunaan |

|---|---|

| Flutter | Framework pengembangan aplikasi |

| Dart | Bahasa pemrograman |

| Provider | State management |

| SQLite (sqflite) | Penyimpanan lokal data inventaris |

| Firebase Authentication | Autentikasi pengguna |

| Cloud Firestore | Informasi pengguna dan peran |

| image\_picker | Mengambil foto dari kamera atau galeri |



\## Struktur Folder



UAS\_MOBILE\_INVENTARIS-GITHUB/

├── android/

├── assets/

├── lib/

│   ├── models/

│   ├── providers/

│   ├── screens/

│   ├── services/

│   ├── utils/

│   └── widgets/

├── screenshots/

├── test/

├── pubspec.yaml

├── pubspec.lock

├── README.md

└── .gitignore
