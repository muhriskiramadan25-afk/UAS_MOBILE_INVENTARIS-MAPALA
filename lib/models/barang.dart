const kategoriBarang = [
  'Camping',
  'Pendakian',
  'Panjat Tebing',
  'Navigasi',
  'Pertolongan Pertama',
  'Lainnya',
];
const kondisiBarang = ['Baik', 'Rusak Ringan', 'Rusak Berat'];

class Barang {
  final int? id;
  final String nama;
  final String kategori;
  final int jumlah; // total stok
  final int tersedia; // stok yang ada di sekretariat
  final String kondisi;
  final String catatan;
  final String? foto; // path foto di penyimpanan aplikasi

  const Barang({
    this.id,
    required this.nama,
    required this.kategori,
    required this.jumlah,
    required this.tersedia,
    required this.kondisi,
    this.catatan = '',
    this.foto,
  });

  factory Barang.fromMap(Map<String, dynamic> m) => Barang(
        id: m['id'] as int?,
        nama: m['nama'] as String,
        kategori: m['kategori'] as String,
        jumlah: m['jumlah'] as int,
        tersedia: m['tersedia'] as int,
        kondisi: m['kondisi'] as String,
        catatan: (m['catatan'] as String?) ?? '',
        foto: m['foto'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'nama': nama,
        'kategori': kategori,
        'jumlah': jumlah,
        'tersedia': tersedia,
        'kondisi': kondisi,
        'catatan': catatan,
        'foto': foto,
      };
}
