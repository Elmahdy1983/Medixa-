import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class OnboardingBottomBar extends StatelessWidget {
  final int current;
  final int total;
  final VoidCallback onNext;

  const OnboardingBottomBar({
    super.key,
    required this.current,
    required this.total,
    required this.onNext,
  });

  static const _fill = Color(0xFFD4E4FF);

  bool get _isLast => current == total - 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(31, 12, 31, 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _fill,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: AppColors.primary, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withOpacity(.3),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),
      // الزرار على الشمال والنقط على اليمين، زي التصميم
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NextButton(isLast: _isLast, onTap: onNext),
            // RTL: أول نقطة (الصفحة 1) على أقصى اليمين
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  for (var i = 0; i < total; i++) _Dot(active: i == current),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NextButton extends StatelessWidget {
  final bool isLast;
  final VoidCallback onTap;
  const _NextButton({required this.isLast, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 50,
        width: isLast ? 130 : 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withOpacity(.5),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          ],
        ),
        child: isLast
            ? const Text('ابدأ الآن',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14))
            : const Icon(Icons.arrow_back, color: Colors.white, size: 26),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool active;
  const _Dot({required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 26 : 9,
      height: 9,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}