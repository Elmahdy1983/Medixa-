import 'package:flutter/material.dart';
import 'package:medixa/core/constants/app_colors.dart';
import 'package:medixa/shared/widgets/app_logo.dart';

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
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textBlack)),
      const SizedBox(height: 4),
      Text(subtitle,
          style: const TextStyle(fontSize: 13, color: AppColors.textDark)),
      const SizedBox(height: 22),
    ]);
  }
}