import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_logo.dart';

class AuthHeader extends StatelessWidget {
  final String subtitle;
  const AuthHeader({super.key, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const AppLogo(size: 76),
      const SizedBox(height: 14),
      const Text('مرحباً بك',
          style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textBlack)),
      const SizedBox(height: 4),
      Text(subtitle,
          style: const TextStyle(fontSize: 14, color: AppColors.textDark)),
      const SizedBox(height: 22),
    ]);
  }
}