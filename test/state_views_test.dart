import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventaris_mapala/widgets/state_views.dart';

void main() {
  testWidgets('EmptyView menampilkan pesan data kosong', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: EmptyView(pesan: 'Belum ada barang')),
    ));
    expect(find.text('Belum ada barang'), findsOneWidget);
  });

  testWidgets('ErrorView menampilkan pesan dan tombol Coba lagi',
      (tester) async {
    var diulang = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ErrorView(message: 'Gagal memuat', onRetry: () => diulang = true),
      ),
    ));
    expect(find.text('Gagal memuat'), findsOneWidget);
    await tester.tap(find.text('Coba lagi'));
    expect(diulang, true);
  });

  testWidgets('LoadingView menampilkan indikator loading', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: LoadingView()),
    ));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
