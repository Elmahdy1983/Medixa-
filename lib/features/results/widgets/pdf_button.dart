import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class PdfButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool compact;

  const PdfButton({
    super.key,
    this.label = 'تحميل PDF',
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 10 : 12,
          vertical: compact ? 7 : 10,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFE6EFFF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFBCD2F7)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent)),
            const SizedBox(width: 5),
            const Icon(Icons.file_download_outlined,
                size: 16, color: AppColors.accent),
          ],
        ),
      ),
    );
  }
}