import 'package:flutter/material.dart';

class AppColors {
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF2575FC), // blue
      Color(0xFF6A11CB), // purple
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color primary = Color(0xffffffff);
  static const Color textPrimary = Color(0xff000000);
  static const Color textSecondary = Color(0xff666666);
  static const Color textHint = Color(0xff999999);


  static const Color buttonBackground = Color(0xFF2575FC);
}
