import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/dev_next_button.dart';
import '../../shared/widgets/status_tag.dart';
import '../home/widgets/home_bottom_bar.dart';
import 'data/booking_cart.dart';
import 'data/booking_lab_model.dart';
import 'data/payment_options.dart';
import 'data/specialist_model.dart';
import 'data/tracking_step_model.dart';
import 'widgets/booking_header.dart';
import 'widgets/booking_summary_card.dart';
import 'widgets/dot_tag.dart';
import 'widgets/specialist_card.dart';
import 'widgets/tracking_timeline.dart';

class BookingTrackingScreen extends StatelessWidget {
  const BookingTrackingScreen({super.key});

  void _soon(BuildContext context) {
    // TODO: اربطي الاتصال والمحادثة مع الأخصائي
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('هذه الخدمة قريباً')));
  }

  void _goHome(BuildContext context) => Navigator.pushNamedAndRemoveUntil(
      context, AppRoutes.home, (_) => false);

  void _openAssistant(BuildContext context) =>
      Navigator.pushNamed(context, AppRoutes.disclaimer);

  void _openResults(BuildContext context) =>
      Navigator.pushNamed(context, AppRoutes.resultsReady);

  /// "التالي": أول ضغطة بتعتمد النتائج (الشاشة 1)، والتانية بتفتح النتائج
  void _next(BuildContext context, BookingCart cart) {
    if (cart.resultsReady) {
      _openResults(context);
    } else {
      cart.markResultsReady();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = BookingCart.instance;

    return Scaffold(
      floatingActionButton:
          DevNextButton.maybe(() => _next(context, cart), show: true),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: cart,
            builder: (context, _) {
              final BookingLab lab = cart.lab ?? bookingLabs.first;
              final isHome = cart.isHome;
              final steps = buildTrackingSteps(cart);

              final names =
                  cart.items.map((t) => t.trackingTitle).join(' + ');
              final details =
                  cart.needsFasting ? '$names • صيام 8–10 س' : names;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: BookingHeader(
                      title: 'تأكيد الحجز ومتابعة المسار',
                      subtitleWidget: Text.rich(
                        TextSpan(
                          style: const TextStyle(
                              fontSize: 13, color: AppColors.textGrey),
                          children: [
                            TextSpan(
                              text: '#${cart.bookingId ?? '—'}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.accent),
                            ),
                            TextSpan(
                                text:
                                    ' • ${isHome ? 'سحب منزلي معتمد' : 'زيارة فرع معتمدة'}'),
                          ],
                        ),
                      ),
                      trailing: const DotTag(
                        text: 'مؤكد',
                        tone: TagTone.success,
                        trailingIcon: Icons.check,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                      children: [
                        BookingSummaryCard(
                          title: isHome
                              ? 'تم تأكيد حجز السحب المنزلي'
                              : 'تم تأكيد حجز الزيارة',
                          subtitle:
                              '${lab.name} • ${Formatters.dayFull(cart.day)}، ${cart.slot}',
                          priceText: Formatters.price(cart.total),
                          feeText: BookingCart.visitFee == 0
                              ? 'مجاني الخدمة'
                              : 'شامل رسوم الخدمة',
                          details: details,
                          paymentLabel: cart.payment == PaymentChoice.online
                              ? 'دفع إلكتروني'
                              : 'الدفع عند التنفيذ',
                        ),
                        const SizedBox(height: 12),
                        SpecialistCard(
                          specialist: assignedSpecialist,
                          onCall: () => _soon(context),
                          onChat: () => _soon(context),
                        ),
                        const SizedBox(height: 12),
                        TrackingTimeline(
                          steps: steps,
                          onDownload: () => _openResults(context),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: HomeBottomBar(
                        currentIndex: 1,
                        // الرئيسية على اليمين والتحاليل على الشمال
                        reversed: false,
                        onTap: (i) {
                          if (i == 0) {
                            _goHome(context);
                          } else {
                            Navigator.pushNamed(
                                context, AppRoutes.resultsArchive);
                          }
                        },
                        onAssistant: () => _openAssistant(context),
                      ),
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