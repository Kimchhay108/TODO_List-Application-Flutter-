import 'package:flutter/material.dart';

class AppThemes {
  AppThemes._();

  // --- Light Theme Colors ---
  static const Color lightBg = Color(0xFFF8F9FE);
  static const Color lightCard = Colors.white;
  static const Color lightTextPrimary = Color(0xFF24252C);
  static const Color lightTextSecondary = Color(0xFF6E6A7C);
  static const Color lightDivider = Color(0xFFF1F3F9);

  // --- Dark Theme Colors ---
  static const Color darkBg = Color(0xFF13141C);
  static const Color darkCard = Color(0xFF1E202C);
  static const Color darkTextPrimary = Color(0xFFF1F3F9);
  static const Color darkTextSecondary = Color(0xFF9EA3AE);
  static const Color darkDivider = Color(0xFF2D3043);

  // --- Theme Definitions ---
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    scaffoldBackgroundColor: lightBg,
    cardColor: lightCard,
    dividerColor: lightDivider,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: lightTextPrimary, fontFamily: 'Lexend Deca'),
      bodyMedium: TextStyle(color: lightTextPrimary, fontFamily: 'Lexend Deca'),
      titleMedium: TextStyle(color: lightTextPrimary, fontFamily: 'Lexend Deca'),
      titleSmall: TextStyle(color: lightTextSecondary, fontFamily: 'Lexend Deca'),
    ),
  );

  static final ThemeData darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: darkBg,
    cardColor: darkCard,
    dividerColor: darkDivider,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: darkTextPrimary, fontFamily: 'Lexend Deca'),
      bodyMedium: TextStyle(color: darkTextPrimary, fontFamily: 'Lexend Deca'),
      titleMedium: TextStyle(color: darkTextPrimary, fontFamily: 'Lexend Deca'),
      titleSmall: TextStyle(color: darkTextSecondary, fontFamily: 'Lexend Deca'),
    ),
  );
}
