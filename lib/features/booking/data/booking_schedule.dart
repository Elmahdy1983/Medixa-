/// فترات الوصول الصباحية. TODO: تيجي من الـ API حسب توفر الأخصائيين
const collectionTimeSlots = ['08:30 ص', '09:30 ص', '10:30 ص'];

/// الأيام المتاحة للحجز: من بكرة لمدة [count] أيام
List<DateTime> upcomingBookingDays({int count = 3}) {
  final today = DateTime.now();
  return List.generate(
    count,
    (i) => DateTime(today.year, today.month, today.day + 1 + i),
  );
}