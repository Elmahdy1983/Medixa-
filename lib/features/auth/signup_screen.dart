import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/validators.dart';
import '../../shared/widgets/app_checkbox.dart';
import '../../shared/widgets/auth_toggle.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/phone_field.dart';
import 'widgets/auth_footer_link.dart';
import 'widgets/auth_header.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _agreed = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _sendCode() {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('يجب الموافقة على الشروط والأحكام')));
      return;
    }
    Navigator.pushNamed(context, AppRoutes.otp, arguments: _phone.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 36, 24, 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                    child: AuthHeader(subtitle: 'أنشئ حساباً جديداً')),
                AuthToggle(
                  isNewPatient: true,
                  onChanged: (isNew) {
                    if (!isNew) {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    }
                  },
                ),
                const SizedBox(height: 24),
                CustomTextField(
                    label: 'الاسم الكامل',
                    hint: 'الاسم ثلاثي',
                    controller: _name,
                    validator: Validators.name),
                const SizedBox(height: 16),
                PhoneField(controller: _phone),
                const SizedBox(height: 16),
                CustomTextField(
                    label: 'كلمة المرور',
                    hint: '••••••••',
                    controller: _password,
                    isPassword: true,
                    validator: Validators.password),
                const SizedBox(height: 16),
                CustomTextField(
                    label: 'تأكيد كلمة المرور',
                    hint: '••••••••',
                    controller: _confirm,
                    isPassword: true,
                    validator:
                        Validators.confirmPassword(() => _password.text)),
                const SizedBox(height: 16),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _agreed = !_agreed),
                  child: Row(
                    children: [
                      AppCheckbox(checked: _agreed),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text.rich(
                          TextSpan(
                            style: TextStyle(
                                fontSize: 13, color: AppColors.textBlack),
                            children: [
                              TextSpan(text: 'أوافق على '),
                              TextSpan(
                                text: 'الشروط والأحكام و سياسة الخصوصية',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 34),
                CustomButton(
                  text: 'إرسال كود التحقق',
                  height: 52,
                  fontSize: 18,
                  glow: true,
                  onPressed: _sendCode,
                ),
                const SizedBox(height: 18),
                Center(
                  child: AuthFooterLink(
                    text: 'لديك حساب بالفعل؟',
                    linkText: 'سجّل دخولك',
                    onTap: () => Navigator.pushReplacementNamed(
                        context, AppRoutes.login),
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