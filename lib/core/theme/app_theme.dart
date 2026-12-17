import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get dark => _build(Brightness.dark);
  static ThemeData get light => _build(Brightness.light);

  static ThemeData _build(Brightness b) {
    final isDark = b == Brightness.dark;
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.arctic, brightness: b).copyWith(
      primary: isDark ? AppColors.cerulean : AppColors.arctic,
      onPrimary: isDark ? AppColors.darkBg : Colors.white,
      secondary: AppColors.icy,
      onSecondary: AppColors.deepTeal,
      surface: isDark ? AppColors.darkBg : AppColors.frost,
      onSurface: isDark ? AppColors.frost : AppColors.deepTeal,
      onSurfaceVariant: isDark ? AppColors.icy : AppColors.arctic,
      surfaceContainer: isDark ? AppColors.darkSurface : Colors.white,
      outlineVariant: isDark ? const Color(0xFF1C5263) : AppColors.icy,
    );
    final base = ThemeData(colorScheme: scheme, fontFamily: 'Inter', useMaterial3: true);
    TextStyle? serif(TextStyle? s) => s?.copyWith(fontFamily: 'Cormorant', fontWeight: FontWeight.w700);
    final t = base.textTheme;
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
    OutlineInputBorder border(Color c) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: c),
    );
    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: t.copyWith(
        displaySmall: serif(t.displaySmall),
        headlineLarge: serif(t.headlineLarge),
        headlineMedium: serif(t.headlineMedium),
        headlineSmall: serif(t.headlineSmall),
        titleLarge: serif(t.titleLarge?.copyWith(fontSize: 24)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Cormorant',
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .6)),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surfaceContainer,
        border: border(scheme.outlineVariant),
        enabledBorder: border(scheme.outlineVariant),
        focusedBorder: border(scheme.primary),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size(64, 50), shape: shape),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(minimumSize: const Size(64, 50), shape: shape),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
