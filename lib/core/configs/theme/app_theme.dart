import 'package:flutter/material.dart';


import 'app_color.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.secondBackground,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
      ),
      colorScheme: ColorScheme.fromSwatch().copyWith(
        secondary: AppColors.primary, // warna aksen
      ),
    );
  }
}
