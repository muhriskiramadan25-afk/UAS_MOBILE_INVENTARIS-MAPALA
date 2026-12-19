# LANGKAH PASANG (lihat penjelasan lengkap di chat)

0. Pasang dulu paket_pengayaan.zip (grafik) dan paket_final.zip (README, tes).
1. git checkout -b fitur-pengayaan   (cabang aman)
2. TAHAP A (kamera): salin isi A_kamera ke C:\inventaris_mapala (Replace)
   flutter pub add image_picker path_provider
   flutter analyze ; flutter test ; flutter run -d f4e1b9a1
   git add . ; git commit -m "tambah foto barang dengan kamera dan galeri"
3. TAHAP B (login Firebase): siapkan Firebase Console + Gradle (lihat chat),
   salin isi B_firebase_auth ke C:\inventaris_mapala (Replace)
   flutter pub add firebase_core firebase_auth
   flutter analyze ; flutter test ; flutter run -d f4e1b9a1
   git add . ; git commit -m "tambah login registrasi dan logout firebase auth"
4. git checkout main ; git merge fitur-pengayaan
