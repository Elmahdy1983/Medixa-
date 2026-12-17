import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/body_symptoms.dart';
import '../data/body_zone_model.dart';

/// كارت الأعراض المصاحبة: قسم لكل منطقة متحددة، وشيبس بأعراضها
class SymptomPickerCard extends StatelessWidget {
  final List<BodyZoneModel> zones;
  final Map<String, Set<String>> chosen;
  final void Function(String zoneId, String symptom) onToggle;

  const SymptomPickerCard({
    super.key,
    required this.zones,
    required this.chosen,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    if (zones.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.medical_information_outlined,
                  size: 16, color: AppColors.primary),
              SizedBox(width: 6),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'الأعراض المصاحبة ',
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark),
                    ),
                    TextSpan(
                      text: '(اختياري)',
                      style: TextStyle(
                          fontSize: 11, color: AppColors.textGrey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          for (final zone in zones) ...[
            const SizedBox(height: 14),
            Text('أعراض ${zone.label}',
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final symptom in BodySymptoms.forZone(zone.id))
                  _SymptomChip(
                    text: symptom,
                    selected: chosen[zone.id]?.contains(symptom) ?? false,
                    onTap: () => onToggle(zone.id, symptom),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SymptomChip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _SymptomChip({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: selected ? AppColors.primary : AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const Icon(Icons.check, size: 13, color: Colors.white),
              const SizedBox(width: 4),
            ],
            Text(text,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: selected ? Colors.white : AppColors.textDark)),
          ],
        ),
      ),
    );
  }
}