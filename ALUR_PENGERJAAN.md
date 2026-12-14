# ALUR PENGERJAAN (ikuti berurutan)

## A. Instalasi (sekali saja)
1. Instal Git (git-scm.com).
2. Unduh Flutter SDK dari docs.flutter.dev/install, ekstrak ke C:\src\flutter,
   tambahkan C:\src\flutter\bin ke PATH.
3. Instal Android Studio (centang Android SDK, Command-line Tools, Platform-Tools).
4. Buat emulator: Android Studio > Virtual Device Manager > Create Device.
5. Instal VS Code + ekstensi Flutter.
6. Jalankan: flutter doctor --android-licenses, lalu flutter doctor
   (target: Flutter, Android toolchain, Android Studio centang hijau).

## B. Menjalankan proyek ini
1. Ekstrak zip, buka folder inventaris_mapala di VS Code.
2. Buka terminal di folder itu, jalankan SATU KALI untuk membuat folder android/:
   flutter create --org id.ac.uinjambi --project-name inventaris_mapala .
   (file lib/ dan pubspec.yang sudah ada tidak ditimpa.
    Jika muncul test/widget_test.dart, HAPUS file itu.)
3. flutter pub get
4. Nyalakan emulator Android (atau colok HP dengan Debugging USB).
5. flutter run
6. Cek: flutter analyze   dan   flutter test

## C. Uji manual
1. Tambah barang (coba kosongkan nama: muncul validasi).
2. Buka detail > ubah > hapus (muncul dialog konfirmasi).
3. Pinjamkan barang: stok berkurang, beranda berubah.
4. Menu Peminjaman > Kembalikan: stok bertambah.

## D. GitHub (supaya commit tersebar >= 4 hari)
Repo publik: uas-mobile-<NIM>-inventaris-mapala
Hari 1: git init, commit "inisialisasi proyek flutter"
Hari 2: commit "tambah model dan database sqlite"
Hari 3: commit "tambah provider dan widget loading/kosong/error"
Hari 4: commit "tambah beranda dan daftar barang dengan pencarian"
Hari 5: commit "tambah form barang dengan validasi dan detail hapus"
Hari 6: commit "tambah peminjaman dan unit test"
Hari 7: commit "ganti nama dan ikon, tambah README dan screenshot"
Jangan commit semuanya sekaligus.

## E. Nama dan ikon
1. Nama: android/app/src/main/AndroidManifest.xml ubah android:label
   menjadi "Inventaris Mapala Sutha".
2. Ikon: taruh gambar 1024x1024 di assets/icon/icon.png, lalu:
   dart run flutter_launcher_icons

## F. Build APK
flutter build apk --release
File: build\app\outputs\flutter-apk\app-release.apk
Ganti nama: InventarisMapala_<NIM>_v1.0.0.apk
Uji di HP Android asli, lalu unggah ke GitHub Releases (tag v1.0.0).

## G. Luaran lain
- Screenshot minimal 5 layar di folder screenshots/ dan README.
- Laporan PDF (Bab 1-6, 12-20 halaman).
- Video 8-12 menit, wajah tampil.
- Daftarkan tema ke dosen lebih dulu.
