import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Colors.blue; // 🔹 Main theme color (blue)
  static const Color background = Color(0xFFF5F6FA);
  static const Color card = Colors.white;
  static const Color textPrimary = Colors.black87;
  static const Color textSecondary = Colors.black54;
  static const Color accent = Colors.blueAccent; // 🔹 Accent also blue
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );
}

class AppPadding {
  static const double screen = 16.0;
  static const double card = 12.0;
}
