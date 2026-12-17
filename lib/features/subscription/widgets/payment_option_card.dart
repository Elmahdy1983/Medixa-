import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

enum PaymentBadgeStyle { solidBlue, green, grey, red }

class PaymentBadge extends StatelessWidget {
  final String text;
  final PaymentBadgeStyle style;

  const PaymentBadge({super.key, required this.text, required this.style});

  Color get _background {
    switch (style) {
      case PaymentBadgeStyle.solidBlue:
        return AppColors.accent;
      case PaymentBadgeStyle.green:
        return AppColors.success.withOpacity(.1);
      case PaymentBadgeStyle.grey:
        return const Color(0xFFEEF1F6);
      case PaymentBadgeStyle.red:
        return const Color(0xFFFFE9EC);
    }
  }

  Color get _foreground {
    switch (style) {
      case PaymentBadgeStyle.solidBlue:
        return Colors.white;
      case PaymentBadgeStyle.green:
        return const Color(0xFF14804A);
      case PaymentBadgeStyle.grey:
        return const Color(0xFF5A6679);
      case PaymentBadgeStyle.red:
        return AppColors.danger;
    }
  }

  Color get _border {
    switch (style) {
      case PaymentBadgeStyle.solidBlue:
        return AppColors.accent;
      case PaymentBadgeStyle.green:
        return AppColors.success.withOpacity(.35);
      case PaymentBadgeStyle.grey:
        return AppColors.border;
      case PaymentBadgeStyle.red:
        return AppColors.danger.withOpacity(.35);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _border),
      ),
      child: Text(text,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: _foreground)),
    );
  }
}

/// كارت وسيلة دفع: راديو + عنوان + تاجات + تفاصيل
class PaymentOptionCard extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final String title;
  final List<PaymentBadge> badges;
  final Widget details;

  const PaymentOptionCard({
    super.key,
    required this.selected,
    required this.onTap,
    required this.title,
    required this.badges,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.border,
            width: selected ? 2 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(.16),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RadioDot(selected: selected),
                const SizedBox(width: 10),
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      ...badges,
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            details,
          ],
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  final bool selected;
  const _RadioDot({required this.selected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppColors.accent : AppColors.white,
        border: Border.all(
          color: selected ? AppColors.accent : const Color(0xFFCBD5E6),
          width: 1.5,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}