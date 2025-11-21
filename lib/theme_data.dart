import 'package:flutter/material.dart';

class AppTheme {
  // Ganti seedColor sesuai kebutuhan (mis. hijau untuk desa, blue untuk app umum)
  static const Color _seedColor = Color(0xFF2E7D32);

  static Theme() {
    return (
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: _seedColor, brightness: Brightness.light),

      // Optional: tweak beberapa component defaults
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 2,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),

      cardTheme: CardTheme(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static Themedark() {
    return (
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: _seedColor, brightness: Brightness.dark),
    );
  }
}
