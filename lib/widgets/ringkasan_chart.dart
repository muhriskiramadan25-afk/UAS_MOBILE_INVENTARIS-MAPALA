import 'package:flutter/material.dart';
import '../models/barang.dart';
import '../utils/kategori_style.dart';

/// Grafik batang sederhana: jumlah unit barang per kategori.
class RingkasanKategori extends StatelessWidget {
  final List<Barang> items;
  const RingkasanKategori({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final total = <String, int>{for (final k in kategoriBarang) k: 0};
    for (final b in items) {
      total[b.kategori] = (total[b.kategori] ?? 0) + b.jumlah;
    }
    final terisi = total.entries.where((e) => e.value > 0).toList();
    final maks = terisi.fold<int>(0, (a, e) => e.value > a ? e.value : a);
    if (maks == 0) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ringkasan unit per kategori',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            for (final e in terisi)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  SizedBox(
                    width: 120,
                    child: Text(
                      e.key,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: e.value / maks,
                        minHeight: 14,
                        color: warnaKategori(e.key).shade600,
                        backgroundColor: Colors.grey.shade200,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${e.value}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}
