import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/dev_next_button.dart';
import '../../shared/widgets/emergency_footer.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/status_tag.dart';
import '../booking/widgets/booking_header.dart';
import 'data/order_info.dart';
import 'data/report_model.dart';
import 'widgets/accreditation_row.dart';
import 'widgets/readings_card.dart';
import 'widgets/report_header_card.dart';

/// شاشة تفاصيل أي تقرير (CBC / سكر الدم) بتاخد الـ ReportModel من الـ arguments
class ReportDetailsScreen extends StatelessWidget {
  const ReportDetailsScreen({super.key});

  void _download(BuildContext context) {
    // TODO: حمّلي ملف الـ PDF الحقيقي
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('جاري تحميل التقرير...')));
    // بعد التحميل بنطلب من المستخدم تقييم التجربة
    Navigator.pushNamed(context, AppRoutes.rating);
  }

  /// "التالي": من CBC لسكر الدم، ومن سكر الدم لتقييم التجربة
  void _next(BuildContext context, ReportModel report) {
    if (report.id == reportCbc.id) {
      Navigator.pushNamed(context, AppRoutes.reportDetails,
          arguments: reportFbs);
    } else {
      Navigator.pushNamed(context, AppRoutes.rating);
    }
  }

  @override
  Widget build(BuildContext context) {
    final report = ModalRoute.of(context)?.settings.arguments as ReportModel? ??
        reportCbc;

    return Scaffold(
      floatingActionButton:
          DevNextButton.maybe(() => _next(context, report)),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: report.screenTitle,
                  subtitle: OrderInfo.requestText,
                  trailing: const StatusTag(
                    text: 'معتمد',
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
                    ReportHeaderCard(report: report),
                    const SizedBox(height: 14),
                    ReadingsCard(report: report),
                    const SizedBox(height: 12),
                    const AccreditationRow(
                      accreditationLabel: 'الاعتماد الطبي',
                      timeLabel: 'زمن التحقق',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'تحميل التقرير ( PDF )',
                      icon: Icons.file_download_outlined,
                      fontSize: 17,
                      colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                      onPressed: () => _download(context),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => Navigator.maybePop(context),
                      child: const Text('العودة إلى قائمة النتائج',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                    ),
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