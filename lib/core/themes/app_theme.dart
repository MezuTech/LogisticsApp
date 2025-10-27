import 'package:aaj_express_app/core/themes/app_fonts.dart';
import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppPallete.mediumDarkGrey,
      primaryColor: AppPallete.primaryOrangeAccent,
      fontFamily: AppFonts.poppins,
      appBarTheme: AppBarTheme(
        backgroundColor: AppPallete.darkBackground,
        titleTextStyle: AppTypography.headline2,
        iconTheme: const IconThemeData(color: AppPallete.white),
      ),
      colorScheme: ColorScheme.dark(
        primary: AppPallete.primaryOrangeAccent,
        secondary: AppPallete.successGreen,
        surface: AppPallete.darkBackground,
        error: Colors.redAccent,
        onPrimary: AppPallete.white,
        onSecondary: AppPallete.white,
        onSurface: AppPallete.lightGreyText,
        onError: AppPallete.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppPallete.primaryOrangeAccent,
          foregroundColor: AppPallete.white,
          textStyle: AppTypography.button,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppPallete.primaryOrangeAccent,
          textStyle: AppTypography.button,
        ),
      ),
      textTheme: TextTheme(
        headlineLarge: AppTypography.headline1,
        headlineMedium: AppTypography.headline2,
        titleLarge: AppTypography.title,
        titleMedium: AppTypography.subtitle,
        bodyLarge: AppTypography.body,
        bodyMedium: AppTypography.label,
        labelLarge: AppTypography.button,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPallete.darkBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppPallete.mutedGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppPallete.mutedGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppPallete.primaryOrangeAccent),
        ),
        hintStyle: AppTypography.label,
        labelStyle: AppTypography.subtitle,
      ),
    );
  }
}
