import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/status_tag.dart';

class PriceSummaryCard extends StatelessWidget {
  final int count;
  final int subtotal;
  final int visitFee;
  final int total;

  const PriceSummaryCard({
    super.key,
    required this.count,
    required this.subtotal,
    required this.visitFee,
    required this.total,
  });

  static const _labelStyle =
      TextStyle(fontSize: 14, color: AppColors.textGrey);

  @override
  Widget build(BuildContext context) {
    final isFree = visitFee == 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('الملخص المالي',
              style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('سعر الفحوصات ($count)', style: _labelStyle),
              const Spacer(),
              Text(Formatters.price(subtotal),
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text('رسوم السحب والزيارة', style: _labelStyle),
              if (isFree) ...[
                const SizedBox(width: 6),
                const StatusTag(text: 'عرض خاص', tone: TagTone.success),
              ],
              const Spacer(),
              Text(
                isFree ? 'مجاناً' : Formatters.price(visitFee),
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isFree ? AppColors.success : AppColors.textDark),
              ),
            ],
          ),
          const Divider(height: 24, color: AppColors.border),
          Row(
            children: [
              const Text('الإجمالي النهائي:',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              const Spacer(),
              Text(Formatters.price(total),
                  style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
            ],
          ),
        ],
      ),
    );
  }
}