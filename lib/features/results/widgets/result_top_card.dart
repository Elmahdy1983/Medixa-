import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/accent_top_card.dart';
import '../../../shared/widgets/status_tag.dart';

class ResultTopCard extends StatelessWidget {
  const ResultTopCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AccentTopCard(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.task_alt,
                    size: 24, color: AppColors.success),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('تم اعتماد النتائج وإتاحتها',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    SizedBox(height: 3),
                    Text('اكتمل مسار السحب والفحص بنجاح',
                        style:
                            TextStyle(fontSize: 13, color: AppColors.textGrey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const StatusTag(text: 'PDF', tone: TagTone.info),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: const [
              Icon(Icons.circle, size: 7, color: AppColors.success),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'تم التحقق من العينات ومراجعة التقرير • متاح للتحميل والمشاركة فوراً.',
                  style: TextStyle(
                      fontSize: 13, height: 1.7, color: Color(0xFF4A5670)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}