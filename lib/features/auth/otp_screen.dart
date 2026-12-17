import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/otp_field.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _seconds = 60;
  static const _lightBlue = Color(0xFF8DB8FF);

  int _left = _seconds;
  String _code = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _left = _seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left == 0) {
        t.cancel();
      } else {
        setState(() => _left--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _time =>
      '${(_left ~/ 60).toString().padLeft(2, '0')}:${(_left % 60).toString().padLeft(2, '0')}';

  void _confirm() {
    if (_code.length < 6) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('اكتب الكود كامل')));
      return;
    }
    // TODO: تحققي من الكود من الـ API
    Navigator.pushNamed(context, AppRoutes.terms);
  }

  @override
  Widget build(BuildContext context) {
    final phone = ModalRoute.of(context)?.settings.arguments as String? ??
        '01XX XXX XXXX';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_forward,
                    size: 26, color: AppColors.textBlack),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 22, 18, 22),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(16)),
                      child: const Icon(Icons.mark_email_unread_outlined,
                          size: 32, color: AppColors.primary),
                    ),
                    const SizedBox(height: 18),
                    const Text('تأكيد رقم الموبايل',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Text(
                        'تم إرسال كود التحقق المكون من 6 أرقام إلى رقم هاتفك',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            height: 1.6)),
                    const SizedBox(height: 6),
                    Text(phone,
                        textDirection: TextDirection.ltr,
                        style: const TextStyle(
                            color: _lightBlue,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 26),
                    OtpField(onChanged: (v) => _code = v),
                    const SizedBox(height: 24),
                    Text.rich(
                      TextSpan(
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 14),
                        children: [
                          const TextSpan(text: 'إعادة الإرسال خلال  '),
                          TextSpan(
                            text: _time,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    GestureDetector(
                      onTap: _left == 0 ? _startTimer : null,
                      child: Text('إعادة إرسال الكود',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: _left == 0 ? _lightBlue : Colors.white38)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              CustomButton(
                text: 'تأكيد',
                onPressed: _confirm,
                outlined: true,
                height: 56,
                fontSize: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}