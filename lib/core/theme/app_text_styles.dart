import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// سلم الخطوط (من التصميم). استخدمه كده: Text('..', style: AppText.hero)
class AppText {
  const AppText._();

  static const String _titleFont = 'Cairo';
  static const String _bodyFont = 'Tajawal';

  /// عنوان الشاشة (20–24، Bold 700)
  static const hero = TextStyle(
    fontFamily: _titleFont,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.4,
    color: AppColors.textBlack,
  );

  /// عنوان الكارت / القسم (16–18، Bold 700)
  static const section = TextStyle(
    fontFamily: _titleFont,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 1.4,
    color: AppColors.textBlack,
  );

  /// عنوان الكارت الأخف (16، SemiBold 600)
  static const sectionSemi = TextStyle(
    fontFamily: _titleFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textBlack,
  );

  /// النص الأساسي (13–15، Regular 400)
  static const body = TextStyle(
    fontFamily: _bodyFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.7,
    color: AppColors.textDark,
  );

  /// النص الأساسي بوزن متوسط (13–15، Medium 500)
  static const bodyMedium = TextStyle(
    fontFamily: _bodyFont,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.7,
    color: AppColors.textDark,
  );

  /// Badge / Caption / Helper (11–12، Medium 500)
  static const caption = TextStyle(
    fontFamily: _bodyFont,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.textGrey,
  );

  /// أصغر حجم مسموح (11، Medium 500)
  static const badge = TextStyle(
    fontFamily: _bodyFont,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textGrey,
  );
}