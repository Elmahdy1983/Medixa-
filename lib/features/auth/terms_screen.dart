import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_back_button.dart';
import '../../shared/widgets/custom_button.dart';

class _Section {
  final String title;
  final String body;
  const _Section(this.title, this.body);
}

class TermsScreen extends StatefulWidget {
  const TermsScreen({super.key});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  bool _agreed = false;

  static const _sections = [
    _Section('1. سرية وتشفير البيانات الطبية',
        'خصوصية معلوماتك الصحية هي أولويتنا القصوى: تخضع جميع تقاريرك وسجلاتك لتشفير كامل (AES-256) داخل خوادم طبية معتمدة ومطابقة لمعايير (HIPAA) العالمية لضمان حمايتها من أي وصول غير مصرح به.'),
    _Section('2. المعالجة بالذكاء الاصطناعي',
        'تعتمد "ميديكسا" على خوارزميات ذكية لفحص نتائجك ومقارنتها بالمستويات الطبيعية، وتقديم قراءة توضيحية مبسطة فور صدورها من المختبر، مع تنبيهك لأي مؤشرات تستدعي الانتباه.'),
    _Section('3. طبيعة النتائج والاستشارات الطبية',
        'جميع التفسيرات الذكية المعروضة في التطبيق هي أدوات توعوية مساندة فقط ولا تُغني عن استشارة الطبيب المختص؛ وتقع مسؤولية التشخيص النهائي ووصف العلاج على عاتق طبيبك المعالج وحده.'),
    _Section('4. حقوق المريض والتحكم في البيانات',
        'تملك السيطرة الكاملة على بياناتك الصحية: يمكنك تحميل ملفك الطبي، تقييد مشاركته، أو حذف كافة سجلاتك نهائياً من خوادمنا في أي وقت من خلال إعدادات الخصوصية.'),
  ];

  void _next() => Navigator.pushNamed(context, AppRoutes.healthProfile);

  void _needAgreement() => ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('وافق على الشروط والأحكام للمتابعة')));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBackButton(size: 26),
              const SizedBox(height: 2),
              const Text('شروط الاستخدام وسياسة الخصوصية',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary)),
              const SizedBox(height: 4),
              const Text('يرجى مراجعة وتأكيد موافقتك لمتابعة إعداد حسابك',
                  style: TextStyle(fontSize: 13, color: AppColors.textDark)),
              const SizedBox(height: 14),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: ListView.separated(
                    itemCount: _sections.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 20),
                    itemBuilder: (_, i) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_sections[i].title,
                            style: const TextStyle(
                                fontFamily: 'Cairo',
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(_sections[i].body,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                height: 1.8)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _agreed = !_agreed),
                child: Row(
                  children: [
                    _AgreeCheckbox(checked: _agreed),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(
                              fontSize: 13, color: AppColors.textDark),
                          children: [
                            TextSpan(text: 'أوافق على '),
                            TextSpan(
                              text: 'الشروط والأحكام',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary),
                            ),
                            TextSpan(text: ' و'),
                            TextSpan(
                              text: 'سياسة الخصوصية',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Opacity(
                opacity: _agreed ? 1 : .5,
                child: CustomButton(
                  text: 'موافق ومتابعة',
                  height: 56,
                  fontSize: 18,
                  glow: true,
                  onPressed: _agreed ? _next : _needAgreement,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AgreeCheckbox extends StatelessWidget {
  final bool checked;
  const _AgreeCheckbox({required this.checked});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: checked ? AppColors.primary : AppColors.white,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppColors.accent, width: 1.5),
      ),
      child: checked
          ? const Icon(Icons.check, size: 16, color: Colors.white)
          : null,
    );
  }
}