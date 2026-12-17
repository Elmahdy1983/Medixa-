import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/order_info.dart';

/// كارتين جنب بعض: الاعتماد + الوقت (بيتكرروا في 3 شاشات)
class AccreditationRow extends StatelessWidget {
  final String accreditationLabel;
  final String timeLabel;

  const AccreditationRow({
    super.key,
    required this.accreditationLabel,
    required this.timeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _MiniInfo(
            icon: Icons.verified_user_outlined,
            color: AppColors.success,
            label: accreditationLabel,
            value: OrderInfo.accreditation,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MiniInfo(
            icon: Icons.schedule,
            color: AppColors.accent,
            label: timeLabel,
            value: OrderInfo.approvedAt,
          ),
        ),
      ],
    );
  }
}

class _MiniInfo extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _MiniInfo({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textGrey)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}