import 'package:flutter_test/flutter_test.dart';
import 'package:inventaris_mapala/models/barang.dart';

void main() {
  test('Barang menyimpan dan membaca path foto', () {
    const b = Barang(
      id: 1,
      nama: 'Carrier 60L',
      kategori: 'Pendakian',
      jumlah: 2,
      tersedia: 2,
      kondisi: 'Baik',
      foto: '/data/foto_barang/1.jpg',
    );
    final hasil = Barang.fromMap(b.toMap());
    expect(hasil.foto, '/data/foto_barang/1.jpg');
  });

  test('Barang tanpa foto tetap valid', () {
    final hasil = Barang.fromMap({
      'id': 2,
      'nama': 'Tali Kernmantle',
      'kategori': 'Panjat Tebing',
      'jumlah': 1,
      'tersedia': 1,
      'kondisi': 'Baik',
      'catatan': null,
    });
    expect(hasil.foto, isNull);
  });
}
