import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';

class ComingSoonCard extends StatelessWidget {
  const ComingSoonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE6EEFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person_outline,
                size: 21, color: AppColors.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Expanded(
                      child: Text('قريباً: ترشيح أطباء داخل التطبيق',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 14.5,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                    ),
                    SizedBox(width: 8),
                    StatusTag(text: 'قريباً', tone: TagTone.info),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'قريباً هيكون فيه ترشيح أطباء كمان في التطبيق لمساعدتك في اختيار الطبيب المناسب بعد مراجعة التخصص.',
                  style: TextStyle(
                      fontSize: 13, height: 1.7, color: AppColors.textGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}