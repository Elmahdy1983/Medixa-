import '../../../core/utils/formatters.dart';
import 'booking_cart.dart';
import 'payment_options.dart';
import 'specialist_model.dart';

enum TrackingStepState { done, active, pending }

class TrackingStep {
  final String title;
  final String body;
  final String time;
  final TrackingStepState state;
  final String? tag;
  final bool isFinal;

  const TrackingStep({
    required this.title,
    required this.body,
    required this.time,
    required this.state,
    this.tag,
    this.isFinal = false,
  });
}

class _Draft {
  final String title;
  final String body;
  final String time;
  final String? tag;
  final bool isFinal;

  const _Draft(this.title, this.body, this.time,
      {this.tag, this.isFinal = false});
}

TrackingStepState _stateAt(int index, int doneCount) {
  if (index < doneCount) return TrackingStepState.done;
  if (index == doneCount) return TrackingStepState.active;
  return TrackingStepState.pending;
}

// TODO: أوقات الخطوات هتيجي من الـ API (دلوقتي ثابتة زي التصميم)
const _confirmedTime = '08:15 ص';
const _assignedTime = '08:20 ص';
const _analysisTime = '11:00 ص';

/// وفحصي CBC وسكر الدم / وفحص CBC / وفحوصاتك
String _testsPhrase(BookingCart cart) {
  final labels = cart.items.map((t) => t.shortLabel).toList();
  switch (labels.length) {
    case 1:
      return 'فحص ${labels.first}';
    case 2:
      return 'فحصي ${labels.join(' و')}';
    default:
      return 'فحوصاتك';
  }
}

/// بيبني مسار التنفيذ من بيانات الحجز.
/// لما النتائج تتعتمد (`cart.resultsReady`) كل الخطوات بتبقى مكتملة
/// وآخر خطوة بيظهر فيها زرار "تحميل الآن".
/// TODO: حالة كل خطوة هتيجي من الـ API.
List<TrackingStep> buildTrackingSteps(BookingCart cart) {
  final ready = cart.resultsReady;
  final isHome = cart.isHome;
  final total = Formatters.price(cart.total);
  final phrase = _testsPhrase(cart);

  final confirmText = cart.payment == PaymentChoice.online
      ? 'تم تأكيد الطلب و$phrase بنجاح ($total).'
      : 'تم تأكيد الطلب و$phrase، والدفع ($total) عند التنفيذ.';

  final drafts = <_Draft>[
    _Draft('تأكيد الحجز والدفع', confirmText, _confirmedTime),
    if (isHome)
      _Draft(
        'تعيين أخصائي السحب',
        'تم إسناد الطلب إلى ${assignedSpecialist.name} وتجهيز الحقيبة المعقمة.',
        _assignedTime,
      ),
    if (isHome)
      _Draft(
        'تحرك الأخصائي وسحب العينة',
        'الوصول للمنزل وسحب العينة ونقلها للمعمل في حافظة مبردة.',
        ready ? cart.slot : 'جار التنفيذ',
        tag: ready ? null : 'الآن',
      )
    else
      _Draft(
        'التوجه إلى المعمل وسحب العينة',
        'توجه إلى المعمل في موعدك (${cart.whenText}) لسحب العينة.',
        ready ? cart.slot : 'جار التنفيذ',
        tag: ready ? null : 'الآن',
      ),
    _Draft(
      'تحليل العينة داخل المعمل',
      'إجراء الفحوصات الطبية ومراجعة الجودة عبر أنظمة AI المعتمدة.',
      ready ? _analysisTime : 'تقريباً $_analysisTime',
    ),
    _Draft(
      'نتيجة التحليل جاهزة للتحميل',
      'إتاحة التقرير الطبي الشامل بصيغة PDF فور اعتماده للاطلاع والتحميل.',
      ready ? 'تحميل الآن' : 'المرحلة الختامية',
      tag: 'PDF',
      isFinal: true,
    ),
  ];

  // الخطوات المكتملة: تأكيد + تعيين الأخصائي (للمنزلي)
  final doneCount = ready ? drafts.length : (isHome ? 2 : 1);

  return List.generate(drafts.length, (i) {
    final d = drafts[i];
    return TrackingStep(
      title: d.title,
      body: d.body,
      time: d.time,
      state: _stateAt(i, doneCount),
      tag: d.tag,
      isFinal: d.isFinal,
    );
  });
}