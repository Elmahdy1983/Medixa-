import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/test_model.dart';

class CartItemCard extends StatelessWidget {
  final TestModel test;
  final String labName;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.test,
    required this.labName,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final fasting = test.fastingNote;
    final approved = test.autoApproved;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: _IconBox(approved: approved),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (approved) ...[
                    const StatusTag(
                      text: 'معتمد آلياً',
                      icon: Icons.check,
                      tone: TagTone.success,
                    ),
                    const SizedBox(height: 6),
                  ],
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(test.cartTitle,
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      if (!approved)
                        StatusTag(text: labName, tone: TagTone.info),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(test.englishName,
                      style: const TextStyle(
                          fontSize: 12.5, color: AppColors.textGrey)),
                  const SizedBox(height: 10),
                  if (fasting != null)
                    StatusTag(
                      text: fasting,
                      icon: Icons.schedule,
                      tone: TagTone.warning,
                    )
                  else
                    const StatusTag(
                      text: 'نتائج سريعة خلال 24 ساعة',
                      icon: Icons.bolt,
                      tone: TagTone.info,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: onRemove,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(2),
                    child: Icon(Icons.delete_outline,
                        size: 20, color: AppColors.textGrey),
                  ),
                ),
                Text(test.priceText,
                    style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  final bool approved;
  const _IconBox({required this.approved});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: approved ? const Color(0xFFE0F5EA) : const Color(0xFFE6EEFF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        approved ? Icons.monitor_heart_outlined : Icons.science_outlined,
        size: 24,
        color: approved ? AppColors.success : AppColors.accent,
      ),
    );
  }
}