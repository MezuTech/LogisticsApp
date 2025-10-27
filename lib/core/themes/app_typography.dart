import 'package:aaj_express_app/core/themes/app_fonts.dart';
import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:flutter/material.dart';

class AppTypography {
  static TextStyle get headline1 => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppPallete.white,
      );

  static TextStyle get headline2 => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppPallete.white,
      );

  static TextStyle get title => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppPallete.white,
      );

  static TextStyle get subtitle => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppPallete.lightGreyText,
      );

  static TextStyle get body => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppPallete.lightGreyText,
      );

  static TextStyle get label => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppPallete.mutedGrey,
      );

  static TextStyle get button => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppPallete.white,
      );

  static TextStyle get trackingCode => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppPallete.primaryOrangeAccent,
      );

  static TextStyle get status => TextStyle(
        fontFamily: AppFonts.poppins,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppPallete.successGreen,
      );
}
