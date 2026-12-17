import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/icon_title_row.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/report_model.dart';

class ReadingsCard extends StatelessWidget {
  final ReportModel report;
  const ReadingsCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final readings = report.readings;

    return AppCard(
      child: Column(
        children: [
          IconTitleRow(
            icon: Icons.trending_up,
            title: report.readingsTitle,
            trailing: StatusTag(text: report.readingsCount),
          ),
          const SizedBox(height: 4),
          for (var i = 0; i < readings.length; i++) ...[
            if (i != 0) const Divider(height: 1, color: AppColors.border),
            _ReadingRow(reading: readings[i]),
          ],
        ],
      ),
    );
  }
}

class _ReadingRow extends StatelessWidget {
  final ReportReading reading;
  const _ReadingRow({required this.reading});

  @override
  Widget build(BuildContext context) {
    final review = reading.status == ReadingStatus.review;
    final valueColor = review ? AppColors.warning : AppColors.textDark;
    const refStyle = TextStyle(fontSize: 12.5, color: AppColors.textGrey);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(reading.name,
                    style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('المرجعي: ', style: refStyle),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(reading.reference, style: refStyle),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(reading.value,
                      style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: valueColor)),
                  if (reading.unit.isNotEmpty) ...[
                    const SizedBox(width: 3),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(reading.unit,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.textGrey)),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 6),
              _StatusPill(review: review),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final bool review;
  const _StatusPill({required this.review});

  @override
  Widget build(BuildContext context) {
    final color = review ? AppColors.warning : AppColors.success;
    final background =
        review ? AppColors.warningLight : AppColors.success.withOpacity(.1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 5, color: color),
          const SizedBox(width: 4),
          Text(review ? 'للمراجعة' : 'طبيعي',
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}