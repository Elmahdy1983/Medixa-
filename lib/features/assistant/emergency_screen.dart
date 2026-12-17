import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/circle_icon_button.dart';
import '../../shared/widgets/gradient_button.dart';

/// درجات الأحمر في شاشة الطوارئ (أغمق وأوضح من الأحمر العام للتطبيق)
class _Reds {
  const _Reds._();

  static const main = Color(0xFFD62839);
  static const dark = Color(0xFFB3202E);
  static const soft = Color(0xFFFFE3E6);
  static const gradient = [Color(0xFFE63946), Color(0xFFC1121F)];
}

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  static const _emergencyNumber = '123';

  Future<void> _callAmbulance(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    var ok = false;
    try {
      ok = await launchUrl(Uri(scheme: 'tel', path: _emergencyNumber));
    } catch (_) {
      ok = false;
    }
    if (!ok) {
      messenger.showSnackBar(const SnackBar(
          content: Text('تعذر إجراء المكالمة، اتصل بالرقم 123 يدوياً')));
    }
  }

  void _goHome(BuildContext context) => Navigator.pushNamedAndRemoveUntil(
      context, AppRoutes.home, (_) => false);

  /// للتجربة فقط (بيظهر في وضع التطوير بس)
  void _skipToBooking(BuildContext context) =>
      Navigator.pushNamed(context, AppRoutes.suggestedTests);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const _CriticalChip(),
                    CircleIconButton(
                      icon: Icons.close,
                      size: 38,
                      onTap: () => Navigator.maybePop(context),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                  child: Column(
                    children: const [
                      _BellBadge(),
                      SizedBox(height: 12),
                      Text('تنبيه طارئ!',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: _Reds.main)),
                      SizedBox(height: 4),
                      Text('تم رصد أعراض قد تستوجب تدخلاً طبياً عاجلاً',
                          style: TextStyle(
                              fontSize: 13, color: AppColors.textGrey)),
                      SizedBox(height: 18),
                      _AlertCard(),
                      SizedBox(height: 14),
                      _SafetyCard(),
                      SizedBox(height: 14),
                      _ContactCard(),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'اتصال بالإسعاف الآن (123)',
                      icon: Icons.call,
                      iconFirst: true,
                      colors: _Reds.gradient,
                      fontSize: 17,
                      onPressed: () => _callAmbulance(context),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => _goHome(context),
                      child: Container(
                        width: double.infinity,
                        height: 46,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.white.withOpacity(.7),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: const Text('العودة إلى الشاشة الرئيسية',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                        'أداة التوجيه الاسترشادي لا تُغني عن التواصل المباشر مع الإسعاف والطوارئ الطبية.',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 11, color: AppColors.textGrey)),
                    if (kDebugMode)
                      GestureDetector(
                        onTap: () => _skipToBooking(context),
                        child: const Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: Text('تخطي للتجربة (وضع التطوير فقط)',
                              style: TextStyle(
                                  fontSize: 11, color: AppColors.textGrey)),
                        ),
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

class _CriticalChip extends StatelessWidget {
  const _CriticalChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _Reds.soft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _Reds.main.withOpacity(.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.circle, size: 7, color: _Reds.main),
          SizedBox(width: 6),
          Text('حالة طبية حرجة',
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: _Reds.main)),
          SizedBox(width: 6),
          Icon(Icons.warning_amber_rounded, size: 14, color: _Reds.main),
        ],
      ),
    );
  }
}

class _BellBadge extends StatelessWidget {
  const _BellBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        color: _Reds.main.withOpacity(.12),
        shape: BoxShape.circle,
        border: Border.all(color: _Reds.main.withOpacity(.3)),
      ),
      child: Center(
        child: Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            border: Border.all(color: _Reds.main.withOpacity(.35)),
            boxShadow: [
              BoxShadow(
                color: _Reds.main.withOpacity(.25),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Icon(Icons.notifications_none,
              size: 32, color: _Reds.main),
        ),
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [Color(0xFFFFD6DB), Color(0xFFFFF0F1)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _Reds.main.withOpacity(.55), width: 1.2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _Reds.main,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(Icons.warning_rounded,
                size: 22, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'بناءً على الأعراض التي ذكرتها، قد تكون هذه حالة طارئة تتطلب تقييماً طبياً فورياً. يُرجى التوجه لأقرب مستشفى طوارئ أو طلب الإسعاف فوراً.',
              style: TextStyle(
                  fontSize: 14,
                  height: 1.7,
                  fontWeight: FontWeight.bold,
                  color: _Reds.dark),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tip {
  final String bold;
  final String rest;
  const _Tip(this.bold, this.rest);
}

class _SafetyCard extends StatelessWidget {
  const _SafetyCard();

  static const _tips = [
    _Tip('لا تنتظر', ' زوال الأعراض تلقائياً دون فحص طبي.'),
    _Tip('تجنّب القيادة بنفسك', ' واطلب من مرافق أو مسعف نقلك.'),
    _Tip('ابق في مكان آمن', ' وحدّد موقعك الجغرافي لتسهيل الوصول.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.shield_outlined, size: 18, color: AppColors.accent),
              SizedBox(width: 8),
              Text('إرشادات السلامة الفورية:',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
            ],
          ),
          const Divider(height: 20, color: Color(0xFFE8EEF8)),
          for (final tip in _tips)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Icon(Icons.circle, size: 5, color: _Reds.main),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.7,
                            color: AppColors.textGrey),
                        children: [
                          TextSpan(
                              text: tip.bold,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark)),
                          TextSpan(text: tip.rest),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _ContactRow(
            iconBackground: _Reds.soft,
            icon: Icons.phone_in_talk_outlined,
            iconColor: _Reds.main,
            title: 'رقم الإسعاف والطوارئ',
            subtitle: const Text('خط مباشر مجاني على مدار 24 ساعة',
                style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
              decoration: BoxDecoration(
                color: _Reds.main,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: _Reds.main.withOpacity(.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text('123',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
            ),
          ),
          const Divider(height: 24, color: Color(0xFFE8EEF8)),
          _ContactRow(
            iconBackground: const Color(0xFFE6EEFF),
            icon: Icons.local_hospital_outlined,
            iconColor: AppColors.accent,
            title: 'أقرب مستشفى طوارئ',
            // TODO: احسبي المدة من موقع المستخدم الحقيقي
            subtitle: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.location_on_outlined,
                    size: 13, color: AppColors.accent),
                SizedBox(width: 3),
                Flexible(
                  child: Text('يتم تحديد الأقرب لموقعك تلقائياً',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.accent)),
                ),
              ],
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F4F9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text('~ 5 دقائق',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF55627C))),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final Color iconBackground;
  final IconData icon;
  final Color iconColor;
  final String title;
  final Widget subtitle;
  final Widget trailing;

  const _ContactRow({
    required this.iconBackground,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: iconBackground,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              const SizedBox(height: 3),
              subtitle,
            ],
          ),
        ),
        const SizedBox(width: 8),
        trailing,
      ],
    );
  }
}