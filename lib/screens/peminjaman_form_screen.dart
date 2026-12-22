import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/barang.dart';
import '../models/peminjaman.dart';
import '../providers/barang_provider.dart';
import '../providers/peminjaman_provider.dart';
import '../widgets/form_style.dart';

class PeminjamanFormScreen extends StatefulWidget {
  final Barang barang;

  const PeminjamanFormScreen({super.key, required this.barang});

  @override
  State<PeminjamanFormScreen> createState() => _PeminjamanFormScreenState();
}

class _PeminjamanFormScreenState extends State<PeminjamanFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _peminjam = TextEditingController();
  final _nim = TextEditingController();
  final _jumlah = TextEditingController(text: '1');

  bool _saving = false;

  @override
  void dispose() {
    _peminjam.dispose();
    _nim.dispose();
    _jumlah.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan login terlebih dahulu'),
        ),
      );
      return;
    }

    setState(() => _saving = true);

    final p = Peminjaman(
      barangId: widget.barang.id!,
      namaBarang: widget.barang.nama,
      peminjam: _peminjam.text.trim(),
      nim: _nim.text.trim(),
      jumlah: int.parse(_jumlah.text.trim()),
      tglPinjam: DateTime.now().toIso8601String(),
      status: 'Dipinjam',
      uidAnggota: user.uid,
    );

    final pp = context.read<PeminjamanProvider>();
    final bp = context.read<BarangProvider>();

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    try {
      await pp.pinjam(p);
      await bp.load();

      if (!mounted) return;

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Peminjaman berhasil dicatat'),
        ),
      );

      navigator.pop(true);
    } catch (e) {
      if (!mounted) return;

      setState(() => _saving = false);

      messenger.showSnackBar(
        SnackBar(content: Text('Gagal: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pinjam: ${widget.barang.nama}'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.inventory_2),
                title: Text(widget.barang.nama),
                subtitle: Text(
                  'Stok tersedia: ${widget.barang.tersedia}',
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _peminjam,
              decoration: inputDeco(
                'Nama peminjam',
                Icons.person,
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nim,
              keyboardType: TextInputType.number,
              decoration: inputDeco('NIM', Icons.badge),
              validator: (v) {
                final s = v?.trim() ?? '';

                if (s.isEmpty) return 'NIM wajib diisi';
                if (int.tryParse(s) == null) {
                  return 'NIM harus angka';
                }
                if (s.length < 8) {
                  return 'NIM minimal 8 digit';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _jumlah,
              keyboardType: TextInputType.number,
              decoration: inputDeco(
                'Jumlah dipinjam',
                Icons.format_list_numbered,
              ),
              validator: (v) {
                final n = int.tryParse(v?.trim() ?? '');

                if (n == null) return 'Isi dengan angka';
                if (n < 1) return 'Minimal 1';

                if (n > widget.barang.tersedia) {
                  return 'Melebihi stok (${widget.barang.tersedia})';
                }

                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: tombolUtama,
              icon: const Icon(Icons.check),
              onPressed: _saving ? null : _simpan,
              label: Text(
                _saving ? 'Menyimpan...' : 'Simpan peminjaman',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
