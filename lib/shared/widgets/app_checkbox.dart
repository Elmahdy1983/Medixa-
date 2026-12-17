import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// مربع الموافقة (إطار أزرق غامق ومحدد بعلامة صح)
class AppCheckbox extends StatelessWidget {
  final bool checked;
  final double size;

  const AppCheckbox({super.key, required this.checked, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: checked ? AppColors.primary : AppColors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: checked
          ? Icon(Icons.check, size: size - 6, color: Colors.white)
          : null,
    );
  }
}