import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

ThemeData buildAppTheme(bool isDark) {
  final scheme = isDark
      ? ColorScheme.dark(
          surface: AppColors.surface,
          primary: AppColors.primary,
          secondary: AppColors.accent,
          onSurface: AppColors.textPrimary,
        )
      : ColorScheme.light(
          surface: LightColors.surface,
          primary: LightColors.primary,
          secondary: LightColors.accent,
          onSurface: LightColors.textPrimary,
        );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: isDark ? AppColors.background : LightColors.background,
    textTheme: GoogleFonts.interTextTheme(
      isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
    ),
    dividerColor: isDark ? AppColors.border : LightColors.border,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isDark ? AppColors.surface : LightColors.surface,
      indicatorColor: isDark ? AppColors.primary.withValues(alpha: 0.15) : LightColors.primary.withValues(alpha: 0.12),
    ),
  );
}
