import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'profile_style.dart';

class ProfileDateField extends StatelessWidget {
  final String label;
  final String hint;
  final DateTime? value;
  final VoidCallback onTap;

  const ProfileDateField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.onTap,
  });

  String _format(DateTime d) => '${d.day} / ${d.month} / ${d.year}';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileLabel(label),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            decoration: ProfileStyle.box(),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value == null ? hint : _format(value!),
                    style: TextStyle(
                      fontSize: 14,
                      color: value == null
                          ? ProfileStyle.hint
                          : AppColors.textDark,
                    ),
                  ),
                ),
                const Icon(Icons.calendar_today_outlined,
                    size: 20, color: AppColors.primary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}