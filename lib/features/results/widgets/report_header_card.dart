import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/report_model.dart';

class ReportHeaderCard extends StatelessWidget {
  final ReportModel report;
  const ReportHeaderCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EEFF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(report.detailsIcon,
                    size: 24, color: AppColors.accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(report.detailsTitle,
                        style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    const SizedBox(height: 3),
                    const Text('تاريخ الصدور: اليوم • ملف PDF معتمد',
                        style: TextStyle(
                            fontSize: 12.5, color: AppColors.textGrey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusTag(text: report.badge, tone: TagTone.info),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.success.withOpacity(.2)),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline,
                    size: 19, color: AppColors.success),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(report.note,
                      style: const TextStyle(
                          fontSize: 13,
                          height: 1.7,
                          color: Color(0xFF4A5670))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}