import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/icon_title_row.dart';

class FeedbackNoteCard extends StatelessWidget {
  final TextEditingController controller;
  const FeedbackNoteCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          const IconTitleRow(
            icon: Icons.edit_outlined,
            title: 'ملاحظات إضافية',
            hint: '(اختياري)',
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF4F8FF),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: TextField(
              controller: controller,
              maxLines: 4,
              style: const TextStyle(fontSize: 14.5),
              decoration: const InputDecoration(
                hintText: 'شاركنا أي اقتراح لتحسين تجربتك في ميديكسا...',
                hintStyle: TextStyle(color: Color(0xFF9AA6BD), fontSize: 14),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.all(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}