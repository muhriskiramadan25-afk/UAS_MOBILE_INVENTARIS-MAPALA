import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventaris_mapala/models/barang.dart';
import 'package:inventaris_mapala/widgets/ringkasan_chart.dart';

void main() {
  testWidgets('RingkasanKategori menampilkan judul dan kategori terisi',
      (tester) async {
    const data = [
      Barang(
        id: 1,
        nama: 'Tenda Dome',
        kategori: 'Camping',
        jumlah: 3,
        tersedia: 3,
        kondisi: 'Baik',
      ),
    ];
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: RingkasanKategori(items: data)),
    ));
    expect(find.text('Ringkasan unit per kategori'), findsOneWidget);
    expect(find.text('Camping'), findsOneWidget);
  });

  testWidgets('RingkasanKategori kosong tidak menampilkan apa pun',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: RingkasanKategori(items: [])),
    ));
    expect(find.text('Ringkasan unit per kategori'), findsNothing);
  });
}
