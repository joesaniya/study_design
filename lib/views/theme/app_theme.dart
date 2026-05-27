import 'package:flutter/material.dart';

class AppTheme {
  // Brand color tokens from your mockup design
  static const Color obsidianBackground = Color(0xFF000408); // Deep Void Black
  static const Color sageAccent = Color(0xFFA1AD98);        // Muted Sage Green
  static const Color foregroundWhite = Color(0xFFFAFAFA);    // Premium Snow White
  static const Color obsidianCard = Color(0xFF10141A);       // Dark Obsidian surface
  static const Color transparentCard = Color(0x19A1AD98);    // 10% translucent glassmorphic Sage

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: obsidianBackground,
      colorScheme: const ColorScheme.dark(
        background: obsidianBackground,
        surface: obsidianCard,
        primary: sageAccent,
        secondary: sageAccent,
        onBackground: foregroundWhite,
        onSurface: foregroundWhite,
      ),
      cardColor: obsidianCard,
      dividerColor: const Color(0x1AFAFAFA),
      fontFamily: 'Urbanist',
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: foregroundWhite,
          fontSize: 22,
          fontFamily: 'Urbanist',
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: foregroundWhite, letterSpacing: -1.0, fontFamily: 'Urbanist'),
        headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: foregroundWhite, fontFamily: 'Urbanist'),
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: foregroundWhite, fontFamily: 'Urbanist'),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: foregroundWhite, fontFamily: 'Urbanist'),
        bodyLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.normal, color: foregroundWhite, fontFamily: 'Urbanist'),
        bodyMedium: TextStyle(fontSize: 13, fontWeight: FontWeight.normal, color: Color(0xFF94A3B8), fontFamily: 'Urbanist'),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: sageAccent,
        foregroundColor: obsidianBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }

  // Light theme matching your structural requirements
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF3F5F2), // Very soft warm white
      colorScheme: const ColorScheme.light(
        background: Color(0xFFF3F5F2),
        surface: Colors.white,
        primary: Color(0xFF6F7C67), // Darker Sage for readability
        secondary: Color(0xFF6F7C67),
        onBackground: Color(0xFF1C2219),
        onSurface: Color(0xFF1C2219),
      ),
      cardColor: Colors.white,
      dividerColor: const Color(0x1A000000),
      fontFamily: 'Urbanist',
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Color(0xFF1C2219),
          fontSize: 22,
          fontFamily: 'Urbanist',
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1C2219), letterSpacing: -1.0, fontFamily: 'Urbanist'),
        headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1C2219), fontFamily: 'Urbanist'),
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1C2219), fontFamily: 'Urbanist'),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1C2219), fontFamily: 'Urbanist'),
        bodyLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.normal, color: Color(0xFF1C2219), fontFamily: 'Urbanist'),
        bodyMedium: TextStyle(fontSize: 13, fontWeight: FontWeight.normal, color: Color(0xFF5A6652), fontFamily: 'Urbanist'),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF6F7C67),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}
