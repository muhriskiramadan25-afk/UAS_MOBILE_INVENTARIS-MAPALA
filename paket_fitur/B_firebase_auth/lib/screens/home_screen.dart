import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/barang_provider.dart';
import '../providers/peminjaman_provider.dart';
import '../services/auth_service.dart';
import '../widgets/ringkasan_chart.dart';
import 'barang_list_screen.dart';
import 'peminjaman_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _keluar(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Anda perlu masuk lagi untuk memakai aplikasi.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
    if (ok == true) await AuthService.keluar();
  }

  @override
  Widget build(BuildContext context) {
    final barang = context.watch<BarangProvider>();
    final pinjam = context.watch<PeminjamanProvider>();
    final totalUnit = barang.items.fold<int>(0, (s, e) => s + e.jumlah);
    final tersedia = barang.items.fold<int>(0, (s, e) => s + e.tersedia);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(
                  20, MediaQuery.of(context).padding.top + 24, 20, 28),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white24,
                      child:
                          Icon(Icons.terrain, color: Colors.white, size: 32),
                    ),
                    const Spacer(),
                    if (AuthService.siap)
                      IconButton(
                        icon: const Icon(Icons.logout, color: Colors.white),
                        tooltip: 'Keluar',
                        onPressed: () => _keluar(context),
                      ),
                  ]),
                  const SizedBox(height: 16),
                  const Text(
                    'INVENTARIS MAPALA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AuthService.user?.email ??
                        'UKM Mapala Sutha • Pencatatan barang dan peminjaman',
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.8,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      _Stat('Jenis barang', '${barang.items.length}',
                          Icons.inventory_2, Colors.green),
                      _Stat('Total unit', '$totalUnit', Icons.layers,
                          Colors.blue),
                      _Stat('Stok tersedia', '$tersedia', Icons.check_circle,
                          Colors.teal),
                      _Stat('Sedang dipinjam', '${pinjam.jumlahAktif}',
                          Icons.outbox, Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 16),
                  RingkasanKategori(items: barang.items),
                  const SizedBox(height: 20),
                  const Text(
                    'Menu',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const _Menu(
                    icon: Icons.inventory_2,
                    judul: 'Data Barang',
                    sub: 'Kelola inventaris perlengkapan',
                    warna: Colors.green,
                    tujuan: BarangListScreen(),
                  ),
                  const _Menu(
                    icon: Icons.swap_horiz,
                    judul: 'Peminjaman',
                    sub: 'Riwayat dan pengembalian barang',
                    warna: Colors.orange,
                    tujuan: PeminjamanListScreen(),
                  ),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      'v1.0.0',
                      style: TextStyle(color: Colors.black38, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label, nilai;
  final IconData icon;
  final MaterialColor warna;
  const _Stat(this.label, this.nilai, this.icon, this.warna);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(children: [
          CircleAvatar(
            backgroundColor: warna.shade100,
            child: Icon(icon, color: warna.shade800),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nilai,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ]),
      );
}

class _Menu extends StatelessWidget {
  final IconData icon;
  final String judul, sub;
  final MaterialColor warna;
  final Widget tujuan;
  const _Menu({
    required this.icon,
    required this.judul,
    required this.sub,
    required this.warna,
    required this.tujuan,
  });

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: warna.shade100,
            child: Icon(icon, color: warna.shade800),
          ),
          title:
              Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(sub),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => tujuan),
          ),
        ),
      );
}
