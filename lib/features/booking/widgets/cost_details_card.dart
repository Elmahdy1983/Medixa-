import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/test_model.dart';

class CostDetailsCard extends StatelessWidget {
  final List<TestModel> tests;
  final int visitFee;
  final int total;

  const CostDetailsCard({
    super.key,
    required this.tests,
    required this.visitFee,
    required this.total,
  });

  static const _valueStyle = TextStyle(
      fontSize: 14.5,
      fontWeight: FontWeight.bold,
      color: AppColors.textDark);

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.receipt_long_outlined,
                    size: 18, color: AppColors.success),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text('تفاصيل التحاليل والتكلفة',
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
              ),
              const SizedBox(width: 8),
              StatusTag(text: '${tests.length} فحص معتمد'),
            ],
          ),
          const SizedBox(height: 16),
          for (final test in tests)
            _CostRow(
              label: test.costTitle,
              dotColor: AppColors.accent,
              value: Text(test.priceText, style: _valueStyle),
            ),
          _CostRow(
            label: 'رسوم إضافية',
            dotColor: AppColors.success,
            value: visitFee == 0
                ? const StatusTag(text: 'لا توجد', tone: TagTone.success)
                : Text(Formatters.price(visitFee), style: _valueStyle),
          ),
          const Divider(height: 24, color: AppColors.border),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('الإجمالي المستحق',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    SizedBox(height: 2),
                    Text('شامل كافة الضرائب وتكاليف الفحص',
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textGrey)),
                  ],
                ),
              ),
              Text(Formatters.price(total),
                  style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      color: AppColors.accent)),
            ],
          ),
        ],
      ),
    );
  }
}

class _CostRow extends StatelessWidget {
  final String label;
  final Color dotColor;
  final Widget value;

  const _CostRow({
    required this.label,
    required this.dotColor,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(Icons.circle, size: 6, color: dotColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 14, color: AppColors.textDark)),
          ),
          value,
        ],
      ),
    );
  }
}