import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/gradient_button.dart';
import 'data/plan_model.dart';
import 'widgets/benefit_card.dart';
import 'widgets/plan_card.dart';
import 'widgets/trust_card.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _Benefit {
  final IconData icon;
  final String title;
  final String subtitle;
  const _Benefit(this.icon, this.title, this.subtitle);
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  static const _benefits = [
    _Benefit(Icons.track_changes, 'دقة تحليلية عالية',
        'ربط ذكي للأعراض بالمؤشرات الحيوية'),
    _Benefit(Icons.all_inclusive, 'تفسير مخبري غير محدود',
        'قراءة وتبسيط شامل لتقارير التحاليل'),
    _Benefit(Icons.schedule, 'توفير الوقت والجهد',
        'تحديد الفحوصات الضرورية وحجز أسرع'),
  ];

  PlanModel _selected = subscriptionPlans.first;

  void _next() =>
      Navigator.pushNamed(context, AppRoutes.checkout, arguments: _selected);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F0FF), Color(0xFFF8FAFF)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: _TopRow(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                  child: Column(
                    children: [
                      const _AppIcon(),
                      const SizedBox(height: 14),
                      const Text('اشترك في المساعد الذكي الطبي',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 23,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark)),
                      const SizedBox(height: 8),
                      const Text(
                          'ارتق برعايتك الصحية واحصل على تحليل فوري للأعراض وتفسير دقيق لنتائج التحاليل بالذكاء الاصطناعي',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13,
                              height: 1.7,
                              color: AppColors.textGrey)),
                      const SizedBox(height: 18),
                      for (final b in _benefits)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: BenefitCard(
                              icon: b.icon,
                              title: b.title,
                              subtitle: b.subtitle),
                        ),
                      const SizedBox(height: 8),
                      for (final plan in subscriptionPlans)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: PlanCard(
                            plan: plan,
                            selected: _selected.id == plan.id,
                            onTap: () => setState(() => _selected = plan),
                          ),
                        ),
                      const SizedBox(height: 4),
                      const TrustCard(),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: Column(
                  children: [
                    GradientButton(
                      text: _selected.recommended
                          ? 'اشترك الآن واستفد من الخصم'
                          : 'اشترك الآن',
                      icon: Icons.arrow_back,
                      onPressed: _next,
                    ),
                    const SizedBox(height: 10),
                    const _GuaranteeNote(),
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

class _TopRow extends StatelessWidget {
  const _TopRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFE6F3FF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFBFDDF7)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('النسخة الطبية المتقدمة',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
              SizedBox(width: 6),
              Icon(Icons.star_rounded, size: 15, color: AppColors.accent),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child:
                const Icon(Icons.close, size: 20, color: AppColors.textDark),
          ),
        ),
      ],
    );
  }
}

class _AppIcon extends StatelessWidget {
  const _AppIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A9BFF), Color(0xFF2F5BFF)],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withOpacity(.4),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Icon(Icons.smart_toy, size: 36, color: Colors.white),
    );
  }
}

class _GuaranteeNote extends StatelessWidget {
  const _GuaranteeNote();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.verified_user_outlined,
                size: 14, color: AppColors.primary),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                  'ضمان استرداد الأموال بالكامل خلال 14 يوماً دون أي شروط',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
            ),
          ],
        ),
        SizedBox(height: 3),
        Text(
            'يمكنك إلغاء الاشتراك في أي وقت بسهولة من إعدادات حسابك، ويتم التفعيل فوراً.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
      ],
    );
  }
}