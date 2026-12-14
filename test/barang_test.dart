import 'package:flutter_test/flutter_test.dart';
import 'package:inventaris_mapala/models/barang.dart';

void main() {
  test('Barang toMap lalu fromMap menghasilkan data yang sama', () {
    const b = Barang(
      id: 1,
      nama: 'Tenda Dome',
      kategori: 'Camping',
      jumlah: 3,
      tersedia: 3,
      kondisi: 'Baik',
    );
    final hasil = Barang.fromMap(b.toMap());
    expect(hasil.nama, 'Tenda Dome');
    expect(hasil.jumlah, 3);
    expect(hasil.kondisi, 'Baik');
  });
}
