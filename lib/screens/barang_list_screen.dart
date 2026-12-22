import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/barang.dart';
import '../providers/barang_provider.dart';
import '../utils/kategori_style.dart';
import '../widgets/form_style.dart';
import '../widgets/label_chip.dart';
import '../widgets/state_views.dart';
import 'barang_detail_screen.dart';
import 'barang_form_screen.dart';

class BarangListScreen extends StatefulWidget {
  final bool anggota;

  const BarangListScreen({
    super.key,
    this.anggota = false,
  });

  @override
  State<BarangListScreen> createState() => _BarangListScreenState();
}

class _BarangListScreenState extends State<BarangListScreen> {
  String _q = '';
  String? _kategori;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<BarangProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<BarangProvider>();

    final data = p.items.where((b) {
      final cocokNama = b.nama.toLowerCase().contains(_q.toLowerCase());
      final cocokKat = _kategori == null || b.kategori == _kategori;

      return cocokNama && cocokKat;
    }).toList();

    Widget body;

    if (p.isLoading) {
      body = const LoadingView();
    } else if (p.error != null) {
      body = ErrorView(
        message: p.error!,
        onRetry: p.load,
      );
    } else if (p.items.isEmpty) {
      body = const EmptyView(
        pesan: 'Belum ada barang yang tersedia.',
      );
    } else if (data.isEmpty) {
      body = const EmptyView(
        pesan: 'Tidak ada barang yang cocok.',
      );
    } else {
      body = ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
        itemCount: data.length,
        itemBuilder: (context, i) {
          return _BarangCard(
            barang: data[i],
            anggota: widget.anggota,
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.anggota ? 'Daftar Inventaris' : 'Data Barang',
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: inputDeco(
                'Cari nama barang',
                Icons.search,
              ),
              onChanged: (v) {
                setState(() => _q = v);
              },
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('Semua'),
                    selected: _kategori == null,
                    onSelected: (_) {
                      setState(() => _kategori = null);
                    },
                  ),
                ),
                for (final k in kategoriBarang)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(k),
                      selected: _kategori == k,
                      onSelected: (_) {
                        setState(() => _kategori = k);
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(child: body),
        ],
      ),
      floatingActionButton: widget.anggota
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BarangFormScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah'),
            ),
    );
  }
}

class _BarangCard extends StatelessWidget {
  final Barang barang;
  final bool anggota;

  const _BarangCard({
    required this.barang,
    required this.anggota,
  });

  @override
  Widget build(BuildContext context) {
    final warna = warnaKategori(barang.kategori);
    final habis = barang.tersedia == 0;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        leading: barang.foto != null
            ? CircleAvatar(
                radius: 24,
                backgroundImage: FileImage(
                  File(barang.foto!),
                ),
                onBackgroundImageError: (error, stack) {},
              )
            : CircleAvatar(
                radius: 24,
                backgroundColor: warna.shade100,
                child: Icon(
                  ikonKategori(barang.kategori),
                  color: warna.shade800,
                ),
              ),
        title: Text(
          barang.nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Wrap(
            spacing: 6,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                barang.kategori,
                style: const TextStyle(fontSize: 12),
              ),
              LabelChip(
                label: barang.kondisi,
                warna: warnaKondisi(barang.kondisi),
              ),
            ],
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${barang.tersedia}/${barang.jumlah}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: habis ? Colors.red : Colors.green.shade800,
              ),
            ),
            Text(
              habis ? 'habis' : 'tersedia',
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BarangDetailScreen(
                barang: barang,
                anggota: anggota,
              ),
            ),
          );
        },
      ),
    );
  }
}
