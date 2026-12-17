import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import 'rating_stars.dart';

class RatingHeaderCard extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onChanged;

  const RatingHeaderCard({
    super.key,
    required this.rating,
    required this.onChanged,
  });

  static const _labels = {
    1: 'تجربة سيئة',
    2: 'تجربة ضعيفة',
    3: 'تجربة متوسطة',
    4: 'تجربة جيدة جداً',
    5: 'تجربة ممتازة',
  };

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          const StatusTag(
            text: 'اكتمال الفحوصات والتقرير',
            icon: Icons.check,
            iconAtEnd: true,
            tone: TagTone.success,
            pill: true,
          ),
          const SizedBox(height: 16),
          const Text('كيف كانت تجربتك مع التطبيق؟',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark)),
          const SizedBox(height: 6),
          const Text(
              'قيّم سهولة تحديد الأعراض، السحب المنزلي، واستلام التقارير.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.textGrey)),
          const SizedBox(height: 16),
          RatingStars(rating: rating, onChanged: onChanged),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFFFE08A)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text.rich(
                    TextSpan(
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.warning),
                      children: [
                        const TextSpan(text: 'تقييمك الحالي: '),
                        TextSpan(
                          text: '$rating من 5',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' — ${_labels[rating]}'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(Icons.auto_awesome,
                    size: 14, color: Color(0xFFFFB300)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}