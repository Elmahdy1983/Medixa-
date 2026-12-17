import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// تنبيه بيظهر لما المستخدم يختار عرض ممكن يكون طارئ
class RedFlagNotice extends StatelessWidget {
  final VoidCallback onEmergency;
  const RedFlagNotice({super.key, required this.onEmergency});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.dangerLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.danger.withOpacity(.5)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.warning_amber_rounded,
                  size: 20, color: AppColors.danger),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'بعض الأعراض اللي اخترتها (ضيق التنفس أو ضيق الصدر أو عدم الارتياح بالصدر) قد تحتاج رعاية عاجلة. لو الأعراض شديدة أو مفاجئة اتصل بالإسعاف (123) فوراً.',
                  style: TextStyle(
                      fontSize: 11,
                      height: 1.7,
                      fontWeight: FontWeight.bold,
                      color: AppColors.danger),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onEmergency,
            child: Container(
              width: double.infinity,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.danger.withOpacity(.5)),
              ),
              child: const Text('فتح شاشة الطوارئ',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.danger)),
            ),
          ),
        ],
      ),
    );
  }
}