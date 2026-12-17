import 'package:flutter/foundation.dart';
import '../../../core/utils/formatters.dart';
import 'booking_lab_model.dart';
import 'booking_schedule.dart';
import 'payment_options.dart';
import 'test_model.dart';

enum VisitType { branch, home }

/// سلة الحجز المشتركة بين شاشات الحجز.
/// بتورث ChangeNotifier عشان الشاشات تتحدث لوحدها (بدون باكدجات).
class BookingCart extends ChangeNotifier {
  BookingCart._();
  static final BookingCart instance = BookingCart._();

  /// رسوم السحب والزيارة (0 = مجاناً). TODO: تيجي من الـ API
  static const visitFee = 0;

  final List<TestModel> _items = [];
  BookingLab? _lab;
  VisitType _visitType = VisitType.branch;
  // TODO: العنوان هييجي من بيانات المستخدم
  String _address = '14 شارع بورسعيد، المنصورة • الدور 4';
  DateTime _day = upcomingBookingDays().first;
  String _slot = collectionTimeSlots.first;
  PaymentChoice _payment = PaymentChoice.online;
  String? _bookingId;
  DateTime? _confirmedAt;
  bool _resultsReady = false;

  List<TestModel> get items => List.unmodifiable(_items);
  BookingLab? get lab => _lab;
  VisitType get visitType => _visitType;

  /// سحب منزلي فعلاً (بيتأكد إن المعمل بيدعم الزيارة المنزلية)
  bool get isHome =>
      _visitType == VisitType.home && (_lab?.homeVisit ?? true);

  String get address => _address;
  DateTime get day => _day;
  String get slot => _slot;
  PaymentChoice get payment => _payment;
  String? get bookingId => _bookingId;
  DateTime? get confirmedAt => _confirmedAt;

  /// النتائج اتعتمدت وجاهزة للتحميل
  bool get resultsReady => _resultsReady;

  /// غداً • 08:30 ص
  String get whenText => Formatters.whenText(_day, _slot);

  int get count => _items.length;
  bool get isEmpty => _items.isEmpty;
  bool get needsFasting => _items.any((t) => t.fastingNote != null);
  int get subtotal => _items.fold(0, (sum, t) => sum + t.price);
  int get total => subtotal + visitFee;

  bool contains(TestModel test) => _items.any((t) => t.id == test.id);

  void add(TestModel test) {
    if (contains(test)) return;
    _items.add(test);
    notifyListeners();
  }

  void addAll(Iterable<TestModel> tests) {
    var changed = false;
    for (final test in tests) {
      if (!contains(test)) {
        _items.add(test);
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  void remove(TestModel test) {
    _items.removeWhere((t) => t.id == test.id);
    notifyListeners();
  }

  void toggle(TestModel test) {
    if (contains(test)) {
      remove(test);
    } else {
      add(test);
    }
  }

  void chooseLab(BookingLab lab, VisitType visitType) {
    _lab = lab;
    _visitType = visitType;
    notifyListeners();
  }

  void setVisitType(VisitType type) {
    _visitType = type;
    notifyListeners();
  }

  void setAddress(String value) {
    _address = value;
    notifyListeners();
  }

  void setDay(DateTime value) {
    _day = value;
    notifyListeners();
  }

  void setSlot(String value) {
    _slot = value;
    notifyListeners();
  }

  void setPayment(PaymentChoice value) {
    _payment = value;
    notifyListeners();
  }

  /// بيسجل إن الحجز اتأكد.
  /// TODO: رقم الحجز هييجي من الـ API (دلوقتي ثابت زي التصميم)
  void confirmBooking() {
    _confirmedAt = DateTime.now();
    _bookingId = 'MDX-4829';
    _resultsReady = false;
    notifyListeners();
  }

  /// بيسجل إن المعمل اعتمد النتائج. TODO: هتيجي من الـ API
  void markResultsReady() {
    _resultsReady = true;
    notifyListeners();
  }

  /// بيبدأ حجز جديد (العنوان بيفضل محفوظ)
  void reset() {
    _items.clear();
    _lab = null;
    _visitType = VisitType.branch;
    _day = upcomingBookingDays().first;
    _slot = collectionTimeSlots.first;
    _payment = PaymentChoice.online;
    _bookingId = null;
    _confirmedAt = null;
    _resultsReady = false;
    notifyListeners();
  }
}