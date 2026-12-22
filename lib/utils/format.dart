String formatTanggal(String tanggal) {
  final dateTime = DateTime.parse(tanggal);

  final hari = dateTime.day.toString().padLeft(2, '0');
  final bulan = dateTime.month.toString().padLeft(2, '0');
  final tahun = dateTime.year.toString();

  final jam = dateTime.hour.toString().padLeft(2, '0');
  final menit = dateTime.minute.toString().padLeft(2, '0');

  return '$hari/$bulan/$tahun $jam:$menit';
}
