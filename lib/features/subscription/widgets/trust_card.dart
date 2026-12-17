import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class TrustCard extends StatelessWidget {
  const TrustCard({super.key});

  static const _darkGreen = Color(0xFF14804A);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success.withOpacity(.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.success.withOpacity(.3)),
            ),
            child: const Icon(Icons.verified_user_outlined,
                size: 22, color: AppColors.success),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('معتمد طبياً',
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _darkGreen)),
                SizedBox(height: 2),
                Text('مُدرَّب على أكثر من 500,000 حالة تحليل مخبري',
                    style: TextStyle(fontSize: 13, color: _darkGreen)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}