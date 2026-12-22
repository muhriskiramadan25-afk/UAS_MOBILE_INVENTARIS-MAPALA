import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/barang.dart';
import '../models/peminjaman.dart';

class DatabaseService {
  DatabaseService._();

  static final DatabaseService instance = DatabaseService._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;

    final path = join(
      await getDatabasesPath(),
      'mapala_inventaris.db',
    );

    _db = await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE barang(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT NOT NULL,
            kategori TEXT NOT NULL,
            jumlah INTEGER NOT NULL,
            tersedia INTEGER NOT NULL,
            kondisi TEXT NOT NULL,
            catatan TEXT,
            foto TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE peminjaman(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            barang_id INTEGER NOT NULL,
            nama_barang TEXT NOT NULL,
            peminjam TEXT NOT NULL,
            nim TEXT NOT NULL,
            jumlah INTEGER NOT NULL,
            tgl_pinjam TEXT NOT NULL,
            tgl_kembali TEXT,
            status TEXT NOT NULL,
            uid_anggota TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE barang ADD COLUMN foto TEXT',
          );
        }

        if (oldVersion < 3) {
          await db.execute(
            'ALTER TABLE peminjaman ADD COLUMN uid_anggota TEXT',
          );
        }
      },
    );

    return _db!;
  }

  // ---------- BARANG ----------
  Future<List<Barang>> getBarang() async {
    final db = await database;
    final rows = await db.query('barang', orderBy: 'nama ASC');
    return rows.map(Barang.fromMap).toList();
  }

  Future<void> insertBarang(Barang b) async {
    final db = await database;
    await db.insert('barang', b.toMap());
  }

  Future<void> updateBarang(Barang b) async {
    final db = await database;
    await db.update(
      'barang',
      b.toMap(),
      where: 'id = ?',
      whereArgs: [b.id],
    );
  }

  Future<void> deleteBarang(int id) async {
    final db = await database;
    await db.delete('barang', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- PEMINJAMAN ----------
  Future<List<Peminjaman>> getPeminjaman() async {
    final db = await database;
    final rows = await db.query(
      'peminjaman',
      orderBy: 'id DESC',
    );
    return rows.map(Peminjaman.fromMap).toList();
  }

  // Mengambil peminjaman berdasarkan UID anggota
  Future<List<Peminjaman>> getPeminjamanByUid(String uid) async {
    final db = await database;
    final rows = await db.query(
      'peminjaman',
      where: 'uid_anggota = ?',
      whereArgs: [uid],
      orderBy: 'id DESC',
    );
    return rows.map(Peminjaman.fromMap).toList();
  }

  // Menyimpan peminjaman dan mengurangi stok dalam satu transaksi
  Future<void> pinjam(Peminjaman p) async {
    final db = await database;

    await db.transaction((txn) async {
      await txn.insert('peminjaman', p.toMap());

      await txn.rawUpdate(
        'UPDATE barang SET tersedia = tersedia - ? WHERE id = ?',
        [p.jumlah, p.barangId],
      );
    });
  }

  Future<void> kembalikan(Peminjaman p) async {
    final db = await database;

    await db.transaction((txn) async {
      await txn.update(
        'peminjaman',
        {
          'status': 'Dikembalikan',
          'tgl_kembali': DateTime.now().toIso8601String(),
        },
        where: 'id = ?',
        whereArgs: [p.id],
      );

      await txn.rawUpdate(
        'UPDATE barang SET tersedia = tersedia + ? WHERE id = ?',
        [p.jumlah, p.barangId],
      );
    });
  }

  Future<void> deletePeminjaman(int id) async {
    final db = await database;
    await db.delete(
      'peminjaman',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
