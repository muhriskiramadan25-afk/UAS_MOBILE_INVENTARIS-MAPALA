import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/peminjaman.dart';
import '../providers/barang_provider.dart';
import '../providers/peminjaman_provider.dart';
import '../utils/format.dart';
import '../widgets/label_chip.dart';
import '../widgets/state_views.dart';

class PeminjamanListScreen extends StatefulWidget {
  final bool anggota;

  const PeminjamanListScreen({
    super.key,
    this.anggota = false,
  });

  @override
  State<PeminjamanListScreen> createState() => _PeminjamanListScreenState();
}

class _PeminjamanListScreenState extends State<PeminjamanListScreen> {
  String _filter = 'Semua';
  String? _authError;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _muatData();
    });
  }

  Future<void> _muatData() async {
    final provider = context.read<PeminjamanProvider>();

    if (widget.anggota) {
      final uid = FirebaseAuth.instance.currentUser?.uid;

      if (uid == null) {
        setState(() {
          _authError = 'Silakan login kembali untuk melihat riwayat.';
        });
        return;
      }

      setState(() {
        _authError = null;
      });

      await provider.load(uid: uid);
    } else {
      await provider.load();
    }
  }

  Future<void> _kembalikan(
    BuildContext context,
    Peminjaman p,
  ) async {
    final pp = context.read<PeminjamanProvider>();
    final bp = context.read<BarangProvider>();
    final messenger = ScaffoldMessenger.of(context);

    await pp.kembalikan(p);
    await bp.load();

    if (!context.mounted) return;

    messenger.showSnackBar(
      SnackBar(
        content: Text('${p.namaBarang} dikembalikan'),
      ),
    );
  }

  Future<void> _hapus(
    BuildContext context,
    Peminjaman p,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus riwayat?'),
        content: Text(
          'Riwayat ${p.namaBarang} oleh ${p.peminjam} dihapus.',
        ),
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

    if (ok == true && context.mounted && p.id != null) {
      await context.read<PeminjamanProvider>().hapus(p.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pp = context.watch<PeminjamanProvider>();

    final data = pp.items.where((e) {
      if (_filter == 'Dipinjam') {
        return e.masihDipinjam;
      }

      if (_filter == 'Selesai') {
        return !e.masihDipinjam;
      }

      return true;
    }).toList();

    Widget body;

    if (_authError != null) {
      body = EmptyView(
        pesan: _authError!,
      );
    } else if (pp.isLoading) {
      body = const LoadingView();
    } else if (pp.error != null) {
      body = ErrorView(
        message: pp.error!,
        onRetry: _muatData,
      );
    } else if (pp.items.isEmpty) {
      body = EmptyView(
        pesan: widget.anggota
            ? 'Anda belum memiliki riwayat peminjaman.'
            : 'Belum ada data peminjaman.',
      );
    } else if (data.isEmpty) {
      body = const EmptyView(
        pesan: 'Tidak ada data untuk filter ini.',
      );
    } else {
      body = ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        itemCount: data.length,
        itemBuilder: (context, i) {
          final p = data[i];
          final aktif = p.masihDipinjam;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${p.namaBarang} x ${p.jumlah}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      LabelChip(
                        label: aktif ? 'Dipinjam' : 'Dikembalikan',
                        warna: aktif ? Colors.orange : Colors.green,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.person,
                        size: 16,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${p.peminjam} (${p.nim})',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.event,
                        size: 16,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Pinjam: ${formatTanggal(p.tglPinjam)}',
                        ),
                      ),
                    ],
                  ),
                  if (p.tglKembali != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.event_available,
                          size: 16,
                          color: Colors.black54,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Kembali: ${formatTanggal(p.tglKembali!)}',
                          ),
                        ),
                      ],
                    ),
                  ],

                  // Tombol pengelolaan hanya untuk admin.
                  if (!widget.anggota) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: aktif
                          ? FilledButton.tonalIcon(
                              onPressed: () {
                                _kembalikan(context, p);
                              },
                              icon: const Icon(
                                Icons.assignment_return,
                              ),
                              label: const Text('Kembalikan'),
                            )
                          : TextButton.icon(
                              onPressed: () {
                                _hapus(context, p);
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                              ),
                              label: const Text('Hapus riwayat'),
                            ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.anggota ? 'Riwayat Peminjaman Saya' : 'Peminjaman',
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'Semua',
                  label: Text('Semua'),
                ),
                ButtonSegment(
                  value: 'Dipinjam',
                  label: Text('Dipinjam'),
                ),
                ButtonSegment(
                  value: 'Selesai',
                  label: Text('Selesai'),
                ),
              ],
              selected: {_filter},
              onSelectionChanged: (s) {
                setState(() {
                  _filter = s.first;
                });
              },
            ),
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}
