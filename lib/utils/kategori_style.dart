import 'package:flutter/material.dart';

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

MaterialColor warnaKondisi(String k) {
  switch (k) {
    case 'Baik':
      return Colors.green;
    case 'Rusak Ringan':
      return Colors.orange;
    default:
      return Colors.red;
  }
}
