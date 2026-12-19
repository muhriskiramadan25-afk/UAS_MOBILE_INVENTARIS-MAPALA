import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/state_views.dart';
import 'home_screen.dart';
import 'login_screen.dart';

/// Menentukan layar awal: Login (belum masuk) atau Beranda (sudah masuk).
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    if (!AuthService.siap) return const HomeScreen();
    return StreamBuilder<User?>(
      stream: AuthService.perubahan,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: LoadingView());
        }
        if (snap.hasData) return const HomeScreen();
        return const LoginScreen();
      },
    );
  }
}
