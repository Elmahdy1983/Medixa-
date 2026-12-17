import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';

class BookingSummaryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String priceText;
  final String feeText;
  final String details;
  final String paymentLabel;

  const BookingSummaryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.priceText,
    required this.feeText,
    required this.details,
    required this.paymentLabel,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(.1),
                  shape: BoxShape.circle,
                  border:
                      Border.all(color: AppColors.success.withOpacity(.3)),
                ),
                child: const Icon(Icons.task_alt,
                    size: 22, color: AppColors.success),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textGrey)),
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
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accent)),
                  const SizedBox(height: 4),
                  StatusTag(text: feeText, tone: TagTone.success),
                ],
              ),
            ],
          ),
          const Divider(height: 24, color: AppColors.border),
          Row(
            children: [
              const Icon(Icons.science_outlined,
                  size: 16, color: AppColors.accent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(details,
                    style: const TextStyle(
                        fontSize: 13, height: 1.6, color: AppColors.textGrey)),
              ),
              const SizedBox(width: 8),
              StatusTag(text: paymentLabel),
            ],
          ),
        ],
      ),
    );
  }
}