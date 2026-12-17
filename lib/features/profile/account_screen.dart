import 'package:flutter/material.dart';
import 'package:medixa/core/constants/app_colors.dart';
import 'package:medixa/core/routes/app_routes.dart';
import 'package:medixa/features/booking/widgets/booking_header.dart';
import 'package:medixa/features/profile/data/account_args.dart';
import 'package:medixa/features/profile/widgets/account_menu_card.dart';
import 'package:medixa/features/profile/widgets/account_subscription_card.dart';
import 'package:medixa/features/profile/widgets/logout_sheet.dart';
import 'package:medixa/features/profile/widgets/profile_summary_card.dart';
import 'package:medixa/shared/widgets/app_background.dart';
import 'package:medixa/shared/widgets/dev_next_button.dart';
import 'package:medixa/shared/widgets/emergency_footer.dart';
import 'package:medixa/shared/widgets/gradient_button.dart';
import 'package:medixa/shared/widgets/status_tag.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _argsHandled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_argsHandled) return;
    _argsHandled = true;

    // لو اتفتحت بـ AccountArgs.openLogout بنفتح نافذة تسجيل الخروج أوتوماتيك
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args == AccountArgs.openLogout) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) LogoutSheet.show(context);
      });
    }
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _goHome() => Navigator.pushNamedAndRemoveUntil(
      context, AppRoutes.home, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: DevNextButton.maybe(
          () => Navigator.pushNamed(context, AppRoutes.manageSubscription)),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'الملف الشخصي والاشتراك',
                  subtitle: 'حسابك وإدارة المساعد الذكي',
                  trailing: StatusTag(
                    text: 'AES-256',
                    icon: Icons.verified_user,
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
                    ProfileSummaryCard(
                      // TODO: اربطي شاشة تعديل البيانات
                      onEdit: () => _message('هذه الخدمة قريباً'),
                    ),
                    const SizedBox(height: 14),
                    AccountSubscriptionCard(
                      onManage: () => Navigator.pushNamed(
                          context, AppRoutes.manageSubscription),
                      // TODO: اربطي إيقاف التجديد بالـ API
                      onStopRenewal: () =>
                          _message('سيتم إيقاف التجديد التلقائي بعد تأكيدك'),
                    ),
                    const SizedBox(height: 14),
                    AccountMenuCard(
                      onArchive: () => Navigator.pushNamed(
                          context, AppRoutes.resultsArchive),
                      onPrivacy: () =>
                          _message('بياناتك مشفرة بالكامل بمعيار AES-256'),
                      onEmergency: () =>
                          Navigator.pushNamed(context, AppRoutes.emergency),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'العودة إلى الشاشة الرئيسية',
                      icon: Icons.home_outlined,
                      fontSize: 16,
                      colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                      onPressed: _goHome,
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => LogoutSheet.show(context),
                      child: Container(
                        width: double.infinity,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.dangerLight,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: AppColors.danger.withOpacity(.35)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text('تسجيل الخروج',
                                style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.danger)),
                            SizedBox(width: 8),
                            Icon(Icons.logout,
                                size: 18, color: AppColors.danger),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const EmergencyFooter(
                      icon: Icons.verified_user,
                      iconColor: AppColors.success,
                    ),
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