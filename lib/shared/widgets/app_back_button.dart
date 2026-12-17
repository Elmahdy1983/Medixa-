import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AppBackButton extends StatelessWidget {
  final double size;
  const AppBackButton({super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.maybePop(context),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(Icons.arrow_back, size: size, color: AppColors.textDark),
      ),
    );
  }
}