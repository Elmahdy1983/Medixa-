import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// رقم الطوارئ بالأحمر العريض (بيتحط جوه أي Text.rich)
const emergencyNumberSpan = TextSpan(
  text: '123',
  style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.danger),
);

/// تذييل: "بياناتك محمية بتشفير AES-256 • لطوارئ اتصل بـ 123"
class EmergencyFooter extends StatelessWidget {
  /// true = بيضيف نقطة في آخر الجملة (زي نافذة تسجيل الخروج)
  final bool trailingDot;
  final IconData icon;
  final Color iconColor;

  const EmergencyFooter({
    super.key,
    this.trailingDot = false,
    this.icon = Icons.lock_outline,
    this.iconColor = AppColors.textGrey,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text.rich(
            TextSpan(
              style: const TextStyle(fontSize: 12, color: AppColors.textGrey),
              children: [
                const TextSpan(
                    text: 'بياناتك محمية بتشفير AES-256 • لطوارئ اتصل بـ '),
                emergencyNumberSpan,
                if (trailingDot) const TextSpan(text: '.'),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(width: 5),
        Icon(icon, size: 14, color: iconColor),
      ],
    );
  }
}