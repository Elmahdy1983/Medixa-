import '../../../core/utils/formatters.dart';

/// `all` و`suggested` للفلترة بس. أي تحليل فعلي بيتبع
/// واحد من `blood` أو `hormones` أو `packages`.
enum TestCategory {
  all('الكل'),
  suggested('مقترحة لك'),
  blood('تحاليل الدم'),
  hormones('الهرمونات'),
  packages('الباقات');

  final String label;
  const TestCategory(this.label);
}

class TestModel {
  final String id;
  final String name;
  final String? shortName;

  /// الاسم في سلة التحاليل (لو مختلف)
  final String? cartName;

  /// الاسم في تفاصيل التكلفة (لو مختلف)
  final String? checkoutName;

  /// الاسم في شاشة متابعة المسار (لو مختلف)
  final String? trackingName;

  /// اختصار بيظهر في نص مسار التنفيذ (زي CBC)
  final String? shortCode;
  final String englishName;
  final int price;
  final TestCategory category;
  final bool suggested;

  /// بيظهر عليه "معتمد آلياً" في السلة
  final bool autoApproved;
  final String? badge;
  final String? description;
  final String? fastingNote;

  /// نص الصيام المختصر (في صفحة المعمل)
  final String? fastingBadge;
  final String resultTime;

  const TestModel({
    required this.id,
    required this.name,
    this.shortName,
    this.cartName,
    this.checkoutName,
    this.trackingName,
    this.shortCode,
    required this.englishName,
    required this.price,
    required this.category,
    this.suggested = false,
    this.autoApproved = false,
    this.badge,
    this.description,
    this.fastingNote,
    this.fastingBadge,
    this.resultTime = 'تظهر النتيجة خلال 24 ساعة',
  });

  /// الاسم المختصر لو موجود (بيظهر في المقترحات والملخص)
  String get displayName => shortName ?? name;

  /// الاسم اللي بيظهر في السلة
  String get cartTitle => cartName ?? displayName;

  /// الاسم اللي بيظهر في تفاصيل التكلفة
  String get costTitle => checkoutName ?? displayName;

  /// الاسم اللي بيظهر في شاشة متابعة المسار
  String get trackingTitle => trackingName ?? displayName;

  /// الاسم في نص مسار التنفيذ
  String get shortLabel => shortCode ?? displayName;

  /// نص الصيام المناسب للكارت الصغير
  String? get fastingLabel => fastingBadge ?? fastingNote;

  String get priceText => Formatters.price(price);
}

// TODO: استبدليها ببيانات الـ API
const allTests = [
  TestModel(
    id: 'cbc',
    name: 'صورة دم كاملة (CBC)',
    cartName: 'صورة دم كاملة',
    trackingName: 'صورة دم (CBC)',
    shortCode: 'CBC',
    englishName: 'Complete Blood Count (CBC)',
    price: 180,
    category: TestCategory.blood,
    suggested: true,
    autoApproved: true,
    badge: 'تحليل أساسي',
    description:
        'للاطمئنان على المؤشرات الأساسية للدم وتقييم أسباب الإرهاق أو الدوخة.',
  ),
  TestModel(
    id: 'fbs',
    name: 'سكر صائم (FBS)',
    shortName: 'سكر الدم',
    cartName: 'تحليل سكر الدم',
    checkoutName: 'سكر الدم (Blood Sugar)',
    englishName: 'Blood Sugar / Fasting',
    price: 90,
    category: TestCategory.blood,
    suggested: true,
    badge: 'مؤشر أيضي',
    description:
        'لقياس مستوى سكر الدم وتقييم المؤشرات العامة المرتبطة بالأعراض.',
    fastingNote: 'يتطلب صياماً 8–10 ساعات',
    fastingBadge: 'يتطلب صيام 8 ساعات',
  ),
  TestModel(
    id: 'vitd',
    name: 'فيتامين د (Vitamin D)',
    englishName: 'Vitamin D',
    price: 250,
    category: TestCategory.blood,
  ),
  TestModel(
    id: 'liver',
    name: 'وظائف كبد (SGPT & SGOT)',
    englishName: 'Liver Function (SGPT & SGOT)',
    price: 140,
    category: TestCategory.blood,
  ),
  TestModel(
    id: 'tsh',
    name: 'الغدة الدرقية (TSH)',
    englishName: 'Thyroid Stimulating Hormone',
    price: 220,
    category: TestCategory.hormones,
  ),
  TestModel(
    id: 'checkup',
    name: 'باقة الفحص الشامل',
    englishName: 'Comprehensive Check-up',
    price: 650,
    category: TestCategory.packages,
  ),
];

/// التحاليل اللي اقترحها المساعد الذكي من المحادثة
final List<TestModel> suggestedTests =
    allTests.where((t) => t.suggested).toList();