class Peminjaman {
  final int? id;
  final int barangId;
  final String namaBarang; // disalin agar riwayat tetap terbaca
  final String peminjam;
  final String nim;
  final int jumlah;
  final String tglPinjam;
  final String? tglKembali;
  final String status; // 'Dipinjam' atau 'Dikembalikan'

  const Peminjaman({
    this.id,
    required this.barangId,
    required this.namaBarang,
    required this.peminjam,
    required this.nim,
    required this.jumlah,
    required this.tglPinjam,
    this.tglKembali,
    required this.status,
  });

  bool get masihDipinjam => status == 'Dipinjam';

  factory Peminjaman.fromMap(Map<String, dynamic> m) => Peminjaman(
        id: m['id'] as int?,
        barangId: m['barang_id'] as int,
        namaBarang: m['nama_barang'] as String,
        peminjam: m['peminjam'] as String,
        nim: m['nim'] as String,
        jumlah: m['jumlah'] as int,
        tglPinjam: m['tgl_pinjam'] as String,
        tglKembali: m['tgl_kembali'] as String?,
        status: m['status'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'barang_id': barangId,
        'nama_barang': namaBarang,
        'peminjam': peminjam,
        'nim': nim,
        'jumlah': jumlah,
        'tgl_pinjam': tglPinjam,
        'tgl_kembali': tglKembali,
        'status': status,
      };
}
