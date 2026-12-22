import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  static const Color biru = Color(0xFF3298D5);
  static const Color biruGelap = Color(0xFF176AAB);
  static const Color kuning = Color(0xFFF5E900);
  static const Color hitam = Color(0xFF171717);

  final _formKey = GlobalKey<FormState>();

  final _nama = TextEditingController();
  final _nim = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _konfirmasiPassword = TextEditingController();

  final AuthService _auth = AuthService();

  bool _loading = false;
  bool _hidePassword = true;
  bool _hideKonfirmasi = true;

  @override
  void dispose() {
    _nama.dispose();
    _nim.dispose();
    _email.dispose();
    _password.dispose();
    _konfirmasiPassword.dispose();
    super.dispose();
  }

  Future<void> _daftar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
    });

    try {
      await _auth.registerAnggota(
        nama: _nama.text.trim(),
        nim: _nim.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
      );

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            icon: const Icon(
              Icons.check_circle_outline,
              color: biru,
              size: 48,
            ),
            title: const Text('Pendaftaran Berhasil'),
            content: const Text(
              'Akun anggota berhasil dibuat. Silakan login '
              'menggunakan email dan password Anda.',
              textAlign: TextAlign.center,
            ),
            actions: [
              FilledButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        _pesan(_authError(e.code));
      }
    } catch (e) {
      if (mounted) {
        _pesan('Pendaftaran gagal: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  String _authError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'Email sudah terdaftar.';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'weak-password':
        return 'Password minimal 6 karakter.';
      case 'operation-not-allowed':
        return 'Aktifkan Email/Password di Firebase.';
      case 'network-request-failed':
        return 'Periksa koneksi internet Anda.';
      default:
        return 'Pendaftaran gagal. Silakan coba kembali.';
    }
  }

  void _pesan(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _judulBagian(String judul) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        judul,
        style: const TextStyle(
          color: hitam,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      appBar: AppBar(
        backgroundColor: biru,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Pendaftaran Anggota',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                children: [
                  // HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [biru, biruGelap],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: kuning,
                              width: 3,
                            ),
                          ),
                          child: const Icon(
                            Icons.person_add_alt_1,
                            size: 35,
                            color: biru,
                          ),
                        ),
                        const SizedBox(height: 13),
                        const Text(
                          'GABUNG MAPALA SUTHA',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Lengkapi data diri untuk membuat akun anggota.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: 45,
                          height: 4,
                          decoration: BoxDecoration(
                            color: kuning,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // FORM PENDAFTARAN
                  Card(
                    color: Colors.white,
                    elevation: 2,
                    shadowColor: Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(21),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Data Anggota',
                              style: TextStyle(
                                color: hitam,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Pastikan data yang dimasukkan sudah benar.',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 22),
                            _judulBagian('Nama Lengkap'),
                            TextFormField(
                              controller: _nama,
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                hintText: 'Masukkan nama lengkap',
                                prefixIcon: Icon(Icons.person_outline),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Nama wajib diisi.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 17),
                            _judulBagian('Nomor Induk Mahasiswa'),
                            TextFormField(
                              controller: _nim,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                hintText: 'Masukkan NIM',
                                prefixIcon: Icon(Icons.badge_outlined),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'NIM wajib diisi.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 17),
                            _judulBagian('Email'),
                            TextFormField(
                              controller: _email,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                hintText: 'contoh@email.com',
                                prefixIcon: Icon(Icons.email_outlined),
                              ),
                              validator: (value) {
                                final email = value?.trim() ?? '';

                                if (email.isEmpty) {
                                  return 'Email wajib diisi.';
                                }
                                if (!email.contains('@')) {
                                  return 'Format email tidak valid.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 17),
                            _judulBagian('Password'),
                            TextFormField(
                              controller: _password,
                              obscureText: _hidePassword,
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                hintText: 'Minimal 6 karakter',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _hidePassword = !_hidePassword;
                                    });
                                  },
                                  icon: Icon(
                                    _hidePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Password wajib diisi.';
                                }
                                if (value.length < 6) {
                                  return 'Password minimal 6 karakter.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 17),
                            _judulBagian('Konfirmasi Password'),
                            TextFormField(
                              controller: _konfirmasiPassword,
                              obscureText: _hideKonfirmasi,
                              textInputAction: TextInputAction.done,
                              decoration: InputDecoration(
                                hintText: 'Ulangi password',
                                prefixIcon: const Icon(Icons.lock_reset),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _hideKonfirmasi = !_hideKonfirmasi;
                                    });
                                  },
                                  icon: Icon(
                                    _hideKonfirmasi
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Konfirmasi password wajib diisi.';
                                }
                                if (value != _password.text) {
                                  return 'Password tidak sama.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 25),
                            SizedBox(
                              height: 51,
                              child: FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: biru,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                ),
                                onPressed: _loading ? null : _daftar,
                                icon: _loading
                                    ? const SizedBox(
                                        width: 19,
                                        height: 19,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.person_add_alt_1,
                                        size: 19,
                                      ),
                                label: Text(
                                  _loading ? 'MEMPROSES...' : 'DAFTAR SEKARANG',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextButton(
                              onPressed: _loading
                                  ? null
                                  : () => Navigator.pop(context),
                              child: const Text(
                                'Kembali ke Login',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'INVENTARIS MAPALA SUTHA',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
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
