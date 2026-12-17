import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/report_model.dart';
import 'pdf_button.dart';

class ReportListTile extends StatelessWidget {
  final ReportModel report;
  final VoidCallback onOpen;
  final VoidCallback onDownload;

  const ReportListTile({
    super.key,
    required this.report,
    required this.onOpen,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOpen,
      child: AppCard(
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: report.color.withOpacity(.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(report.listIcon, size: 24, color: report.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(report.listTitle,
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      const StatusTag(text: 'جاهز', tone: TagTone.success),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text('تقرير مخبري معتمد • ملف PDF',
                      style:
                          TextStyle(fontSize: 12.5, color: AppColors.textGrey)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            PdfButton(onTap: onDownload),
          ],
        ),
      ),
    );
  }
}