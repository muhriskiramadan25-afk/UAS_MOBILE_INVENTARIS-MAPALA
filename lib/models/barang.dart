class Barang {
  final int? id;
  final String nama;
  final String kategori;
  final int jumlah;
  final int tersedia;
  final String kondisi;
  final String? catatan;
  final String? foto;

  const Barang({
    this.id,
    required this.nama,
    required this.kategori,
    required this.jumlah,
    required this.tersedia,
    required this.kondisi,
    this.catatan,
    this.foto,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'kategori': kategori,
      'jumlah': jumlah,
      'tersedia': tersedia,
      'kondisi': kondisi,
      'catatan': catatan,
      'foto': foto,
    };
  }

  factory Barang.fromMap(Map<String, dynamic> map) {
    return Barang(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kategori: map['kategori'] as String,
      jumlah: map['jumlah'] as int,
      tersedia: map['tersedia'] as int,
      kondisi: map['kondisi'] as String,
      catatan: map['catatan'] as String?,
      foto: map['foto'] as String?,
    );
  }
}
