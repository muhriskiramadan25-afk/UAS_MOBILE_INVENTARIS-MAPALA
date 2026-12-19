import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

/// Pembungkus Firebase Authentication.
/// Kalau Firebase belum dikonfigurasi (tidak ada google-services.json),
/// [siap] bernilai false dan aplikasi tetap bisa dipakai tanpa login.
class AuthService {
  AuthService._();
  static bool siap = false;

  static Future<void> init() async {
    try {
      await Firebase.initializeApp();
      siap = true;
    } catch (_) {
      siap = false;
    }
  }

  static FirebaseAuth get _auth => FirebaseAuth.instance;
  static Stream<User?> get perubahan => _auth.authStateChanges();
  static User? get user => siap ? _auth.currentUser : null;

  static Future<void> login(String email, String sandi) async {
    await _auth.signInWithEmailAndPassword(email: email, password: sandi);
  }

  static Future<void> daftar(String email, String sandi) async {
    await _auth.createUserWithEmailAndPassword(email: email, password: sandi);
  }

  static Future<void> keluar() => _auth.signOut();

  static String pesanError(Object e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'invalid-email':
          return 'Format email tidak valid';
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          return 'Email atau kata sandi salah';
        case 'email-already-in-use':
          return 'Email sudah terdaftar';
        case 'weak-password':
          return 'Kata sandi minimal 6 karakter';
        case 'network-request-failed':
          return 'Tidak ada koneksi internet';
        case 'too-many-requests':
          return 'Terlalu banyak percobaan, coba lagi nanti';
      }
      return e.message ?? 'Terjadi kesalahan';
    }
    return 'Terjadi kesalahan: $e';
  }
}
