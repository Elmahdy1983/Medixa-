import 'package:flutter/material.dart';
import 'package:medixa/core/constants/app_colors.dart';
import 'package:medixa/core/routes/app_routes.dart';
import 'package:medixa/features/booking/widgets/booking_header.dart';
import 'package:medixa/features/profile/data/account_args.dart';
import 'package:medixa/features/profile/data/account_data.dart';
import 'package:medixa/features/profile/widgets/current_plan_card.dart';
import 'package:medixa/features/profile/widgets/payment_method_card.dart';
import 'package:medixa/features/profile/widgets/plan_option_tile.dart';
import 'package:medixa/shared/widgets/app_background.dart';
import 'package:medixa/shared/widgets/dev_next_button.dart';
import 'package:medixa/shared/widgets/gradient_button.dart';
import 'package:medixa/shared/widgets/status_tag.dart';

class ManageSubscriptionScreen extends StatefulWidget {
  const ManageSubscriptionScreen({super.key});

  @override
  State<ManageSubscriptionScreen> createState() =>
      _ManageSubscriptionScreenState();
}

class _ManageSubscriptionScreenState extends State<ManageSubscriptionScreen> {
  String _selectedId = managedPlans.first.id;

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _save() {
    // TODO: ابعتي الباقة المختارة (_selectedId) للـ API
    _message('تم حفظ إعدادات الاشتراك');
    Navigator.maybePop(context);
  }

  /// "التالي": بيفتح الملف الشخصي ومعاه نافذة تأكيد تسجيل الخروج
  void _next() => Navigator.pushNamed(context, AppRoutes.account,
      arguments: AccountArgs.openLogout);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: DevNextButton.maybe(_next),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'إدارة الاشتراك',
                  subtitle: 'حساب ${AccountData.name} • الباقة السنوية',
                  trailing: StatusTag(
                    text: 'آمن',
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
                    CurrentPlanCard(
                      // TODO: اربطي إدارة وإيقاف التجديد بالـ API
                      onManageRenewal: () => _message('إدارة التجديد قريباً'),
                      onStopRenewal: () => _message(
                          'سيتم إيقاف التجديد التلقائي بعد تأكيدك'),
                    ),
                    const SizedBox(height: 18),
                    const Text('خيارات الباقات',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    const SizedBox(height: 2),
                    const Text('اختر باقتك للترقية أو التبديل',
                        style: TextStyle(
                            fontSize: 12.5, color: AppColors.textGrey)),
                    const SizedBox(height: 10),
                    for (final plan in managedPlans)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: PlanOptionTile(
                          plan: plan,
                          selected: _selectedId == plan.id,
                          onTap: () => setState(() => _selectedId = plan.id),
                        ),
                      ),
                    const SizedBox(height: 4),
                    PaymentMethodCard(
                      // TODO: اربطي تغيير وسيلة الدفع
                      onChange: () => _message('تغيير وسيلة الدفع قريباً'),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: GradientButton(
                  text: 'حفظ إعدادات الاشتراك',
                  icon: Icons.check,
                  fontSize: 17,
                  colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                  onPressed: _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}