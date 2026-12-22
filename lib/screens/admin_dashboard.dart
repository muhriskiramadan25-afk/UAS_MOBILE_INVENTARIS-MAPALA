import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'barang_list_screen.dart';
import 'peminjaman_list_screen.dart';
import 'anggota_list_screen.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService().logout();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Admin'),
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
            'Selamat datang, Admin!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Panel pengelolaan Inventaris MAPALA SUTHA',
          ),
          const SizedBox(height: 20),
          _MenuCard(
            icon: Icons.inventory_2_outlined,
            title: 'Kelola Inventaris',
            subtitle: 'Kelola data barang inventaris.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BarangListScreen(),
                ),
              );
            },
          ),
          _MenuCard(
            icon: Icons.assignment_outlined,
            title: 'Data Peminjaman',
            subtitle: 'Lihat dan kelola data peminjaman.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PeminjamanListScreen(),
                ),
              );
            },
          ),
          _MenuCard(
            icon: Icons.people_outline,
            title: 'Data Anggota',
            subtitle: 'Lihat seluruh anggota yang terdaftar.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AnggotaListScreen(),
                ),
              );
            },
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
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }
}
