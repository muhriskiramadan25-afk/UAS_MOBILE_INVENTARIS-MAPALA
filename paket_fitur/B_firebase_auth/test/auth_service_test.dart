import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventaris_mapala/services/auth_service.dart';

void main() {
  test('pesanError menerjemahkan kode Firebase ke bahasa Indonesia', () {
    expect(
      AuthService.pesanError(FirebaseAuthException(code: 'email-already-in-use')),
      'Email sudah terdaftar',
    );
    expect(
      AuthService.pesanError(FirebaseAuthException(code: 'invalid-credential')),
      'Email atau kata sandi salah',
    );
    expect(
      AuthService.pesanError(FirebaseAuthException(code: 'weak-password')),
      'Kata sandi minimal 6 karakter',
    );
  });
}
