import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<String> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = credential.user!.uid;
    final profile = await _db.collection('users').doc(uid).get();
    final role = profile.data()?['role'];

    if (!profile.exists || (role != 'admin' && role != 'anggota')) {
      await _auth.signOut();
      throw Exception('Profil atau hak akses akun tidak valid.');
    }

    return role as String;
  }

  Future<void> registerAnggota({
    required String nama,
    required String nim,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    try {
      await _db.collection('users').doc(credential.user!.uid).set({
        'nama': nama.trim(),
        'nim': nim.trim(),
        'email': email.trim(),
        'role': 'anggota',
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (_) {
      await _auth.signOut();
      rethrow;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
