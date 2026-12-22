import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/barang_provider.dart';
import 'providers/peminjaman_provider.dart';
import 'screens/admin_dashboard.dart';
import 'screens/anggota_dashboard.dart';
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const InventarisMapalaApp());
}

class InventarisMapalaApp extends StatelessWidget {
  const InventarisMapalaApp({super.key});

  // IDENTITAS WARNA MAPALA SUTHA
  static const Color biru = Color(0xFF3298D5);
  static const Color kuning = Color(0xFFF5E900);
  static const Color hitam = Color(0xFF171717);
  static const Color putih = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: biru,
      brightness: Brightness.light,
    ).copyWith(
      primary: biru,
      onPrimary: putih,
      secondary: kuning,
      onSecondary: hitam,
      surface: putih,
      onSurface: hitam,
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => BarangProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => PeminjamanProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Inventaris MAPALA SUTHA',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: colorScheme,
          scaffoldBackgroundColor: background,

          // APP BAR
          appBarTheme: const AppBarTheme(
            backgroundColor: biru,
            foregroundColor: putih,
            elevation: 0,
            centerTitle: false,
            titleTextStyle: TextStyle(
              color: putih,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            iconTheme: IconThemeData(
              color: putih,
            ),
          ),

          // CARD
          cardTheme: CardThemeData(
            color: putih,
            elevation: 2,
            shadowColor: Colors.black12,
            margin: const EdgeInsets.symmetric(vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),

          // TOMBOL UTAMA
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: biru,
              foregroundColor: putih,
              minimumSize: const Size(0, 48),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),

          // TOMBOL OUTLINED
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: biru,
              side: const BorderSide(
                color: biru,
                width: 1.3,
              ),
              minimumSize: const Size(0, 46),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          // TOMBOL TEXT
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: biru,
              textStyle: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // FORM INPUT
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: putih,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFDCE3EA),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFDCE3EA),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: biru,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.red,
              ),
            ),
            labelStyle: const TextStyle(
              color: Colors.black54,
            ),
            prefixIconColor: biru,
          ),

          // FLOATING ACTION BUTTON
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: kuning,
            foregroundColor: hitam,
            elevation: 3,
          ),

          // CHECKBOX
          checkboxTheme: CheckboxThemeData(
            fillColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return biru;
              }
              return null;
            }),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          // PROGRESS INDICATOR
          progressIndicatorTheme: const ProgressIndicatorThemeData(
            color: biru,
          ),

          // DIVIDER
          dividerTheme: const DividerThemeData(
            color: Color(0xFFE5E9EF),
            thickness: 1,
          ),

          // ICON
          iconTheme: const IconThemeData(
            color: biru,
          ),

          // DIALOG
          dialogTheme: DialogThemeData(
            backgroundColor: putih,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),

          // SNACKBAR
          snackBarTheme: SnackBarThemeData(
            backgroundColor: hitam,
            contentTextStyle: const TextStyle(
              color: putih,
              fontSize: 13,
            ),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        home: const AuthGate(),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const _LoadingScreen();
        }

        final user = authSnapshot.data;

        if (user == null) {
          return const LoginScreen();
        }

        return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          key: ValueKey(user.uid),
          future: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get(),
          builder: (context, profileSnapshot) {
            if (profileSnapshot.connectionState == ConnectionState.waiting) {
              return const _LoadingScreen();
            }

            if (profileSnapshot.hasError ||
                !profileSnapshot.hasData ||
                !profileSnapshot.data!.exists) {
              return _ProfileProblem(
                message: 'Profil akun tidak ditemukan. Hubungi admin.',
                onSignOut: _signOut,
              );
            }

            final role = profileSnapshot.data!.data()?['role'];

            if (role == 'admin') {
              return const AdminDashboard();
            }

            if (role == 'anggota') {
              return const AnggotaDashboard();
            }

            return _ProfileProblem(
              message: 'Role akun tidak valid. Hubungi admin.',
              onSignOut: _signOut,
            );
          },
        );
      },
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

class _ProfileProblem extends StatelessWidget {
  const _ProfileProblem({
    required this.message,
    required this.onSignOut,
  });

  final String message;
  final Future<void> Function() onSignOut;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                size: 48,
                color: Color(0xFF3298D5),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: onSignOut,
                child: const Text('Kembali ke Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
