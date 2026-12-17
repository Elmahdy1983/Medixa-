import '../../../core/constants/app_assets.dart';

/// جزء من العنوان بلونه (أزرق أو أسود) زي الـ Figma
class TitlePart {
  final String text;
  final bool blue;
  const TitlePart(this.text, {this.blue = false});
}

class OnboardingModel {
  final String image;
  final String titleStart;
  final String highlight;
  final String titleEnd;

  /// لو متحددة، بتستخدم بدل (titleStart / highlight / titleEnd)
  /// وكل كلمة بتاخد لونها (أزرق أو أسود)
  final List<TitlePart>? titleParts;

  /// الوصف: \n معناها سطر جديد (بنفس تقسيم الـ Figma)
  final String description;
  final String chip;

  const OnboardingModel({
    required this.image,
    this.titleStart = '',
    this.highlight = '',
    this.titleEnd = '',
    this.titleParts,
    required this.description,
    required this.chip,
  });
}

const onboardingPages = [
  OnboardingModel(
    image: AppAssets.onboarding1,
    titleStart: 'اختيار وتوجيه ',
    highlight: 'ذكي',
    titleEnd: ' للتحاليل',
    description:
        'اكتب أعراضك وسيقوم مساعد ميديكسا الذكي\nباقتراح الفحوصات الطبية المناسبة لحالتك فوراً.',
    chip: 'نتائج دقيقة وإشراف معلومات معتمدة',
  ),
  OnboardingModel(
    image: AppAssets.onboarding2,
    titleParts: [
      TitlePart('مقارنة ', blue: true),
      TitlePart('المعامل '),
      TitlePart('وحجز ', blue: true),
      TitlePart('مرن'),
    ],
    description:
        'قارن الأسعار والعروض بين المعامل المعتمدة،\nواطلب زيارة منزلية لسحب العينة أو احجز موعدك\nفي الفرع بدون انتظار.',
    chip: 'معامل معتمدة وضمان أفضل الأسعار',
  ),
  OnboardingModel(
    image: AppAssets.onboarding3,
    titleParts: [
      TitlePart('تفسير ', blue: true),
      TitlePart('النتائج '),
      TitlePart('وأرشيف ', blue: true),
      TitlePart('رقمي'),
    ],
    description:
        'استلم نتائجك فور ظهورها مع شرح مبدئي بسيط\nللقراءات، واحتفظ بكافة تقاريرك الطبية في مكان\nواحد لمتابعتها دائماً.',
    chip: 'تشفير تام وخصوصية لبياناتك الطبية',
  ),
];