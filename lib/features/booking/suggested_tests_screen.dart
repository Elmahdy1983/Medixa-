import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gradients.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/dashed_border.dart';
import '../../shared/widgets/gradient_button.dart';
import 'data/booking_cart.dart';
import 'data/test_model.dart';
import 'widgets/booking_header.dart';
import 'widgets/header_chip.dart';
import 'widgets/suggested_test_card.dart';

class SuggestedTestsScreen extends StatelessWidget {
  const SuggestedTestsScreen({super.key});

  void _continue(BuildContext context) {
    if (BookingCart.instance.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('أضف تحليلاً واحداً على الأقل للمتابعة')));
      return;
    }
    Navigator.pushNamed(context, AppRoutes.labSelection);
  }

  String _note(int n) {
    if (n == 1) return 'تحليل واحد مقترح من المحادثة';
    if (n == 2) return 'تحليلان مقترحان من المحادثة';
    return '$n تحاليل مقترحة من المحادثة';
  }

  @override
  Widget build(BuildContext context) {
    final cart = BookingCart.instance;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: cart,
            builder: (context, _) => Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: BookingHeader(
                    title: 'التحاليل المقترحة',
                    subtitle: 'بناءً على محادثة الأعراض',
                    trailing: HeaderChip(
                      text: 'إضافة الكل',
                      icon: Icons.check,
                      tinted: true,
                      onTap: () => cart.addAll(suggestedTests),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                    children: [
                      const _InfoBanner(),
                      const SizedBox(height: 18),
                      _SectionHeader(count: suggestedTests.length),
                      const SizedBox(height: 12),
                      for (final test in suggestedTests)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SuggestedTestCard(
                            test: test,
                            added: cart.contains(test),
                            onToggle: () => cart.toggle(test),
                          ),
                        ),
                      const SizedBox(height: 2),
                      const _CertifiedNote(),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.chat_bubble_outline,
                              size: 14, color: AppColors.textGrey),
                          const SizedBox(width: 6),
                          Text(_note(suggestedTests.length),
                              style: const TextStyle(
                                  fontSize: 13, color: AppColors.textGrey)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      GradientButton(
                        text: 'اختيار المعمل المناسب',
                        icon: Icons.arrow_back,
                        colors: AppGradients.action,
                        fontSize: 17,
                        onPressed: () => _continue(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner();

  static const _blue = Color(0xFF1D4ED8);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE6EFFF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFC9DBF7)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Expanded(
            child: Text(
              'تحاليل استرشادية للمناقشة مع الطبيب؛ لا يُعد هذا الترشيح تشخيصاً طبياً نهائياً.',
              style: TextStyle(fontSize: 13, height: 1.7, color: _blue),
            ),
          ),
          SizedBox(width: 8),
          Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.info_outline, size: 18, color: _blue),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final int count;
  const _SectionHeader({required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text('الفحوصات الموصى بها',
            style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
        const SizedBox(width: 8),
        CircleAvatar(
          radius: 11,
          backgroundColor: const Color(0xFFE6EEFF),
          child: Text('$count',
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent)),
        ),
        const Spacer(),
        const Text('مستخرجة تلقائياً',
            style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
      ],
    );
  }
}

class _CertifiedNote extends StatelessWidget {
  const _CertifiedNote();

  @override
  Widget build(BuildContext context) {
    return DashedBorder(
      color: const Color(0xFFC9D6EC),
      radius: 16,
      strokeWidth: 1.2,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(Icons.verified_user_outlined,
                  size: 19, color: AppColors.success),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('معتمدة معملياً',
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark)),
                  SizedBox(height: 2),
                  Text('يمكنك إجراء التحاليل في أي معمل معتمد بخصم ميديكسا.',
                      style: TextStyle(
                          fontSize: 12,
                          height: 1.6,
                          color: AppColors.textGrey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}