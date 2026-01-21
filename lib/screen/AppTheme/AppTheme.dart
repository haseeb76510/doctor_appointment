import 'package:flutter/material.dart';

class Apptheme {
  // Blue-Green Mix (Teal/Cyan)
  static const Color primary = Color(0xff00897B); // Teal 600
  static const Color primaryLight = Color(0xff26A69A); // Teal 400
  static const Color primaryDark = Color(0xff004D40); // Teal 900

  static const Color accentBlue = Color(0xff00BCD4); // Cyan
  static const Color accentGreen = Color(0xff4DB6AC); // Teal 300

  // Background Colors
  static const Color bgLight = Color(0xffE0F2F1); // Teal 50
  static const Color bgWhite = Colors.white;

  // Gradient definitions
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentBlue, primary, primaryDark],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.white, bgLight],
  );

  // Custom Gradient for Bottom Nav
  static const LinearGradient bottomNavGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xff00695C), Color(0xff00897B)],
  );

  // Theme Data Builder
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: primary,
      scaffoldBackgroundColor: Colors.white,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: accentBlue,
        surface: Colors.white,
        background: bgLight,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
            color: Colors.white), // White icons for colored headers
        titleTextStyle: TextStyle(
            color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
