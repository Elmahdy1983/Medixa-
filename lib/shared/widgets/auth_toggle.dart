import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// سويتش (مريض قديم / مريض جديد)
class AuthToggle extends StatelessWidget {
  final bool isNewPatient;
  final ValueChanged<bool> onChanged;

  const AuthToggle(
      {super.key, required this.isNewPatient, required this.onChanged});

  Widget _item(String text, bool selected, VoidCallback onTap) => Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: Text(text,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: selected ? Colors.white : AppColors.primary)),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFFE3EDFF),
        border: Border.all(color: AppColors.primary, width: 1.3),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(children: [
        _item('مريض قديم', !isNewPatient, () => onChanged(false)),
        _item('مريض جديد', isNewPatient, () => onChanged(true)),
      ]),
    );
  }
}