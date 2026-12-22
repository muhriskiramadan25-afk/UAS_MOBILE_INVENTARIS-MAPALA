import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/barang.dart';
import '../providers/barang_provider.dart';
import '../utils/kategori_style.dart';
import '../widgets/form_style.dart';
import '../widgets/label_chip.dart';

import 'barang_form_screen.dart';
import 'peminjaman_form_screen.dart';

class BarangDetailScreen extends StatelessWidget {
  final Barang barang;
  final bool anggota;

  const BarangDetailScreen({
    super.key,
    required this.barang,
    this.anggota = false,
  });

  Future<void> _buka(BuildContext context, Widget layar) async {
    final hasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => layar),
    );

    if (hasil == true && context.mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> _hapus(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus barang?'),
        content: Text('"${barang.nama}" akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (ok != true || !context.mounted) return;

    if (barang.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ID barang tidak ditemukan'),
        ),
      );
      return;
    }

    final prov = context.read<BarangProvider>();
    await prov.delete(barang.id!);

    if (!context.mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final warna = warnaKategori(barang.kategori);
    final dipinjam = barang.jumlah - barang.tersedia;

    final rasio = barang.jumlah == 0 ? 0.0 : barang.tersedia / barang.jumlah;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Barang'),
        actions: anggota
            ? null
            : [
                IconButton(
                  icon: const Icon(Icons.edit),
                  tooltip: 'Ubah',
                  onPressed: () {
                    _buka(
                      context,
                      BarangFormScreen(barang: barang),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  tooltip: 'Hapus',
                  onPressed: () => _hapus(context),
                ),
              ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  if (barang.foto != null && barang.foto!.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.file(
                        File(barang.foto!),
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) {
                          return const Icon(
                            Icons.broken_image,
                            size: 60,
                          );
                        },
                      ),
                    )
                  else
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: warna.shade100,
                      child: Icon(
                        ikonKategori(barang.kategori),
                        size: 40,
                        color: warna.shade800,
                      ),
                    ),
                  const SizedBox(height: 12),
                  Text(
                    barang.nama,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      LabelChip(
                        label: barang.kategori,
                        warna: warna,
                      ),
                      LabelChip(
                        label: barang.kondisi,
                        warna: warnaKondisi(barang.kondisi),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ketersediaan',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: rasio,
                      minHeight: 10,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tersedia ${barang.tersedia} dari '
                    '${barang.jumlah} unit - Dipinjam $dipinjam',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Catatan',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    barang.catatan?.isNotEmpty == true ? barang.catatan! : '-',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: tombolUtama,
            icon: const Icon(Icons.outbox),
            label: Text(
              barang.tersedia > 0
                  ? (anggota ? 'Ajukan Peminjaman' : 'Pinjamkan')
                  : 'Stok habis',
            ),
            onPressed: barang.tersedia > 0
                ? () {
                    _buka(
                      context,
                      PeminjamanFormScreen(barang: barang),
                    );
                  }
                : null,
          ),
        ],
      ),
    );
  }
}
