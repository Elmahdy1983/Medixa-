import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gradients.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/circle_icon_button.dart';
import '../../shared/widgets/gradient_button.dart';
import 'data/booking_cart.dart';
import 'data/test_model.dart';
import 'widgets/booking_header.dart';
import 'widgets/cart_item_card.dart';
import 'widgets/header_chip.dart';
import 'widgets/instructions_card.dart';
import 'widgets/price_summary_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void _continue(BuildContext context) =>
      Navigator.pushNamed(context, AppRoutes.visitMethod);

  void _soon(BuildContext context) {
    // TODO: اربطي صفحة الحساب
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('هذه الصفحة قريباً')));
  }

  /// التحاليل اللي محتاجة صيام بتظهر الأول (ترتيبها الأصلي محفوظ)
  List<TestModel> _ordered(List<TestModel> items) => [
        ...items.where((t) => t.fastingNote != null),
        ...items.where((t) => t.fastingNote == null),
      ];

  @override
  Widget build(BuildContext context) {
    final cart = BookingCart.instance;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: cart,
            builder: (context, _) {
              // التصميم بيكتب "معمل المختبر" مش "معامل المختبر"
              final labName =
                  (cart.lab?.name ?? 'المعمل').replaceFirst('معامل', 'معمل');

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: BookingHeader(
                      title: 'سلة التحاليل',
                      subtitle: 'مراجعة الفحوصات والتعليمات الطبية',
                      trailing: CircleIconButton(
                        icon: Icons.person_outline,
                        onTap: () => _soon(context),
                      ),
                    ),
                  ),
                  Expanded(
                    child: cart.isEmpty
                        ? const _EmptyCart()
                        : ListView(
                            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                            children: [
                              _StatusRow(count: cart.count),
                              const SizedBox(height: 12),
                              for (final test in _ordered(cart.items))
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: CartItemCard(
                                    test: test,
                                    labName: labName,
                                    onRemove: () => cart.remove(test),
                                  ),
                                ),
                              InstructionsCard(showFasting: cart.needsFasting),
                              const SizedBox(height: 12),
                              PriceSummaryCard(
                                count: cart.count,
                                subtotal: cart.subtotal,
                                visitFee: BookingCart.visitFee,
                                total: cart.total,
                              ),
                            ],
                          ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                    child: Column(
                      children: [
                        GradientButton(
                          text: 'متابعة لاختيار طريقة السحب',
                          icon: Icons.arrow_back,
                          colors: AppGradients.action,
                          fontSize: 17,
                          onPressed:
                              cart.isEmpty ? null : () => _continue(context),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.verified_user_outlined,
                                size: 14, color: AppColors.success),
                            SizedBox(width: 4),
                            Text(
                                'توجيه طبي منظم ومطابق لمعايير السلامة المعتمدة.',
                                style: TextStyle(
                                    fontSize: 12, color: AppColors.textGrey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final int count;
  const _StatusRow({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          const Text('الحالة: جاهز للمتابعة',
              style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const Spacer(),
          HeaderChip(
            text: Formatters.testsCount(count),
            icon: Icons.shopping_bag_outlined,
            tinted: true,
          ),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.shopping_bag_outlined,
              size: 48, color: AppColors.textGrey),
          SizedBox(height: 10),
          Text('السلة فارغة',
              style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          SizedBox(height: 4),
          Text('أضف تحاليل من صفحة المعمل',
              style: TextStyle(fontSize: 13, color: AppColors.textGrey)),
        ],
      ),
    );
  }
}