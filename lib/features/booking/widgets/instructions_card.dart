import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class _Tip {
  final String title;
  final String body;
  const _Tip(this.title, this.body);
}

class InstructionsCard extends StatelessWidget {
  /// بيظهر تعليمات الصيام والسوائل لو في تحليل يتطلب صيام
  final bool showFasting;
  const InstructionsCard({super.key, required this.showFasting});

  static const _fastingTips = [
    _Tip('تنبيه الصيام:',
        ' يُشترط الامتناع عن الطعام لمدة 8 إلى 10 ساعات قبل إجراء فحص السكر.'),
    _Tip('السوائل المسموحة:',
        ' شرب الماء النقي فقط بكميات معتدلة، وتجنّب القهوة أو الشاي أو العصائر.'),
  ];

  static const _generalTips = [
    _Tip('الموعد المثالي:',
        ' يُنصح بإجراء السحب خلال الفترة الصباحية لضمان استقرار المؤشرات.'),
  ];

  @override
  Widget build(BuildContext context) {
    final tips = [if (showFasting) ..._fastingTips, ..._generalTips];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EEFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.assignment_outlined,
                    size: 19, color: AppColors.accent),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('تعليمات هامة قبل التحليل',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    SizedBox(height: 2),
                    Text('يُرجى الالتزام لضمان دقة النتائج',
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textGrey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (final tip in tips)
            Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Icon(Icons.circle, size: 6, color: AppColors.accent),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: const TextStyle(
                            fontSize: 13,
                            height: 1.7,
                            color: AppColors.textGrey),
                        children: [
                          TextSpan(
                              text: tip.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark)),
                          TextSpan(text: tip.body),
                        ],
                      ),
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