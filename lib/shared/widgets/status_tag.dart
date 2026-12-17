import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum TagTone { neutral, info, success, warning, danger }

extension TagToneColors on TagTone {
  Color get foreground {
    switch (this) {
      case TagTone.neutral:
        return AppColors.textGrey;
      case TagTone.info:
        return AppColors.primary;
      case TagTone.success:
        return AppColors.success;
      case TagTone.warning:
        return AppColors.warning;
      case TagTone.danger:
        return AppColors.danger;
    }
  }

  Color get background {
    switch (this) {
      case TagTone.neutral:
        return AppColors.white;
      case TagTone.info:
        return AppColors.primaryLight;
      case TagTone.success:
        return AppColors.success.withOpacity(.1);
      case TagTone.warning:
        return AppColors.warningLight;
      case TagTone.danger:
        return const Color(0xFFFFE6E9);
    }
  }
}

/// تاج صغير ملون (مقترح / معتمد / يتطلب صيام ...)
class StatusTag extends StatelessWidget {
  final String text;
  final IconData? icon;
  final TagTone tone;

  /// true = شكل دايري كامل (للشيبس اللي في الهيدر)
  final bool pill;

  /// true = الأيقونة بعد النص (على الشمال في الـ RTL)
  final bool iconAtEnd;

  const StatusTag({
    super.key,
    required this.text,
    this.icon,
    this.tone = TagTone.neutral,
    this.pill = false,
    this.iconAtEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = tone.foreground;
    final iconWidget = icon == null ? null : Icon(icon, size: 13, color: color);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: pill ? 12 : 8,
        vertical: pill ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(pill ? 20 : 8),
        border: Border.all(color: color.withOpacity(.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconWidget != null && !iconAtEnd) ...[
            iconWidget,
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: pill ? 13 : 12,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          if (iconWidget != null && iconAtEnd) ...[
            const SizedBox(width: 4),
            iconWidget,
          ],
        ],
      ),
    );
  }
}