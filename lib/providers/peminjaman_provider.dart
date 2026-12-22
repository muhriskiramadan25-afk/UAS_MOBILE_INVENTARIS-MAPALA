import 'package:flutter/foundation.dart';

import '../models/peminjaman.dart';
import '../utils/database_service.dart';

class PeminjamanProvider extends ChangeNotifier {
  final _db = DatabaseService.instance;

  List<Peminjaman> _items = [];
  bool _loading = false;
  String? _error;

  // Menyimpan UID untuk membatasi data anggota.
  String? _uidFilter;

  List<Peminjaman> get items => _items;
  bool get isLoading => _loading;
  String? get error => _error;

  int get jumlahAktif => _items.where((e) => e.masihDipinjam).length;

  Future<void> load({String? uid}) async {
    _uidFilter = uid;

    _loading = true;
    _error = null;
    notifyListeners();

    try {
      if (_uidFilter == null) {
        // Admin: mengambil seluruh data.
        _items = await _db.getPeminjaman();
      } else {
        // Anggota: hanya mengambil data miliknya.
        _items = await _db.getPeminjamanByUid(_uidFilter!);
      }
    } catch (e) {
      _error = 'Gagal memuat data: $e';
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> pinjam(Peminjaman p) async {
    await _db.pinjam(p);
    await load(uid: _uidFilter);
  }

  Future<void> kembalikan(Peminjaman p) async {
    await _db.kembalikan(p);
    await load(uid: _uidFilter);
  }

  Future<void> hapus(int id) async {
    await _db.deletePeminjaman(id);
    await load(uid: _uidFilter);
  }
}
