import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/circle_icon_button.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/small_chip.dart';
import 'widgets/disclaimer_card.dart';

class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  void _agree(BuildContext context) =>
      Navigator.pushNamed(context, AppRoutes.bodySelection);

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
                    const SmallChip(
                      text: 'معايير السلامة السريرية',
                      icon: Icons.verified_user_outlined,
                    ),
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
                    children: [
                      const _ShieldBadge(),
                      const SizedBox(height: 14),
                      const Text('إخلاء مسؤولية طبية',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark)),
                      const SizedBox(height: 6),
                      const Text(
                          'يرجى قراءة التنبيهات التالية بعناية قبل بدء استخدام المساعد الذكي',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13, color: AppColors.textGrey)),
                      const SizedBox(height: 18),
                      DisclaimerCard(
                        icon: Icons.info_outline,
                        iconColor: Colors.white,
                        iconBackground: AppColors.accent,
                        title: 'تنبيه هام ومباشر',
                        body:
                            'يقدم المساعد الذكي ترشيحات استرشادية للتحاليل الطبية بناءً على الأعراض والبيانات المدخلة، ولا يُعد تشخيصاً طبياً أو بديلاً عن استشارة الطبيب المختص أو الممارس الصحي المرخص.',
                        borderColor: AppColors.accent.withOpacity(.35),
                        elevated: true,
                      ),
                      const SizedBox(height: 12),
                      const DisclaimerCard(
                        icon: Icons.description_outlined,
                        iconColor: Color(0xFF55627C),
                        iconBackground: Color(0xFFEEF1F6),
                        title: 'طبيعة التوجيه وقراءة النتائج',
                        body:
                            'المقترحات والقراءات التوضيحية للمؤشرات المخبرية مخصصة لأغراض استرشادية وتعليمية فقط، ولا تُلزم باتخاذ قرارات علاجية أو تعديل جرعات دوائية دون مراجعة طبيب.',
                      ),
                      const SizedBox(height: 12),
                      DisclaimerCard(
                        icon: Icons.warning_amber_rounded,
                        iconColor: Colors.white,
                        iconBackground: AppColors.danger,
                        title: 'في الحالات الطارئة',
                        titleColor: AppColors.danger,
                        body:
                            'إذا كنت تعاني من أعراض طارئة أو حادة، يُرجى التوجه فوراً إلى أقرب مستشفى أو الاتصال بالإسعاف (123) وعدم الاعتماد على هذا التطبيق.',
                        bodyColor: AppColors.danger,
                        background: AppColors.dangerLight,
                        borderColor: AppColors.danger.withOpacity(.45),
                        trailing: const _EmergencyBadge(),
                      ),
                      const SizedBox(height: 12),
                      DisclaimerCard(
                        icon: Icons.edit_outlined,
                        iconColor: AppColors.success,
                        iconBackground: AppColors.success.withOpacity(.12),
                        title: 'دقة التوصيات',
                        body:
                            'تعتمد جودة التوجيه على صحة ودقة الأعراض والتاريخ الصحي الذي تُدخله.',
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.lock_outline,
                              size: 14, color: AppColors.textGrey),
                          SizedBox(width: 5),
                          Flexible(
                            child: Text(
                                'متوافق مع ضوابط حماية البيانات الصحية وتشفر تقاريرك بالكامل.',
                                style: TextStyle(
                                    fontSize: 12, color: AppColors.textGrey)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'أوافق وأفهم ذلك',
                      icon: Icons.arrow_back,
                      fontSize: 17,
                      colors: const [Color(0xFF2563EB), Color(0xFF1E4FD8)],
                      onPressed: () => _agree(context),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                        'بالضغط على أوافق، تبدأ جلستك الاسترشادية مع المساعد الذكي.',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: AppColors.textGrey)),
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

class _ShieldBadge extends StatelessWidget {
  const _ShieldBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 84,
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(.1),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.accent.withOpacity(.25)),
      ),
      child: Center(
        child: Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF2A9BFF), Color(0xFF2F5BFF)],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withOpacity(.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(Icons.health_and_safety,
              size: 30, color: Colors.white),
        ),
      ),
    );
  }
}

class _EmergencyBadge extends StatelessWidget {
  const _EmergencyBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD9DE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text('طوارئ 123',
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.danger)),
    );
  }
}