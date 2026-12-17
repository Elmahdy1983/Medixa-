import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// عنوان قسم: أيقونة على اليمين، والعنصر الإضافي على الشمال
class IconTitleRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? hint;
  final Widget? trailing;
  final Color iconColor;

  const IconTitleRow({
    super.key,
    required this.icon,
    required this.title,
    this.hint,
    this.trailing,
    this.iconColor = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 19, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark),
              children: [
                TextSpan(text: title),
                if (hint != null)
                  TextSpan(
                    text: ' $hint',
                    style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        color: AppColors.textGrey),
                  ),
              ],
            ),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          trailing!,
        ],
      ],
    );
  }
}