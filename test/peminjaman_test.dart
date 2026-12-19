import 'package:flutter_test/flutter_test.dart';
import 'package:inventaris_mapala/models/peminjaman.dart';
import 'package:inventaris_mapala/utils/format.dart';

void main() {
  const p = Peminjaman(
    id: 1,
    barangId: 2,
    namaBarang: 'Carrier 60L',
    peminjam: 'Budi',
    nim: '20230001',
    jumlah: 1,
    tglPinjam: '2026-12-14T08:05:00.000',
    status: 'Dipinjam',
  );

  test('Peminjaman toMap lalu fromMap menghasilkan data yang sama', () {
    final hasil = Peminjaman.fromMap(p.toMap());
    expect(hasil.namaBarang, 'Carrier 60L');
    expect(hasil.peminjam, 'Budi');
    expect(hasil.nim, '20230001');
    expect(hasil.jumlah, 1);
  });

  test('masihDipinjam bernilai true saat status Dipinjam', () {
    expect(p.masihDipinjam, true);
  });

  test('masihDipinjam bernilai false saat status Dikembalikan', () {
    final selesai = Peminjaman.fromMap({
      ...p.toMap(),
      'status': 'Dikembalikan',
      'tgl_kembali': '2026-12-15T09:00:00.000',
    });
    expect(selesai.masihDipinjam, false);
    expect(selesai.tglKembali, isNotNull);
  });

  test('formatTanggal menghasilkan format dd/mm/yyyy hh:mm', () {
    expect(formatTanggal('2026-12-14T08:05:00.000'), '14/12/2026 08:05');
  });
}
