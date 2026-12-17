import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/icon_title_row.dart';

class FeedbackOptionsCard extends StatelessWidget {
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  const FeedbackOptionsCard({
    super.key,
    required this.options,
    required this.selected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < options.length; i += 2) {
      final second = i + 1 < options.length ? options[i + 1] : null;
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              Expanded(child: _chip(options[i])),
              const SizedBox(width: 10),
              Expanded(
                child: second == null ? const SizedBox() : _chip(second),
              ),
            ],
          ),
        ),
      );
    }

    return AppCard(
      child: Column(
        children: [
          const IconTitleRow(
            icon: Icons.label_outline,
            title: 'أبرز ما أعجبك أو تحب تحسينه',
          ),
          const SizedBox(height: 12),
          ...rows,
        ],
      ),
    );
  }

  Widget _chip(String text) {
    final isOn = selected.contains(text);

    return GestureDetector(
      onTap: () => onToggle(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isOn ? const Color(0xFFE6EFFF) : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isOn ? AppColors.accent : AppColors.border,
            width: isOn ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(text,
                  style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: isOn ? FontWeight.bold : FontWeight.w600,
                      color: isOn ? AppColors.accent : AppColors.textDark)),
            ),
            const SizedBox(width: 6),
            Icon(
              isOn ? Icons.check : Icons.radio_button_unchecked,
              size: 17,
              color: isOn ? AppColors.accent : const Color(0xFFB8C2D6),
            ),
          ],
        ),
      ),
    );
  }
}