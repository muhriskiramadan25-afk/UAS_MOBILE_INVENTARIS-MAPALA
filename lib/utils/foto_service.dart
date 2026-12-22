import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class FotoService {
  FotoService._();
  static final ImagePicker _picker = ImagePicker();

  /// Ambil foto dari kamera atau galeri, lalu salin ke folder aplikasi
  /// supaya tidak hilang. Mengembalikan path file, atau null kalau dibatalkan.
  static Future<String?> ambil(ImageSource sumber) async {
    final hasil = await _picker.pickImage(
      source: sumber,
      maxWidth: 1024,
      imageQuality: 80,
    );
    if (hasil == null) return null;

    final dir = await getApplicationDocumentsDirectory();
    final folder = Directory(p.join(dir.path, 'foto_barang'));
    if (!await folder.exists()) await folder.create(recursive: true);

    final nama =
        '${DateTime.now().millisecondsSinceEpoch}${p.extension(hasil.path)}';
    final tujuan = p.join(folder.path, nama);
    await File(hasil.path).copy(tujuan);
    return tujuan;
  }
}
