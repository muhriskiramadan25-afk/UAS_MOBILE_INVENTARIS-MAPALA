import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light {
    final cs = ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32));
    return ThemeData(
      useMaterial3: true,
      colorScheme: cs,
      scaffoldBackgroundColor: const Color(0xFFF3F6F3),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
      ),
    );
  }
}
