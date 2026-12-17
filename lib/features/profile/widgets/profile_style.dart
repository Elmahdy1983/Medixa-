import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// ألوان وأشكال حقول شاشة بيانات الصحة
class ProfileStyle {
  const ProfileStyle._();

  static const fill = Color(0xFFDCE8FF);
  static const hint = Color(0xFF8196BD);
  static const border = AppColors.primary;
  static const radius = 12.0;

  static BoxDecoration box({double radius = ProfileStyle.radius}) =>
      BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: border),
      );
}

class ProfileLabel extends StatelessWidget {
  final String text;
  const ProfileLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark));
  }
}