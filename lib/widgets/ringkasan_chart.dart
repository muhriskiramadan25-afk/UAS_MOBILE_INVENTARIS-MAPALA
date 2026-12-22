import 'package:flutter/material.dart';
import '../models/barang.dart';

class RingkasanKategori extends StatelessWidget {
  final List<Barang> items;

  const RingkasanKategori({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    final Map<String, int> ringkasan = {};

    for (final barang in items) {
      ringkasan[barang.kategori] =
          (ringkasan[barang.kategori] ?? 0) + barang.jumlah;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ringkasan unit per kategori',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...ringkasan.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(entry.key),
                    Text('${entry.value} unit'),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
