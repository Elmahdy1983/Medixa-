import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/link_launcher.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/gradient_button.dart';
import '../booking/data/payment_options.dart';
import '../booking/widgets/receipt_upload_box.dart';
import 'data/plan_model.dart';
import 'widgets/checkout_header.dart';
import 'widgets/checkout_plan_card.dart';
import 'widgets/payment_option_card.dart';
import 'widgets/transfer_boxes.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _picker = ImagePicker();
  TransferMethod _method = TransferMethod.instapay;
  XFile? _receipt;

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _copy(String text, String doneMessage) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    _message(doneMessage);
  }

  Future<void> _openLink() async {
    final ok = await LinkLauncher.open(PaymentAccounts.instapayLink);
    if (!mounted) return;
    if (!ok) _message('تعذر فتح الرابط، انسخه وافتحه يدوياً');
  }

  Future<void> _pickReceipt() async {
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (file != null && mounted) setState(() => _receipt = file);
    } catch (_) {
      if (mounted) _message('تعذر اختيار الصورة');
    }
  }

  void _confirm(PlanModel plan) {
    // في وضع التطوير بنسمح بالمتابعة من غير إيصال عشان التجربة
    if (_receipt == null && !kDebugMode) {
      _message('ارفع صورة التحويل أولاً');
      return;
    }
    // TODO: ارفعي الإيصال وفعّلي الاشتراك عن طريق الـ API
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.success,
      (route) => route.settings.name == AppRoutes.home,
      arguments: plan,
    );
  }

  @override
  Widget build(BuildContext context) {
    final plan = ModalRoute.of(context)?.settings.arguments as PlanModel? ??
        subscriptionPlans.first;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: CheckoutHeader(title: 'إتمام الاشتراك'),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  children: [
                    CheckoutPlanCard(plan: plan),
                    const SizedBox(height: 18),
                    const _SectionTitle(),
                    const SizedBox(height: 10),
                    PaymentOptionCard(
                      selected: _method == TransferMethod.instapay,
                      onTap: () =>
                          setState(() => _method = TransferMethod.instapay),
                      title: 'إنستا باي (InstaPay)',
                      badges: const [
                        PaymentBadge(
                            text: 'رابط دفع فوري',
                            style: PaymentBadgeStyle.solidBlue),
                        PaymentBadge(
                            text: 'الأسرع اعتماداً',
                            style: PaymentBadgeStyle.green),
                      ],
                      details: InstapayBox(
                        link: PaymentAccounts.instapayDisplay,
                        amountText: plan.priceText,
                        onCopy: () => _copy(
                            PaymentAccounts.instapayLink, 'تم نسخ الرابط'),
                        onOpen: _openLink,
                      ),
                    ),
                    const SizedBox(height: 12),
                    PaymentOptionCard(
                      selected: _method == TransferMethod.vodafone,
                      onTap: () =>
                          setState(() => _method = TransferMethod.vodafone),
                      title: 'فودافون كاش (Vodafone Cash)',
                      badges: const [
                        PaymentBadge(
                            text: 'رقم المحفظة',
                            style: PaymentBadgeStyle.grey),
                        PaymentBadge(
                            text: 'محفظة إلكترونية',
                            style: PaymentBadgeStyle.red),
                      ],
                      details: VodafoneBox(
                        maskedNumber: Formatters.maskPhone(
                            PaymentAccounts.vodafoneNumber),
                        onCopy: () => _copy(
                            PaymentAccounts.vodafoneNumber, 'تم نسخ الرقم'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ReceiptUploadBox(file: _receipt, onPick: _pickReceipt),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'تأكيد الدفع وتفعيل الاشتراك • ${plan.priceText}',
                      icon: Icons.lock_outline,
                      iconFirst: true,
                      fontSize: 16,
                      onPressed: () => _confirm(plan),
                    ),
                    const SizedBox(height: 10),
                    const _FooterNote(),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'اختر وسيلة الدفع ',
                style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark),
              ),
              TextSpan(
                text: '(خياران فقط)',
                style: TextStyle(fontSize: 13, color: AppColors.textGrey),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FooterNote extends StatelessWidget {
  const _FooterNote();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.verified_user, size: 14, color: AppColors.success),
        SizedBox(width: 5),
        Flexible(
          child: Text('دفع مشفر بالكامل • 256-bit SSL • ضمان استرداد 14 يوماً',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
        ),
      ],
    );
  }
}