import 'package:flutter/foundation.dart';
import '../models/peminjaman.dart';
import '../services/database_service.dart';

class PeminjamanProvider extends ChangeNotifier {
  final _db = DatabaseService.instance;

  List<Peminjaman> _items = [];
  bool _loading = false;
  String? _error;

  List<Peminjaman> get items => _items;
  bool get isLoading => _loading;
  String? get error => _error;
  int get jumlahAktif => _items.where((e) => e.masihDipinjam).length;

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _db.getPeminjaman();
    } catch (e) {
      _error = 'Gagal memuat data: $e';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> pinjam(Peminjaman p) async {
    await _db.pinjam(p);
    await load();
  }

  Future<void> kembalikan(Peminjaman p) async {
    await _db.kembalikan(p);
    await load();
  }

  Future<void> hapus(int id) async {
    await _db.deletePeminjaman(id);
    await load();
  }
}
