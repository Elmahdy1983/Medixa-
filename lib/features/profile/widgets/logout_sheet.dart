import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_routes.dart';
import '../../../shared/widgets/emergency_footer.dart';
import '../data/account_data.dart';

/// نافذة تأكيد تسجيل الخروج (Bottom Sheet)
class LogoutSheet extends StatelessWidget {
  const LogoutSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const LogoutSheet(),
    );
  }

  void _logout(BuildContext context) {
    final navigator = Navigator.of(context);
    // TODO: امسحي بيانات الجلسة قبل الخروج
    navigator.pop();
    navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD5DCE8),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE6E9),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.logout,
                        size: 22, color: AppColors.danger),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('تأكيد تسجيل الخروج',
                            style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDark)),
                        SizedBox(height: 2),
                        Text('حساب ${AccountData.name} • ${AccountData.fileNumber}',
                            style: TextStyle(
                                fontSize: 13, color: AppColors.textGrey)),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F4F9),
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.close,
                          size: 18, color: AppColors.textDark),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF2FF),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFBCD2F7)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      children: [
                        Icon(Icons.shield, size: 18, color: AppColors.accent),
                        SizedBox(width: 8),
                        Text('بياناتك واشتراكك في أمان',
                            style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                      ],
                    ),
                    SizedBox(height: 10),
                    _Bullet(
                        'تظل تقاريرك السابقة وأرشيف النتائج محفوظين ومحميين بتشفير AES-256.'),
                    SizedBox(height: 6),
                    _Bullet(
                        'يستمر اشتراك المساعد الذكي كما هو ويمكنك تسجيل الدخول مرة أخرى في أي وقت.'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: double.infinity,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withOpacity(.35),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Text('البقاء مسجلاً للدخول',
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => _logout(context),
                child: Container(
                  width: double.infinity,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.dangerLight,
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: AppColors.danger.withOpacity(.35)),
                  ),
                  child: const Text('تأكيد تسجيل الخروج',
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.danger)),
                ),
              ),
              const SizedBox(height: 12),
              const EmergencyFooter(
                icon: Icons.lock,
                iconColor: AppColors.success,
                trailingDot: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 9),
          child: Icon(Icons.circle, size: 5, color: AppColors.accent),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text,
              style: const TextStyle(
                  fontSize: 13, height: 1.7, color: Color(0xFF4A5670))),
        ),
      ],
    );
  }
}