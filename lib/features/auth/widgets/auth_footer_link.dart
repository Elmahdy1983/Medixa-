import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class AuthFooterLink extends StatelessWidget {
  final String text;
  final String linkText;
  final VoidCallback onTap;
  const AuthFooterLink(
      {super.key,
      required this.text,
      required this.linkText,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('$text ',
            style: const TextStyle(fontSize: 14, color: AppColors.textDark)),
        GestureDetector(
          onTap: onTap,
          child: Text(linkText,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  decoration: TextDecoration.underline)),
        ),
      ],
    );
  }
}