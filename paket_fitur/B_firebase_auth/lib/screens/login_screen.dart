import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/form_style.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _sandi = TextEditingController();
  bool _loading = false;
  bool _lihat = false;

  @override
  void dispose() {
    _email.dispose();
    _sandi.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await AuthService.login(_email.text.trim(), _sandi.text);
      // Berhasil: AuthGate otomatis berpindah ke Beranda.
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      messenger
          .showSnackBar(SnackBar(content: Text(AuthService.pesanError(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF2E7D32),
                    child: Icon(Icons.terrain, color: Colors.white, size: 44),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'INVENTARIS MAPALA',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text('Masuk untuk melanjutkan',
                      style: TextStyle(color: Colors.black54)),
                  const SizedBox(height: 28),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: inputDeco('Email', Icons.email),
                    validator: (v) {
                      final s = v?.trim() ?? '';
                      if (s.isEmpty) return 'Email wajib diisi';
                      if (!s.contains('@') || !s.contains('.')) {
                        return 'Format email tidak valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _sandi,
                    obscureText: !_lihat,
                    decoration: inputDeco('Kata sandi', Icons.lock).copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                            _lihat ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _lihat = !_lihat),
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Kata sandi wajib diisi';
                      if (v.length < 6) return 'Minimal 6 karakter';
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    style: tombolUtama,
                    icon: const Icon(Icons.login),
                    onPressed: _loading ? null : _masuk,
                    label: Text(_loading ? 'Memproses...' : 'Masuk'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: _loading
                        ? null
                        : () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const RegisterScreen()),
                            ),
                    child: const Text('Belum punya akun? Daftar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
