import '../../booking/data/booking_cart.dart';
import '../../booking/data/booking_lab_model.dart';

/// بيانات الطلب اللي بتتكرر في شاشات النتائج
class OrderInfo {
  const OrderInfo._();

  static const fallbackId = 'MDX-4829';
  static const accreditation = 'مختبر معتمد CAP/ISO';

  // TODO: وقت الاعتماد هييجي من الـ API
  static const approvedAt = 'اليوم، 10:45 ص';

  static String get id => BookingCart.instance.bookingId ?? fallbackId;

  static String get labName =>
      (BookingCart.instance.lab ?? bookingLabs.first).name;

  /// طلب رقم #MDX-4829 • معامل المختبر
  static String get requestText => 'طلب رقم #$id • $labName';
}