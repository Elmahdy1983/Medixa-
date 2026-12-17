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
import '../../shared/widgets/status_tag.dart';
import '../subscription/widgets/payment_option_card.dart';
import '../subscription/widgets/transfer_boxes.dart';
import 'data/booking_cart.dart';
import 'data/booking_lab_model.dart';
import 'data/payment_options.dart';
import 'widgets/booking_header.dart';
import 'widgets/header_chip.dart';
import 'widgets/order_summary_card.dart';
import 'widgets/receipt_upload_box.dart';
import 'widgets/secure_footer.dart';

class TransferPaymentScreen extends StatefulWidget {
  const TransferPaymentScreen({super.key});

  @override
  State<TransferPaymentScreen> createState() => _TransferPaymentScreenState();
}

class _TransferPaymentScreenState extends State<TransferPaymentScreen> {
  final _cart = BookingCart.instance;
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

  void _confirm() {
    // في وضع التطوير بنسمح بالمتابعة من غير إيصال عشان التجربة
    if (_receipt == null && !kDebugMode) {
      _message('ارفع صورة التحويل أولاً');
      return;
    }
    // TODO: ارفعي الإيصال وأكدي الدفع عن طريق الـ API
    _cart.confirmBooking();
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.bookingTracking,
      (route) => route.settings.name == AppRoutes.home,
    );
  }

  @override
  Widget build(BuildContext context) {
    final BookingLab lab = _cart.lab ?? bookingLabs.first;
    final priceText = Formatters.price(_cart.total);

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'خيارات الدفع',
                  subtitle: '${lab.singularName} • ${_cart.whenText}',
                  trailing: HeaderChip(text: priceText),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  children: [
                    OrderSummaryCard(tests: _cart.items, priceText: priceText),
                    const SizedBox(height: 16),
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
                        amountText: priceText,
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
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'تأكيد الدفع • $priceText',
                      fontSize: 17,
                      colors: const [Color(0xFF0A86D6), Color(0xFF2B5FF0)],
                      onPressed: _confirm,
                    ),
                    const SizedBox(height: 10),
                    const SecureFooter(
                      icon: Icons.verified_user,
                      text:
                          'بياناتك محمية بتشفير AES-256 • لا يتم خصم أي رسوم إضافية.',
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Text('اختر وسيلة الدفع',
              style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
        ),
        const StatusTag(
          text: 'دفع إلكتروني آمن 100%',
          icon: Icons.verified_user_outlined,
          tone: TagTone.success,
        ),
      ],
    );
  }
}