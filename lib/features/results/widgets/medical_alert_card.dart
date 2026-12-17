import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/emergency_footer.dart';
import '../../../shared/widgets/status_tag.dart';

class MedicalAlertCard extends StatelessWidget {
  const MedicalAlertCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBCD2F7)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(Icons.medical_services_outlined,
                size: 19, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: const [
                    Text('تنبيه طبي مهم',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    StatusTag(text: 'طوارئ 123', tone: TagTone.danger),
                  ],
                ),
                const SizedBox(height: 6),
                const Text.rich(
                  TextSpan(
                    style: TextStyle(
                        fontSize: 13.5, height: 1.7, color: Color(0xFF4A5670)),
                    children: [
                      TextSpan(
                          text:
                              'نتائج التحاليل إرشادية وتحتاج إلى مراجعة طبيب مختص لتفسيرها. في الحالات الطارئة اتصل بالإسعاف ( '),
                      emergencyNumberSpan,
                      TextSpan(text: ' ).'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}