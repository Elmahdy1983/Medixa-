import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/gradient_button.dart';
import 'data/plan_model.dart';
import 'widgets/activated_features_row.dart';
import 'widgets/activated_package_card.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  void _goHome(BuildContext context) => Navigator.pushNamedAndRemoveUntil(
      context, AppRoutes.home, (_) => false);

  @override
  Widget build(BuildContext context) {
    final plan = ModalRoute.of(context)?.settings.arguments as PlanModel? ??
        subscriptionPlans.first;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Column(
                    children: [
                      const _StatusChip(),
                      const SizedBox(height: 22),
                      const _SuccessBadge(),
                      const SizedBox(height: 18),
                      const Text('تم تفعيل اشتراكك بنجاح!',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark)),
                      const SizedBox(height: 8),
                      const Text(
                          'أهلاً بك في المساعد الذكي؛ يمكنك الآن تحليل الأعراض وتفسير نتائج التحاليل بلا حدود.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 14,
                              height: 1.7,
                              color: Color(0xFF3D4966))),
                      const SizedBox(height: 22),
                      ActivatedPackageCard(plan: plan),
                      const SizedBox(height: 16),
                      const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text('المزايا المفعلة في باقتك:',
                            style: TextStyle(
                                fontSize: 13, color: AppColors.textGrey)),
                      ),
                      const SizedBox(height: 10),
                      const ActivatedFeaturesRow(),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'ابدأ فحص الأعراض الآن',
                      fontSize: 17,
                      colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.disclaimer),
                    ),
                    const SizedBox(height: 12),
                    CustomButton(
                      text: 'الانتقال إلى الشاشة الرئيسية',
                      outlined: true,
                      color: AppColors.accent,
                      height: 54,
                      fontSize: 17,
                      onPressed: () => _goHome(context),
                    ),
                    const SizedBox(height: 12),
                    const _ReceiptNote(),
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

class _StatusChip extends StatelessWidget {
  const _StatusChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD5E3F8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.verified_user_outlined,
              size: 14, color: AppColors.accent),
          SizedBox(width: 8),
          Text('النسخة الطبية المتقدمة مفعّلة',
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          SizedBox(width: 8),
          Icon(Icons.circle, size: 7, color: AppColors.success),
        ],
      ),
    );
  }
}

class _SuccessBadge extends StatelessWidget {
  const _SuccessBadge();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.success.withOpacity(.05),
                  AppColors.success.withOpacity(.2),
                ],
              ),
              border: Border.all(color: AppColors.success.withOpacity(.3)),
            ),
          ),
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                  color: AppColors.success.withOpacity(.45), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: AppColors.success.withOpacity(.3),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.check_rounded,
                size: 42, color: AppColors.success),
          ),
          const Positioned(
            top: 4,
            right: 8,
            child: Icon(Icons.auto_awesome, size: 20, color: AppColors.accent),
          ),
          const Positioned(
            bottom: 10,
            left: 4,
            child: Icon(Icons.auto_awesome, size: 13, color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}

class _ReceiptNote extends StatelessWidget {
  const _ReceiptNote();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.mark_email_read_outlined,
            size: 14, color: AppColors.textGrey),
        SizedBox(width: 5),
        Flexible(
          child: Text('تم إرسال إيصال الاشتراك وتفاصيل الباقة إلى حسابك.',
              style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
        ),
      ],
    );
  }
}