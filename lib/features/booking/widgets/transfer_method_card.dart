import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// كارت وسيلة تحويل (إنستا باي / فودافون كاش) بتفاصيله جواه
class TransferMethodCard extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final String title;
  final List<Widget> badges;
  final Widget details;

  const TransferMethodCard({
    super.key,
    required this.selected,
    required this.onTap,
    required this.title,
    required this.details,
    this.badges = const [],
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  size: 20,
                  color: selected ? AppColors.accent : AppColors.textGrey,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      if (badges.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Wrap(spacing: 6, runSpacing: 6, children: badges),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            details,
          ],
        ),
      ),
    );
  }
}