import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/test_model.dart';

class CatalogTestTile extends StatelessWidget {
  final TestModel test;
  final bool selected;
  final VoidCallback onToggle;

  const CatalogTestTile({
    super.key,
    required this.test,
    required this.selected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final fasting = test.fastingLabel;

    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.border,
            width: selected ? 1.8 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(.14),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(test.name,
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      if (test.suggested)
                        const StatusTag(text: 'مقترح', tone: TagTone.info),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.schedule,
                          size: 14, color: AppColors.textGrey),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(test.resultTime,
                            style: const TextStyle(
                                fontSize: 12, color: AppColors.textGrey)),
                      ),
                    ],
                  ),
                  if (fasting != null) ...[
                    const SizedBox(height: 7),
                    StatusTag(
                      text: fasting,
                      icon: Icons.info_outline,
                      tone: TagTone.warning,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(test.priceText,
                style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
            const SizedBox(width: 10),
            _ToggleCircle(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _ToggleCircle extends StatelessWidget {
  final bool selected;
  const _ToggleCircle({required this.selected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppColors.accent : AppColors.white,
        border: Border.all(
          color: selected ? AppColors.accent : const Color(0xFF9DB8EE),
        ),
      ),
      child: Icon(
        selected ? Icons.check : Icons.add,
        size: 17,
        color: selected ? Colors.white : AppColors.accent,
      ),
    );
  }
}