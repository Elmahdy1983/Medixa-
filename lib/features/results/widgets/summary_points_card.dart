import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/icon_title_row.dart';

class _Point {
  final Color background;
  final Color border;
  final Color dot;
  final List<InlineSpan> spans;

  const _Point({
    required this.background,
    required this.border,
    required this.dot,
    required this.spans,
  });
}

const _bold = TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark);
const _orange =
    TextStyle(fontWeight: FontWeight.bold, color: AppColors.warning);

const _points = [
  _Point(
    background: Color(0xFFF1F6FF),
    border: Color(0xFFD5E3F8),
    dot: AppColors.accent,
    spans: [
      TextSpan(text: 'التحاليل المكتملة: ', style: _bold),
      TextSpan(text: 'صورة الدم الكاملة (CBC) وسكر الدم العشوائي.'),
    ],
  ),
  _Point(
    background: AppColors.warningLight,
    border: Color(0xFFF3D9A8),
    dot: AppColors.warning,
    spans: [
      TextSpan(text: 'ملاحظات للمراجعة: ', style: _bold),
      TextSpan(text: 'الهيماتوكريت '),
      TextSpan(text: '(40.2%)', style: _orange),
      TextSpan(text: ' وسكر بعد الأكل '),
      TextSpan(text: '(148 mg/dL)', style: _orange),
      TextSpan(text: '.'),
    ],
  ),
  _Point(
    background: Color(0xFFF3F5F9),
    border: AppColors.border,
    dot: AppColors.textGrey,
    spans: [
      TextSpan(text: 'الأعراض المسجلة: ', style: _bold),
      TextSpan(text: 'دوخة خفيفة عند الوقوف وإرهاق عام منذ أسبوع.'),
    ],
  ),
];

class SummaryPointsCard extends StatelessWidget {
  const SummaryPointsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          const IconTitleRow(
            icon: Icons.description_outlined,
            title: 'ملخص المؤشرات للمراجعة',
          ),
          const SizedBox(height: 12),
          for (final point in _points)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: point.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: point.border),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Icon(Icons.circle, size: 7, color: point.dot),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: const TextStyle(
                              fontSize: 13.5,
                              height: 1.7,
                              color: Color(0xFF4A5670)),
                          children: point.spans,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}