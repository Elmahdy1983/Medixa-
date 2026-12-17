class PlanModel {
  static const currency = 'ج.م';

  final String id;
  final String title;
  final String packageName;
  final int price;
  final int months;
  final String period;
  final String? badge;
  final bool recommended;
  final int? originalMonthlyPrice;
  final String? renewalNote;

  const PlanModel({
    required this.id,
    required this.title,
    required this.packageName,
    required this.price,
    required this.months,
    required this.period,
    this.badge,
    this.recommended = false,
    this.originalMonthlyPrice,
    this.renewalNote,
  });

  /// 1320 -> "1,320"
  String get priceNumber => _group(price);

  /// 1320 -> "1,320 ج.م"
  String get priceText => _format(price);

  /// السعر الشهري المكافئ (للباقات الأطول من شهر فقط)
  String? get perMonthText => months > 1 ? _format(price ~/ months) : null;

  /// السعر الشهري الأصلي قبل الخصم (بيتشطب في الكارت)
  String? get originalMonthlyText =>
      originalMonthlyPrice == null ? null : _format(originalMonthlyPrice!);

  static String _group(int value) => value
      .toString()
      .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');

  static String _format(int value) => '${_group(value)} $currency';
}

const subscriptionPlans = [
  PlanModel(
    id: 'yearly',
    title: 'اشتراك سنوي',
    packageName: 'باقة المساعد الذكي السنوية',
    price: 1320,
    months: 12,
    period: '/ سنوياً',
    badge: 'وفر 45%',
    recommended: true,
    originalMonthlyPrice: 200,
  ),
  PlanModel(
    id: 'monthly',
    title: 'اشتراك شهري',
    packageName: 'باقة المساعد الذكي الشهرية',
    price: 200,
    months: 1,
    period: '/ شهرياً',
    renewalNote: 'تجديد تلقائي كل شهر',
  ),
];