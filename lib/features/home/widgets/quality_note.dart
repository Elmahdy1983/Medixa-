import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class QualityNote extends StatelessWidget {
  const QualityNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFD6E5FF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary, width: 1.2),
      ),
      child: Row(
        children: const [
          Expanded(
            child: Text(
              'جميع المختبرات الشريكة حاصلة على اعتماد وزارة الصحة وضمان الجودة',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary),
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.verified_user_outlined,
              size: 16, color: AppColors.primary),
        ],
      ),
    );
  }
}