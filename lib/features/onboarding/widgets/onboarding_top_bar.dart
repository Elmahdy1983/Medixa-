import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/validators.dart';

/// الشريط اللي فوق: عداد الصفحات (يمين) وزرار تخطي (شمال)
class OnboardingTopBar extends StatelessWidget {
  final int current;
  final int total;
  final VoidCallback onSkip;

  const OnboardingTopBar({
    super.key,
    required this.current,
    required this.total,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final counter =
        '${Validators.toArabicDigits(current + 1)} من ${Validators.toArabicDigits(total)}';

    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 20, 30, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CounterChip(text: counter),
          _SkipChip(onTap: onSkip),
        ],
      ),
    );
  }
}

class _CounterChip extends StatelessWidget {
  final String text;
  const _CounterChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFD4E4FF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary, width: 1.2),
      ),
      child: Text(text,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primary)),
    );
  }
}

class _SkipChip extends StatelessWidget {
  final VoidCallback onTap;
  const _SkipChip({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.accent.withOpacity(.6)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('تخطي',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            SizedBox(width: 4),
            Icon(Icons.keyboard_double_arrow_left,
                size: 16, color: Colors.white),
          ],
        ),
      ),
    );
  }
}