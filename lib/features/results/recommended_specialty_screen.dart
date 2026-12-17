import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/dev_next_button.dart';
import '../../shared/widgets/emergency_footer.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/info_note.dart';
import '../../shared/widgets/status_tag.dart';
import '../booking/widgets/booking_header.dart';
import 'data/order_info.dart';
import 'data/report_model.dart';
import 'widgets/coming_soon_card.dart';
import 'widgets/specialty_card.dart';
import 'widgets/summary_points_card.dart';

class RecommendedSpecialtyScreen extends StatelessWidget {
  const RecommendedSpecialtyScreen({super.key});

  void _share(BuildContext context, String text) {
    // TODO: اربطي المشاركة الحقيقية للـ PDF
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  /// بتفتح تفاصيل أول تقرير (CBC)
  void _openResultDetails(BuildContext context) => Navigator.pushNamed(
      context, AppRoutes.reportDetails,
      arguments: reportCbc);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton:
          DevNextButton.maybe(() => _openResultDetails(context)),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'التخصص الطبي الموصى به',
                  subtitle: 'بناء على طلب: #${OrderInfo.id} • والأعراض',
                  trailing: const StatusTag(
                    text: 'توجيه ذكي',
                    icon: Icons.auto_awesome,
                    iconAtEnd: true,
                    tone: TagTone.info,
                    pill: true,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  children: [
                    const SummaryPointsCard(),
                    const SizedBox(height: 14),
                    SpecialtyCard(
                      name: 'طب الباطنة العامة',
                      englishName: 'Internal Medicine Consultation',
                      reason:
                          'التخصص الأنسب لمراجعة نتائج صورة الدم الكاملة وسكر الدم وتقييم أسباب الإرهاق العام والدوخة عند الوقوف ووضع خطة المتابعة المناسبة.',
                      onShare: () =>
                          _share(context, 'جاري مشاركة تقرير PDF مع الطبيب...'),
                    ),
                    const SizedBox(height: 12),
                    const ComingSoonCard(),
                    const SizedBox(height: 12),
                    const InfoNote(
                      icon: Icons.medical_information_outlined,
                      tone: TagTone.neutral,
                      boxedIcon: true,
                      spans: [
                        TextSpan(
                            text:
                                'توجيه إرشادي وليس تشخيصاً طبياً. في الحالات الطارئة أو الإغماء أو ألم الصدر اتصل بالإسعاف ('),
                        emergencyNumberSpan,
                        TextSpan(text: ') فوراً.'),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'مشاركة ملخص النتائج والتقارير (PDF)',
                      icon: Icons.ios_share,
                      fontSize: 16,
                      colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                      onPressed: () => _share(
                          context, 'جاري مشاركة ملخص النتائج والتقارير...'),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => _openResultDetails(context),
                      child: const Text('العودة إلى تفاصيل النتائج',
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