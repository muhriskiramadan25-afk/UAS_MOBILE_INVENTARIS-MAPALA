import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/form_style.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _sandi = TextEditingController();
  final _ulang = TextEditingController();
  bool _loading = false;
  bool _lihat = false;

  @override
  void dispose() {
    _email.dispose();
    _sandi.dispose();
    _ulang.dispose();
    super.dispose();
  }

  Future<void> _daftar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await AuthService.daftar(_email.text.trim(), _sandi.text);
      messenger.showSnackBar(
        const SnackBar(content: Text('Akun berhasil dibuat')),
      );
      // Firebase otomatis masuk setelah daftar; tutup layar daftar.
      navigator.popUntil((r) => r.isFirst);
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
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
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
                  icon: Icon(_lihat ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => _lihat = !_lihat),
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Kata sandi wajib diisi';
                if (v.length < 6) return 'Minimal 6 karakter';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ulang,
              obscureText: !_lihat,
              decoration: inputDeco('Ulangi kata sandi', Icons.lock_outline),
              validator: (v) =>
                  v != _sandi.text ? 'Kata sandi tidak sama' : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: tombolUtama,
              icon: const Icon(Icons.person_add),
              onPressed: _loading ? null : _daftar,
              label: Text(_loading ? 'Memproses...' : 'Daftar'),
            ),
          ],
        ),
      ),
    );
  }
}
