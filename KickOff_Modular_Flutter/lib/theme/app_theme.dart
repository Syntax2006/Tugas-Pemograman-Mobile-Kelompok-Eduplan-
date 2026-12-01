import 'package:flutter/material.dart';

class AppColors {
  static const orange = Color(0xFFFF7626);
  static const navy = Color(0xFF172333);
  static const background = Color(0xFFF4F6F8);
  static const muted = Color(0xFF7B8490);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.orange),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.navy,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
