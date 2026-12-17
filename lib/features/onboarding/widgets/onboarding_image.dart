import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// صورة صفحة الـ Onboarding جوه إطار مربع أزرق بتوهج (زي التصميم)
class OnboardingImage extends StatelessWidget {
  final String asset;

  /// ضلع الإطار المربع
  final double side;

  /// تكبير الصورة جوه الإطار. 1.0 = زي ما هي.
  /// لو ملف الصورة فيه إطار وهامش أبيض جاهزين، زوّده (مثلاً 1.12) عشان يتقص.
  final double zoom;

  const OnboardingImage({
    super.key,
    required this.asset,
    required this.side,
    this.zoom = 1.0,
  });

  static const _borderWidth = 1.6;

  @override
  Widget build(BuildContext context) {
    final radius = side * .15;

    return Container(
      width: side,
      height: side,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.accent, width: _borderWidth),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withOpacity(.30),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - _borderWidth),
        child: Transform.scale(
          scale: zoom,
          child: Image.asset(
            asset,
            width: side,
            height: side,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const _Fallback(),
          ),
        ),
      ),
    );
  }
}

/// بتظهر لو ملف الصورة مش موجود أو المسار غلط
class _Fallback extends StatelessWidget {
  const _Fallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryLight,
      alignment: Alignment.center,
      child: const Icon(Icons.image, size: 60, color: AppColors.accent),
    );
  }
}