import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../models/barang.dart';
import '../providers/barang_provider.dart';
import '../utils/foto_service.dart';
import '../utils/kategori_style.dart';
import '../widgets/form_style.dart';

class BarangFormScreen extends StatefulWidget {
  final Barang? barang; // null = tambah, ada isi = ubah
  const BarangFormScreen({super.key, this.barang});
  @override
  State<BarangFormScreen> createState() => _BarangFormScreenState();
}

class _BarangFormScreenState extends State<BarangFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nama, _jumlah, _catatan;
  late String _kategori, _kondisi;
  bool _saving = false;
  String? _foto;

  bool get _isEdit => widget.barang != null;

  @override
  void initState() {
    super.initState();
    final b = widget.barang;
    _nama = TextEditingController(text: b?.nama ?? '');
    _jumlah = TextEditingController(text: b?.jumlah.toString() ?? '');
    _catatan = TextEditingController(text: b?.catatan ?? '');
    _kategori = b?.kategori ?? kategoriBarang.first;
    _kondisi = b?.kondisi ?? kondisiBarang.first;
    _foto = b?.foto;
  }

  @override
  void dispose() {
    _nama.dispose();
    _jumlah.dispose();
    _catatan.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final old = widget.barang;
    final jumlah = int.parse(_jumlah.text.trim());
    final b = Barang(
      id: old?.id,
      nama: _nama.text.trim(),
      kategori: _kategori,
      jumlah: jumlah,
      tersedia: old == null ? jumlah : old.tersedia + (jumlah - old.jumlah),
      kondisi: _kondisi,
      catatan: _catatan.text.trim(),
      foto: _foto,
    );

    final prov = context.read<BarangProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      _isEdit ? await prov.update(b) : await prov.add(b);
      messenger.showSnackBar(
        SnackBar(
            content:
                Text(_isEdit ? 'Barang diperbarui' : 'Barang ditambahkan')),
      );
      navigator.pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      messenger.showSnackBar(SnackBar(content: Text('Gagal menyimpan: $e')));
    }
  }

  Future<void> _pilihFoto() async {
    final sumber = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Wrap(children: [
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: const Text('Ambil dengan kamera'),
            onTap: () => Navigator.pop(ctx, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Pilih dari galeri'),
            onTap: () => Navigator.pop(ctx, ImageSource.gallery),
          ),
        ]),
      ),
    );
    if (sumber == null) return;
    try {
      final path = await FotoService.ambil(sumber);
      if (path != null && mounted) setState(() => _foto = path);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengambil foto: $e')),
      );
    }
  }

  Widget _fotoPicker() {
    return Column(children: [
      GestureDetector(
        onTap: _pilihFoto,
        child: Container(
          height: 170,
          width: double.infinity,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: _foto == null
              ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo, size: 40, color: Colors.black45),
                    SizedBox(height: 8),
                    Text('Tambah foto barang (kamera atau galeri)'),
                  ],
                )
              : Image.file(
                  File(_foto!),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) =>
                      const Center(child: Icon(Icons.broken_image, size: 48)),
                ),
        ),
      ),
      if (_foto != null)
        TextButton.icon(
          onPressed: () => setState(() => _foto = null),
          icon: const Icon(Icons.delete_outline),
          label: const Text('Hapus foto'),
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Ubah Barang' : 'Tambah Barang')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _fotoPicker(),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nama,
              decoration: inputDeco('Nama barang', Icons.label),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Nama wajib diisi';
                if (v.trim().length < 3) return 'Minimal 3 karakter';
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              // ignore: deprecated_member_use
              value: _kategori,
              decoration: inputDeco('Kategori', Icons.category),
              items: kategoriBarang
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => _kategori = v!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _jumlah,
              keyboardType: TextInputType.number,
              decoration: inputDeco('Jumlah total', Icons.format_list_numbered),
              validator: (v) {
                final n = int.tryParse(v?.trim() ?? '');
                if (n == null) return 'Isi dengan angka';
                if (n < 1) return 'Minimal 1';
                final old = widget.barang;
                if (old != null && n < old.jumlah - old.tersedia) {
                  return 'Tidak boleh kurang dari yang sedang dipinjam '
                      '(${old.jumlah - old.tersedia})';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              // ignore: deprecated_member_use
              value: _kondisi,
              decoration: inputDeco('Kondisi', Icons.health_and_safety),
              items: kondisiBarang
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => _kondisi = v!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _catatan,
              maxLines: 3,
              decoration: inputDeco('Catatan (opsional)', Icons.notes),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: tombolUtama,
              icon: const Icon(Icons.save),
              onPressed: _saving ? null : _simpan,
              label: Text(_saving ? 'Menyimpan...' : 'Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
