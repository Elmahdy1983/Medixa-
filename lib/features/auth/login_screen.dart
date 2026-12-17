import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/validators.dart';
import '../../shared/widgets/auth_toggle.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/phone_field.dart';
import 'widgets/auth_footer_link.dart';
import 'widgets/auth_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    // TODO: اربطي هنا الـ API بتاع تسجيل الدخول
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                    child: AuthHeader(
                        subtitle: 'سجل دخولك أو أنشئ حسابًا جديدًا')),
                AuthToggle(
                  isNewPatient: false,
                  onChanged: (isNew) {
                    if (isNew) {
                      Navigator.pushReplacementNamed(context, AppRoutes.signup);
                    }
                  },
                ),
                const SizedBox(height: 18),
                PhoneField(controller: _phone),
                const SizedBox(height: 12),
                CustomTextField(
                  label: 'كلمة المرور',
                  hint: '••••••••',
                  controller: _password,
                  isPassword: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: 10),
                const Text('هل نسيت كلمة المرور؟',
                    style:
                        TextStyle(fontSize: 14, color: AppColors.textBlack)),
                const SizedBox(height: 28),
                CustomButton(
                    text: 'تسجيل الدخول', fontSize: 18, onPressed: _login),
                const SizedBox(height: 14),
                Center(
                  child: AuthFooterLink(
                    text: 'ليس لديك حساب؟',
                    linkText: 'أنشئ حسابك',
                    onTap: () => Navigator.pushReplacementNamed(
                        context, AppRoutes.signup),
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