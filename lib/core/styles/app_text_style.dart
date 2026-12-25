import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';

class AppTextStyle {
  // === Kinetic Oasis Core TextStyles ===

  // Plus Jakarta Sans for Headers
  static TextStyle get headline => GoogleFonts.plusJakartaSans(
    color: AppColors.onSurface,
    letterSpacing: -0.02,
  );

  // Manrope for Body & Labels
  static TextStyle get body => GoogleFonts.manrope(color: AppColors.onSurface);

  // Default font factory based on size (Headlines >= 20, Body < 20)
  static TextStyle getStyle(double size, FontWeight weight, Color color) {
    if (size >= 20) {
      return headline.copyWith(
        fontSize: size.sp,
        fontWeight: weight,
        color: color,
      );
    }
    return body.copyWith(fontSize: size.sp, fontWeight: weight, color: color);
  }

  // === Legacy TextStyles Mapping (Retained for compatibility) ===

  // Active (w700)
  static TextStyle get active32w700 =>
      getStyle(32, FontWeight.w700, AppColors.active);
  static TextStyle get active24w700 =>
      getStyle(24, FontWeight.w700, AppColors.active);
  static TextStyle get active20w700 =>
      getStyle(20, FontWeight.w700, AppColors.active);
  static TextStyle get active18w700 =>
      getStyle(18, FontWeight.w700, AppColors.active);
  static TextStyle get active16w700 =>
      getStyle(16, FontWeight.w700, AppColors.active);
  static TextStyle get active14w700 =>
      getStyle(14, FontWeight.w700, AppColors.active);
  static TextStyle get active12w700 =>
      getStyle(12, FontWeight.w700, AppColors.active);
  static TextStyle get active10w700 =>
      getStyle(10, FontWeight.w700, AppColors.active);

  // Active (w600)
  static TextStyle get active32w600 =>
      getStyle(32, FontWeight.w600, AppColors.active);
  static TextStyle get active24w600 =>
      getStyle(24, FontWeight.w600, AppColors.active);
  static TextStyle get active20w600 =>
      getStyle(20, FontWeight.w600, AppColors.active);
  static TextStyle get active18w600 =>
      getStyle(18, FontWeight.w600, AppColors.active);
  static TextStyle get active16w600 =>
      getStyle(16, FontWeight.w600, AppColors.active);
  static TextStyle get active14w600 =>
      getStyle(14, FontWeight.w600, AppColors.active);
  static TextStyle get active12w600 =>
      getStyle(12, FontWeight.w600, AppColors.active);
  static TextStyle get active10w600 =>
      getStyle(10, FontWeight.w600, AppColors.active);

  // Active (w500)
  static TextStyle get active32w500 =>
      getStyle(32, FontWeight.w500, AppColors.active);
  static TextStyle get active24w500 =>
      getStyle(24, FontWeight.w500, AppColors.active);
  static TextStyle get active20w500 =>
      getStyle(20, FontWeight.w500, AppColors.active);
  static TextStyle get active18w500 =>
      getStyle(18, FontWeight.w500, AppColors.active);
  static TextStyle get active16w500 =>
      getStyle(16, FontWeight.w500, AppColors.active);
  static TextStyle get active14w500 =>
      getStyle(14, FontWeight.w500, AppColors.active);
  static TextStyle get active12w500 =>
      getStyle(12, FontWeight.w500, AppColors.active);
  static TextStyle get active10w500 =>
      getStyle(10, FontWeight.w500, AppColors.active);

  // Active (w400)
  static TextStyle get active32w400 =>
      getStyle(32, FontWeight.w400, AppColors.active);
  static TextStyle get active24w400 =>
      getStyle(24, FontWeight.w400, AppColors.active);
  static TextStyle get active20w400 =>
      getStyle(20, FontWeight.w400, AppColors.active);
  static TextStyle get active18w400 =>
      getStyle(18, FontWeight.w400, AppColors.active);
  static TextStyle get active16w400 =>
      getStyle(16, FontWeight.w400, AppColors.active);
  static TextStyle get active14w400 =>
      getStyle(14, FontWeight.w400, AppColors.active);
  static TextStyle get active12w400 =>
      getStyle(12, FontWeight.w400, AppColors.active);
  static TextStyle get active10w400 =>
      getStyle(10, FontWeight.w400, AppColors.active);

  // subActive
  static TextStyle get subActive14w600 =>
      getStyle(14, FontWeight.w600, AppColors.subActive);
  static TextStyle get subActive14w500 =>
      getStyle(14, FontWeight.w500, AppColors.subActive);
  static TextStyle get subActive14w400 =>
      getStyle(14, FontWeight.w400, AppColors.subActive);

  // Warning
  static TextStyle get warning14w600 =>
      getStyle(14, FontWeight.w600, AppColors.warning);
  static TextStyle get warning14w500 =>
      getStyle(14, FontWeight.w500, AppColors.warning);
  static TextStyle get warning14w400 =>
      getStyle(14, FontWeight.w400, AppColors.warning);

  // Nigative
  static TextStyle get nigative14w600 =>
      getStyle(14, FontWeight.w600, AppColors.nigative);
  static TextStyle get nigative14w500 =>
      getStyle(14, FontWeight.w500, AppColors.nigative);
  static TextStyle get nigative14w400 =>
      getStyle(14, FontWeight.w400, AppColors.nigative);
  static TextStyle get nigative32w900 =>
      getStyle(32, FontWeight.w900, AppColors.nigative);
  static TextStyle get nigative24w700 =>
      getStyle(24, FontWeight.w700, AppColors.nigative);
  static TextStyle get nigative20w700 =>
      getStyle(20, FontWeight.w700, AppColors.nigative);
  static TextStyle get nigative18w700 =>
      getStyle(18, FontWeight.w700, AppColors.nigative);
  static TextStyle get nigative16w700 =>
      getStyle(16, FontWeight.w700, AppColors.nigative);
  static TextStyle get nigative14w700 =>
      getStyle(14, FontWeight.w700, AppColors.nigative);
  static TextStyle get nigative12w700 =>
      getStyle(12, FontWeight.w700, AppColors.nigative);
  static TextStyle get nigative10w700 =>
      getStyle(10, FontWeight.w700, AppColors.nigative);
}
