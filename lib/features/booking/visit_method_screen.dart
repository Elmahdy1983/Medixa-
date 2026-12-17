import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/status_tag.dart';
import 'data/booking_cart.dart';
import 'data/booking_lab_model.dart';
import 'data/booking_schedule.dart';
import 'widgets/address_card.dart';
import 'widgets/address_edit_dialog.dart';
import 'widgets/booking_header.dart';
import 'widgets/dot_tag.dart';
import 'widgets/note_banner.dart';
import 'widgets/schedule_picker.dart';
import 'widgets/secure_footer.dart';
import 'widgets/visit_option_card.dart';

class VisitMethodScreen extends StatefulWidget {
  const VisitMethodScreen({super.key});

  @override
  State<VisitMethodScreen> createState() => _VisitMethodScreenState();
}

class _VisitMethodScreenState extends State<VisitMethodScreen> {
  final _cart = BookingCart.instance;

  @override
  void initState() {
    super.initState();
    // التصميم بيبدأ بـ "سحب منزلي" مختار (لو المعمل بيدعمه)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final lab = _cart.lab ?? bookingLabs.first;
      if (lab.homeVisit) _cart.setVisitType(VisitType.home);
    });
  }

  Future<void> _editAddress() async {
    final result = await AddressEditDialog.show(context, _cart.address);
    if (result != null && result.isNotEmpty) _cart.setAddress(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: _cart,
            builder: (context, _) {
              final BookingLab lab = _cart.lab ?? bookingLabs.first;
              final isHome = _cart.isHome;
              final feeText = BookingCart.visitFee == 0
                  ? 'مجاناً'
                  : Formatters.price(BookingCart.visitFee);
              final note = _cart.needsFasting
                  ? 'أدوات معقمة بالكامل • تنبيه صيام 8–10 ساعات قبل الفحص'
                  : 'أدوات معقمة بالكامل';
              final action = isHome ? 'حجز السحب المنزلي' : 'حجز الزيارة';

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: BookingHeader(
                      title:
                          isHome ? 'السحب المنزلي والحجز' : 'حجز زيارة الفرع',
                      showDot: true,
                      subtitle:
                          '${lab.singularName} • ${Formatters.testsCount(_cart.count)}',
                      trailing: DotTag(text: feeText),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                      children: [
                        const Text('طريقة إجراء التحليل',
                            style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                        const SizedBox(height: 10),
                        VisitOptionCard(
                          icon: Icons.apartment_outlined,
                          title: 'زيارة فرع المعمل',
                          subtitle:
                              'فرع مدينة ${lab.area} • يبعد ${lab.distanceText} كم',
                          feeText: feeText,
                          selected: !isHome,
                          onTap: () => _cart.setVisitType(VisitType.branch),
                        ),
                        const SizedBox(height: 10),
                        VisitOptionCard(
                          icon: Icons.home_outlined,
                          title: 'سحب منزلي',
                          subtitle: lab.homeVisit
                              ? 'أخصائي سحب معتمد يصلك إلى باب منزلك'
                              : 'غير متاح في هذا المعمل',
                          feeText: feeText,
                          selected: isHome,
                          enabled: lab.homeVisit,
                          onTap: () => _cart.setVisitType(VisitType.home),
                        ),
                        const SizedBox(height: 12),
                        if (isHome) ...[
                          AddressCard(
                            address: _cart.address,
                            note: note,
                            onChange: _editAddress,
                          ),
                          const SizedBox(height: 12),
                        ],
                        SchedulePicker(
                          title: isHome
                              ? 'موعد وصول أخصائي السحب (صباحاً)'
                              : 'موعد الزيارة (صباحاً)',
                          days: upcomingBookingDays(count: 30),
                          selectedDay: _cart.day,
                          slots: collectionTimeSlots,
                          selectedSlot: _cart.slot,
                          onDayChanged: _cart.setDay,
                          onSlotChanged: _cart.setSlot,
                        ),
                        if (isHome) ...[
                          const SizedBox(height: 12),
                          const NoteBanner(
                            icon: Icons.shield_outlined,
                            text:
                                'كادر تمريضي معتمد، ومجهز بحقائب نقل عينات مبردة بدرجة حرارة محكمة لضمان دقة نتائج التحليل.',
                            tone: TagTone.info,
                            iconAtEnd: true,
                            iconStyle: NoteIconStyle.boxed,
                          ),
                        ],
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                    child: Column(
                      children: [
                        GradientButton(
                          text:
                              'تأكيد $action • ${Formatters.price(_cart.total)}',
                          icon: Icons.arrow_forward,
                          fontSize: 17,
                          colors: const [Color(0xFF0A86D6), Color(0xFF2B5FF0)],
                          onPressed: () => Navigator.pushNamed(
                              context, AppRoutes.bookingCheckout),
                        ),
                        const SizedBox(height: 10),
                        const SecureFooter(
                          text:
                              'الدفع عند وصول الأخصائي أو إلكترونياً • بياناتك مشفرة ومحمية.',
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