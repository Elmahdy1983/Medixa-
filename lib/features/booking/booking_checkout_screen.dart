import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/status_tag.dart';
import 'data/booking_cart.dart';
import 'data/booking_lab_model.dart';
import 'data/payment_options.dart';
import 'widgets/booking_header.dart';
import 'widgets/cost_details_card.dart';
import 'widgets/header_chip.dart';
import 'widgets/lab_summary_card.dart';
import 'widgets/note_banner.dart';
import 'widgets/payment_choice_tile.dart';
import 'widgets/secure_footer.dart';

class BookingCheckoutScreen extends StatelessWidget {
  const BookingCheckoutScreen({super.key});

  /// "تغيير" بيرجع لاختيار المعمل
  void _changeLab(BuildContext context) => Navigator.popUntil(
      context, ModalRoute.withName(AppRoutes.labSelection));

  void _confirm(BuildContext context, BookingCart cart) {
    if (cart.payment == PaymentChoice.online) {
      Navigator.pushNamed(context, AppRoutes.transferPayment);
      return;
    }
    // الدفع عند التنفيذ: بنأكد الحجز علطول
    cart.confirmBooking();
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.bookingTracking,
      (route) => route.settings.name == AppRoutes.home,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = BookingCart.instance;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: cart,
            builder: (context, _) {
              final BookingLab lab = cart.lab ?? bookingLabs.first;
              final online = cart.payment == PaymentChoice.online;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: BookingHeader(
                      title: 'إتمام الدفع',
                      showDot: true,
                      subtitle: 'مراجعة الفحوصات وتأكيد الدفع',
                      trailing: HeaderChip(
                        text: cart.whenText,
                        icon: Icons.calendar_today_outlined,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                      children: [
                        LabSummaryCard(
                          lab: lab,
                          showFasting: cart.needsFasting,
                          onChange: () => _changeLab(context),
                        ),
                        const SizedBox(height: 12),
                        CostDetailsCard(
                          tests: cart.items,
                          visitFee: BookingCart.visitFee,
                          total: cart.total,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: const [
                            Expanded(
                              child: Text('اختر وسيلة الدفع',
                                  style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark)),
                            ),
                            StatusTag(
                              text: 'دفع آمن 100%',
                              icon: Icons.verified_user_outlined,
                              tone: TagTone.success,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        PaymentChoiceTile(
                          selected: online,
                          onTap: () => cart.setPayment(PaymentChoice.online),
                          icon: Icons.credit_card,
                          title: 'إنستا باي أو محفظة إلكترونية',
                          badge: 'موصى به',
                          subtitle:
                              'دفع فوري آمن عبر التطبيق (إنستا باي، فودافون كاش )',
                        ),
                        const SizedBox(height: 10),
                        PaymentChoiceTile(
                          selected: !online,
                          onTap: () => cart.setPayment(PaymentChoice.cash),
                          icon: Icons.payments_outlined,
                          title: 'الدفع عند التنفيذ',
                          subtitle: 'ادفع مباشرة وقت إجراء التحاليل',
                        ),
                        const SizedBox(height: 12),
                        const NoteBanner(
                          icon: Icons.check,
                          title: 'ضمان ميديكسا الطبي:',
                          text:
                              'نتائجك معتمدة دولياً ومراجعة عبر بروتوكولات الذكاء الاصطناعي الطبية.',
                          tone: TagTone.success,
                          iconAtEnd: true,
                          iconStyle: NoteIconStyle.filled,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                    child: Column(
                      children: [
                        GradientButton(
                          text:
                              'تأكيد وإتمام الحجز • ${Formatters.price(cart.total)}',
                          icon: Icons.arrow_forward,
                          fontSize: 17,
                          colors: const [Color(0xFF0A86D6), Color(0xFF2B5FF0)],
                          onPressed: () => _confirm(context, cart),
                        ),
                        const SizedBox(height: 10),
                        const SecureFooter(
                          text:
                              'بياناتك محمية بتشفير AES-256 • تجربة دفع آمنة وواضحة.',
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