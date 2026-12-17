import 'package:flutter/material.dart';

abstract final class AppColors {
  static const deepTeal = Color(0xFF0C3846);
  static const arctic = Color(0xFF2A7387);
  static const cerulean = Color(0xFF5EB0C8);
  static const icy = Color(0xFF9FD3E3);
  static const frost = Color(0xFFE4F4F8);

  static const darkBg = Color(0xFF06222B);
  static const darkSurface = Color(0xFF0C3846);
  static const success = Color(0xFF4CC38A);
  static const warning = Color(0xFFE9B44C);
  static const danger = Color(0xFFE5706B);

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [arctic, deepTeal],
  );
}
