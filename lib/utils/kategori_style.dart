import 'package:flutter/material.dart';

// Daftar kategori barang
const List<String> kategoriBarang = [
  'Camping',
  'Pendakian',
  'Panjat Tebing',
  'Navigasi',
  'Pertolongan Pertama',
];

// Daftar kondisi barang
const List<String> kondisiBarang = [
  'Baik',
  'Rusak Ringan',
  'Rusak Berat',
];

// Ikon berdasarkan kategori
IconData ikonKategori(String k) {
  switch (k) {
    case 'Camping':
      return Icons.night_shelter;
    case 'Pendakian':
      return Icons.hiking;
    case 'Panjat Tebing':
      return Icons.landscape;
    case 'Navigasi':
      return Icons.explore;
    case 'Pertolongan Pertama':
      return Icons.medical_services;
    default:
      return Icons.inventory_2;
  }
}

// Warna berdasarkan kategori
MaterialColor warnaKategori(String k) {
  switch (k) {
    case 'Camping':
      return Colors.teal;
    case 'Pendakian':
      return Colors.green;
    case 'Panjat Tebing':
      return Colors.brown;
    case 'Navigasi':
      return Colors.blue;
    case 'Pertolongan Pertama':
      return Colors.red;
    default:
      return Colors.blueGrey;
  }
}

// Warna berdasarkan kondisi barang
MaterialColor warnaKondisi(String k) {
  switch (k) {
    case 'Baik':
      return Colors.green;
    case 'Rusak Ringan':
      return Colors.orange;
    case 'Rusak Berat':
      return Colors.red;
    default:
      return Colors.blueGrey;
  }
}
