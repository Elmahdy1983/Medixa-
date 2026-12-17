import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/booking_lab_model.dart';
import 'lab_meta_row.dart';

class LabHeaderCard extends StatelessWidget {
  final BookingLab lab;
  const LabHeaderCard({super.key, required this.lab});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFE6EEFF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(lab.icon, size: 24, color: AppColors.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text('${lab.name} • ${lab.area}',
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.verified,
                        size: 16, color: AppColors.accent),
                  ],
                ),
                const SizedBox(height: 6),
                LabMetaRow(
                  lab: lab,
                  distanceText: 'أقرب فرع: ${lab.distanceText} كم',
                  openText: 'مفتوح اليوم',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}