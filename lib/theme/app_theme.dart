import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF1B140F);
  static const Color card = Color(0xFF2A2019);
  static const Color cardLight = Color(0xFF352922);
  static const Color orange = Color(0xFFE8823C);
  static const Color orangeDark = Color(0xFFD9722C);
  static const Color textWhite = Color(0xFFF5EFEA);
  static const Color textGrey = Color(0xFFB6A99C);
  static const Color chipUnselected = Color(0xFF2E241C);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.orange,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.dark(
        primary: AppColors.orange,
        secondary: AppColors.orange,
        surface: AppColors.card,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textWhite),
        titleTextStyle: TextStyle(
          color: AppColors.textWhite,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textWhite),
        bodyMedium: TextStyle(color: AppColors.textGrey),
      ),
      useMaterial3: true,
    );
  }
}
