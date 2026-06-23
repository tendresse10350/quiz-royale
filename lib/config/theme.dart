import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizRoyaleTheme {
  // Couleurs principales
  static const Color royalGold = Color(0xFFFFD700);
  static const Color royalPurple = Color(0xFF6A0DAD);
  static const Color teamRed = Color(0xFFE53935);
  static const Color teamBlue = Color(0xFF1E88E5);
  static const Color darkBackground = Color(0xFF0D0221);
  static const Color darkSurface = Color(0xFF1A0A3E);

  // Couleurs supplémentaires
  static const Color correctGreen = Color(0xFF4CAF50);
  static const Color wrongRed = Color(0xFFE53935);
  static const Color white = Color(0xFFFFFFFF);
  static const Color surfaceCard = Color(0xFF1E1050);
  static const Color softYellow = Color(0xFFFFF176);
  static const Color mediumPurple = Color(0xFF9C27B0);
  static const Color startGradient = Color(0xFF0D0221);
  static const Color endGradient = Color(0xFF2D0A5E);

  static BoxDecoration get cardDecoration {
    return BoxDecoration(
      color: surfaceCard,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: royalGold),
    );
  }

  static BoxDecoration get gradientBackground {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [startGradient, endGradient],
      ),
    );
  }

  static TextStyle get royalTitleStyle {
    return const TextStyle(
      fontSize: 48,
      fontWeight: FontWeight.bold,
      color: royalGold,
      letterSpacing: 2,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: royalGold,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: royalGold,
        secondary: royalPurple,
        surface: darkSurface,
        error: teamRed,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: royalGold,
          ),
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(fontSize: 18, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.white70),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: royalGold,
          foregroundColor: darkBackground,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: royalPurple,
      scaffoldBackgroundColor: const Color(0xFFF5F0FF),
      colorScheme: const ColorScheme.light(
        primary: royalPurple,
        secondary: Colors.amber,
        surface: Colors.white,
        error: teamRed,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: royalPurple,
          ),
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A0A3E),
          ),
          bodyLarge: TextStyle(fontSize: 18, color: Color(0xFF333333)),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFF666666)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: royalPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
