import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// شيب الفلترة: بيستخدم في التصنيفات (solid) وفي فلاتر المعامل (مع علامة صح)
class FilterPill extends StatelessWidget {
  final String text;
  final bool selected;

  /// true = المختار بيبقى أزرق مليان بنص أبيض (تصنيفات التحاليل)
  final bool solid;
  final VoidCallback onTap;

  const FilterPill({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
    this.solid = false,
  });

  static const _blue = Color(0xFF2563EB);

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color border;
    final Color foreground;

    if (selected && solid) {
      background = _blue;
      border = _blue;
      foreground = Colors.white;
    } else if (selected) {
      background = const Color(0xFFE6EFFF);
      border = _blue;
      foreground = _blue;
    } else {
      background = AppColors.white;
      border = AppColors.border;
      foreground = AppColors.textDark;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: selected ? FontWeight.bold : FontWeight.w600,
                color: foreground,
              ),
            ),
            if (selected && !solid) ...[
              const SizedBox(width: 4),
              Icon(Icons.check, size: 13, color: foreground),
            ],
          ],
        ),
      ),
    );
  }
}