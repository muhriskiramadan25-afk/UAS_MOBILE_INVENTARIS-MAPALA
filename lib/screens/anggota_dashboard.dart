import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'barang_list_screen.dart';
import 'peminjaman_list_screen.dart';

class AnggotaDashboard extends StatelessWidget {
  const AnggotaDashboard({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService().logout();
  }

  void _buka(BuildContext context, Widget halaman) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => halaman),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Anggota'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Selamat datang, Anggota MAPALA!',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Temukan alat dan pantau peminjaman Anda.'),
          const SizedBox(height: 20),
          _MenuCard(
            icon: Icons.inventory_2_outlined,
            title: 'Daftar Inventaris',
            subtitle: 'Lihat seluruh barang inventaris Mapala.',
            onTap: () => _buka(
              context,
              const BarangListScreen(anggota: true),
            ),
          ),
          _MenuCard(
            icon: Icons.add_shopping_cart_outlined,
            title: 'Ajukan Peminjaman',
            subtitle: 'Pilih barang yang ingin dipinjam.',
            onTap: () => _buka(
              context,
              const BarangListScreen(anggota: true),
            ),
          ),
          _MenuCard(
            icon: Icons.history,
            title: 'Riwayat Peminjaman',
            subtitle: 'Lihat status peminjaman Anda.',
            onTap: () => _buka(
              context,
              const PeminjamanListScreen(anggota: true),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, size: 28),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
