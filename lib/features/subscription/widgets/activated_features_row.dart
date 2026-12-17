import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class _Feature {
  final IconData icon;
  final String label;
  final Color color;

  const _Feature(this.icon, this.label, this.color);
}

/// 3 كروت للمزايا المفعلة (تحليل الأعراض / تفسير التحاليل / حجز المعامل)
class ActivatedFeaturesRow extends StatelessWidget {
  const ActivatedFeaturesRow({super.key});

  static const _features = [
    _Feature(Icons.monitor_heart_outlined, 'تحليل الأعراض', AppColors.accent),
    _Feature(Icons.description_outlined, 'تفسير التحاليل', AppColors.success),
    _Feature(
        Icons.calendar_month_outlined, 'حجز المعامل', Color(0xFF6C5CE7)),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < _features.length; i++) ...[
          Expanded(child: _FeatureTile(feature: _features[i])),
          if (i != _features.length - 1) const SizedBox(width: 10),
        ],
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final _Feature feature;
  const _FeatureTile({required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: feature.color.withOpacity(.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(feature.icon, size: 18, color: feature.color),
          ),
          const SizedBox(height: 8),
          Text(feature.label,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
        ],
      ),
    );
  }
}