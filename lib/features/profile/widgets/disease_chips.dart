import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'profile_style.dart';

class DiseaseOption {
  final String label;

  /// نسبة العرض داخل الصف (زي توزيع الشيبس في التصميم)
  final int flex;

  const DiseaseOption(this.label, this.flex);
}

/// شيبس الأمراض المزمنة، كل صف بيتمدد على عرض الشاشة
class DiseaseChips extends StatelessWidget {
  final List<List<DiseaseOption>> rows;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  const DiseaseChips({
    super.key,
    required this.rows,
    required this.selected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var r = 0; r < rows.length; r++)
          Padding(
            padding: EdgeInsets.only(bottom: r == rows.length - 1 ? 0 : 10),
            child: Row(
              children: [
                for (var i = 0; i < rows[r].length; i++) ...[
                  Expanded(
                    flex: rows[r][i].flex,
                    child: _Chip(
                      text: rows[r][i].label,
                      selected: selected.contains(rows[r][i].label),
                      onTap: () => onToggle(rows[r][i].label),
                    ),
                  ),
                  if (i != rows[r].length - 1) const SizedBox(width: 10),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _Chip({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : ProfileStyle.fill,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(text,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: selected ? Colors.white : AppColors.primary)),
      ),
    );
  }
}