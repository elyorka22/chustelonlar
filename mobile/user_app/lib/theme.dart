import 'package:flutter/material.dart';

const Color primaryBlue = Color(0xFF2563EB);
const Color pageBg = Color(0xFFFFFFFF);
const Color mutedBg = Color(0xFFF4F4F5);
const Color textDark = Color(0xFF111827);
const Color textMuted = Color(0xFF6B7280);

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      primary: primaryBlue,
    ),
    scaffoldBackgroundColor: pageBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: textDark,
      elevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF3F4F6),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
