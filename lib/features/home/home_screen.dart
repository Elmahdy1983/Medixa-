import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import 'data/lab_model.dart';
import 'widgets/ai_banner.dart';
import 'widgets/home_bottom_bar.dart';
import 'widgets/home_header.dart';
import 'widgets/home_service_card.dart';
import 'widgets/lab_card.dart';
import 'widgets/quality_note.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // TODO: اجلبي اسم المستخدم من بياناته بعد ربط الـ API
  static const _userName = 'محمد';

  void _openAssistant(BuildContext context) =>
      Navigator.pushNamed(context, AppRoutes.subscription);

  void _openProfile(BuildContext context) =>
      Navigator.pushNamed(context, AppRoutes.account);

  void _onNavTap(BuildContext context, int index) {
    if (index == 1) Navigator.pushNamed(context, AppRoutes.resultsArchive);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F0FF), Color(0xFFF8FAFF)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 110),
                children: [
                  HomeHeader(
                    name: _userName,
                    onProfile: () => _openProfile(context),
                  ),
                  const SizedBox(height: 16),
                  AiBanner(onAsk: () => _openAssistant(context)),
                  const SizedBox(height: 14),
                  const HomeServiceCard(
                    icon: Icons.home_outlined,
                    title: 'سحب العينات من المنزل',
                    subtitle: 'أخصائي مختبر معتمد يصلك لباب بيتك',
                  ),
                  const SizedBox(height: 22),
                  const _SectionHeader(),
                  const SizedBox(height: 12),
                  for (final lab in homeLabs)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: LabCard(lab: lab),
                    ),
                  const SizedBox(height: 2),
                  const QualityNote(),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 8,
                child: HomeBottomBar(
                  currentIndex: 0,
                  onTap: (i) => _onNavTap(context, i),
                  onAssistant: () => _openAssistant(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Text('اختر المعمل مباشرة',
              style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
        ),
        // TODO: اربطي صفحة كل المعامل
        Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('عرض الكل',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary)),
            Icon(Icons.keyboard_arrow_down,
                size: 18, color: AppColors.primary),
          ],
        ),
      ],
    );
  }
}