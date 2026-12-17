import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/test_model.dart';

class OrderSummaryCard extends StatelessWidget {
  final List<TestModel> tests;
  final String priceText;

  const OrderSummaryCard({
    super.key,
    required this.tests,
    required this.priceText,
  });

  @override
  Widget build(BuildContext context) {
    final names = tests.map((t) => t.displayName).join(' + ');

    return AppCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.science_outlined,
                size: 22, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$names (${tests.length})',
                    style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
                const SizedBox(height: 2),
                const Text('فحوصات معتمدة ومراجعة طبياً',
                    style:
                        TextStyle(fontSize: 13, color: AppColors.textGrey)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(priceText,
                  style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
              const SizedBox(height: 4),
              const StatusTag(text: 'رسوم مجانية', tone: TagTone.success),
            ],
          ),
        ],
      ),
    );
  }
}