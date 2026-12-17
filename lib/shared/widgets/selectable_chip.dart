import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// شيب للاختيار (الجنس / الأمراض المزمنة)
class SelectableChip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const SelectableChip({
    super.key,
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
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: selected ? AppColors.primary : AppColors.border),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: selected ? Colors.white : AppColors.textDark,
          ),
        ),
      ),
    );
  }
}