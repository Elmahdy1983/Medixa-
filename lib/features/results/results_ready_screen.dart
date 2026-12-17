import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/dev_next_button.dart';
import '../../shared/widgets/emergency_footer.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/icon_title_row.dart';
import '../../shared/widgets/status_tag.dart';
import '../booking/widgets/booking_header.dart';
import 'data/order_info.dart';
import 'data/report_model.dart';
import 'widgets/accreditation_row.dart';
import 'widgets/medical_alert_card.dart';
import 'widgets/report_list_tile.dart';
import 'widgets/result_top_card.dart';

class ResultsReadyScreen extends StatelessWidget {
  const ResultsReadyScreen({super.key});

  void _message(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _openReport(BuildContext context, ReportModel report) =>
      Navigator.pushNamed(context, AppRoutes.reportDetails, arguments: report);

  void _downloadReport(BuildContext context, ReportModel report) {
    // TODO: حمّلي ملف الـ PDF الحقيقي
    _message(context, 'جاري تحميل تقرير ${report.listTitle}...');
  }

  void _downloadFull(BuildContext context) {
    // TODO: حمّلي التقرير الكامل الحقيقي
    _message(context, 'جاري تحميل التقرير الكامل...');
    // بعد التحميل بنطلب من المستخدم تقييم التجربة
    Navigator.pushNamed(context, AppRoutes.rating);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: DevNextButton.maybe(
          () => Navigator.pushNamed(context, AppRoutes.recommendedSpecialty),
          show: true),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'نتائج التحاليل جاهزة',
                  subtitle: OrderInfo.requestText,
                  trailing: const StatusTag(
                    text: 'جاهز للتحميل',
                    icon: Icons.check_circle,
                    iconAtEnd: true,
                    tone: TagTone.success,
                    pill: true,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  children: [
                    const ResultTopCard(),
                    const SizedBox(height: 18),
                    IconTitleRow(
                      icon: Icons.description_outlined,
                      title: 'التقارير المخبرية المعتمدة',
                      trailing: Text('${allReports.length} تقارير',
                          style: const TextStyle(
                              fontSize: 12.5, color: AppColors.textGrey)),
                    ),
                    const SizedBox(height: 10),
                    for (final report in allReports)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ReportListTile(
                          report: report,
                          onOpen: () => _openReport(context, report),
                          onDownload: () => _downloadReport(context, report),
                        ),
                      ),
                    const SizedBox(height: 4),
                    const MedicalAlertCard(),
                    const SizedBox(height: 12),
                    const AccreditationRow(
                      accreditationLabel: 'الاعتماد المخبري',
                      timeLabel: 'تاريخ الاعتماد',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'تحميل التقرير الكامل (PDF)',
                      icon: Icons.file_download_outlined,
                      fontSize: 17,
                      colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                      onPressed: () => _downloadFull(context),
                    ),
                    const SizedBox(height: 10),
                    CustomButton(
                      text: 'التخصص الطبي الموصى به',
                      outlined: true,
                      color: AppColors.accent,
                      height: 54,
                      fontSize: 17,
                      onPressed: () => Navigator.pushNamed(
                          context, AppRoutes.recommendedSpecialty),
                    ),
                    const SizedBox(height: 10),
                    const EmergencyFooter(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}