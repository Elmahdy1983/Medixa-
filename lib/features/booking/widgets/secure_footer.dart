import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class SecureFooter extends StatelessWidget {
  final String text;
  final IconData icon;

  const SecureFooter({
    super.key,
    required this.text,
    this.icon = Icons.lock,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppColors.textGrey),
          ),
        ),
        const SizedBox(width: 5),
        Icon(icon, size: 14, color: AppColors.success),
      ],
    );
  }
}