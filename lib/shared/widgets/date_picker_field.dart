import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// حقل بيفتح DatePicker (شكله نفس CustomTextField)
class DatePickerField extends StatelessWidget {
  final String label;
  final String hint;
  final DateTime? value;
  final VoidCallback onTap;

  const DatePickerField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.onTap,
  });

  String _format(DateTime d) => '${d.day}/${d.month}/${d.year}';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value == null ? hint : _format(value!),
                    style: TextStyle(
                      fontSize: value == null ? 12 : 13,
                      color: value == null
                          ? AppColors.textGrey
                          : AppColors.textDark,
                    ),
                  ),
                ),
                const Icon(Icons.calendar_today_outlined,
                    size: 16, color: AppColors.textGrey),
              ],
            ),
          ),
        ),
      ],
    );
  }
}