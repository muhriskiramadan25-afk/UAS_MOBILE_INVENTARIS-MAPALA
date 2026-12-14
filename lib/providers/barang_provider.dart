import 'package:flutter/foundation.dart';
import '../models/barang.dart';
import '../services/database_service.dart';

class BarangProvider extends ChangeNotifier {
  final _db = DatabaseService.instance;

  List<Barang> _items = [];
  bool _loading = false;
  String? _error;

  List<Barang> get items => _items;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _db.getBarang();
    } catch (e) {
      _error = 'Gagal memuat data: $e';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> add(Barang b) async {
    await _db.insertBarang(b);
    await load();
  }

  Future<void> update(Barang b) async {
    await _db.updateBarang(b);
    await load();
  }

  Future<void> delete(int id) async {
    await _db.deleteBarang(id);
    await load();
  }
}
