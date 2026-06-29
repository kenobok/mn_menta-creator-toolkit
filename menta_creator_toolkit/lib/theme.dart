import 'package:flutter/material.dart';

class AppTheme {
  // Brand Colors
  static const Color bg = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFF111111);
  static const Color surface2 = Color(0xFF1A1A1A);
  static const Color gold = Color(0xFFC9A84C);
  static const Color goldLight = Color(0xFFE8C96E);
  static const Color goldDim = Color(0x26C9A84C);
  static const Color white = Color(0xFFF5F0E8);
  static const Color muted = Color(0xFF888888);
  static const Color accent = Color(0xFFE05C2A);
  static const Color border = Color(0x33C9A84C);
  static const Color green = Color(0xFF4CAF7D);

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          secondary: accent,
          surface: surface,
          onPrimary: bg,
          onSecondary: white,
          onSurface: white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: surface,
          foregroundColor: white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          iconTheme: IconThemeData(color: gold),
        ),
        cardTheme: CardThemeData(
          color: surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: const BorderSide(color: border, width: 1),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surface2,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: gold, width: 1.5),
          ),
          hintStyle: const TextStyle(color: muted, fontSize: 14),
          labelStyle: const TextStyle(color: muted),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: gold,
            foregroundColor: bg,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
              fontSize: 12,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: gold),
        ),
        dividerTheme: const DividerThemeData(color: border, thickness: 1),
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: white, fontWeight: FontWeight.w300, letterSpacing: -1),
          displayMedium: TextStyle(color: white, fontWeight: FontWeight.w300),
          headlineLarge: TextStyle(color: white, fontWeight: FontWeight.w600, fontSize: 28),
          headlineMedium: TextStyle(color: white, fontWeight: FontWeight.w500, fontSize: 22),
          headlineSmall: TextStyle(color: white, fontWeight: FontWeight.w500, fontSize: 18),
          titleLarge: TextStyle(color: white, fontWeight: FontWeight.w500, fontSize: 16),
          titleMedium: TextStyle(color: white, fontWeight: FontWeight.w400, fontSize: 14),
          bodyLarge: TextStyle(color: white, fontSize: 15, height: 1.7),
          bodyMedium: TextStyle(color: muted, fontSize: 13, height: 1.7),
          labelLarge: TextStyle(color: gold, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.w500),
          labelSmall: TextStyle(color: muted, fontSize: 10, letterSpacing: 1.5),
        ),
      );
}
