import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// شيب صغير في هيدر الشاشة (إضافة الكل / المنصورة / 2 فحوصات)
class HeaderChip extends StatelessWidget {
  final String text;
  final IconData? icon;

  /// true = خلفية زرقاء فاتحة، false = خلفية بيضاء
  final bool tinted;
  final VoidCallback? onTap;

  const HeaderChip({
    super.key,
    required this.text,
    this.icon,
    this.tinted = false,
    this.onTap,
  });

  static const _blue = Color(0xFF1D4ED8);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: tinted ? const Color(0xFFE6EFFF) : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: tinted ? const Color(0xFFBCD2F7) : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 15, color: _blue),
              const SizedBox(width: 6),
            ],
            Text(
              text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: tinted ? _blue : AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}