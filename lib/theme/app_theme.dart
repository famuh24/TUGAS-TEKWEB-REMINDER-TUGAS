import 'package:flutter/material.dart';

class AppTheme {
  static const Color bg = Color(0xFF0F0F14);
  static const Color surface = Color(0xFF1A1A24);
  static const Color surface2 = Color(0xFF22222F);
  static const Color accent = Color(0xFF7C6FF7);
  static const Color accent2 = Color(0xFFF7A27C);
  static const Color accent3 = Color(0xFF6FEAC6);
  static const Color textPrimary = Color(0xFFF0EEFC);
  static const Color textMuted = Color(0xFF8885A8);
  static const Color danger = Color(0xFFF07C7C);
  static const Color success = Color(0xFF6FEAC6);
  static const Color warning = Color(0xFFF7D07C);
  static const Color border = Color(0x12FFFFFF);

  static ThemeData get theme => ThemeData(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: accent,
          surface: surface,
        ),
        fontFamily: 'SF Pro Display',
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: IconThemeData(color: textPrimary),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surface2,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: border, width: 0.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: border, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
                color: accent.withOpacity(0.5), width: 1),
          ),
          labelStyle: const TextStyle(color: textMuted, fontSize: 13),
          hintStyle: const TextStyle(color: textMuted, fontSize: 14),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: textPrimary, fontSize: 14),
          bodySmall: TextStyle(color: textMuted, fontSize: 12),
        ),
      );

  static Color priorityColor(String p) {
    switch (p) {
      case 'Tinggi':
        return danger;
      case 'Rendah':
        return success;
      default:
        return warning;
    }
  }

  static Color priorityBg(String p) {
    switch (p) {
      case 'Tinggi':
        return danger.withOpacity(0.15);
      case 'Rendah':
        return success.withOpacity(0.15);
      default:
        return warning.withOpacity(0.15);
    }
  }
}
