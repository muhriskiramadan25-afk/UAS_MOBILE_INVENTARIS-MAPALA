class Peminjaman {
  final int? id;
  final int barangId;
  final String namaBarang;
  final String peminjam;
  final String nim;
  final int jumlah;
  final String tglPinjam;
  final String status;
  final String? tglKembali;
  final String? uidAnggota;

  const Peminjaman({
    this.id,
    required this.barangId,
    required this.namaBarang,
    required this.peminjam,
    required this.nim,
    required this.jumlah,
    required this.tglPinjam,
    required this.status,
    this.tglKembali,
    this.uidAnggota,
  });

  bool get masihDipinjam => status == 'Dipinjam';

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'barang_id': barangId,
      'nama_barang': namaBarang,
      'peminjam': peminjam,
      'nim': nim,
      'jumlah': jumlah,
      'tgl_pinjam': tglPinjam,
      'status': status,
      'tgl_kembali': tglKembali,
      'uid_anggota': uidAnggota,
    };
  }

  factory Peminjaman.fromMap(Map<String, dynamic> map) {
    return Peminjaman(
      id: map['id'] as int?,
      barangId: map['barang_id'] as int,
      namaBarang: map['nama_barang'] as String,
      peminjam: map['peminjam'] as String,
      nim: map['nim'] as String,
      jumlah: map['jumlah'] as int,
      tglPinjam: map['tgl_pinjam'] as String,
      status: map['status'] as String,
      tglKembali: map['tgl_kembali'] as String?,
      uidAnggota: map['uid_anggota'] as String?,
    );
  }
}
