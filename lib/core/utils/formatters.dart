class Formatters {
  const Formatters._();

  static const _weekdays = [
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];

  static const _months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  /// 1320 -> "1,320 ج.م"
  static String price(int value) {
    final withCommas = value
        .toString()
        .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
    return '$withCommas ج.م';
  }

  /// 1 -> "فحص واحد"، 2 -> "2 فحوصات"
  static String testsCount(int n) => n == 1 ? 'فحص واحد' : '$n فحوصات';

  /// 2 -> "2 تحاليل في السلة"
  static String testsInCart(int n) =>
      n == 1 ? 'تحليل واحد في السلة' : '$n تحاليل في السلة';

  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool _isTomorrow(DateTime d) =>
      sameDay(d, DateTime.now().add(const Duration(days: 1)));

  static String weekday(DateTime d) => _weekdays[d.weekday - 1];

  /// "غداً" لو بكرة، وإلا اسم اليوم
  static String dayName(DateTime d) => _isTomorrow(d) ? 'غداً' : weekday(d);

  /// "السبت 21" لو بكرة، وإلا "22 مارس"
  static String dayCaption(DateTime d) => _isTomorrow(d)
      ? '${weekday(d)} ${d.day}'
      : '${d.day} ${_months[d.month - 1]}';

  /// "غداً" أو "الأحد 22 مارس"
  static String dayFull(DateTime d) => _isTomorrow(d)
      ? 'غداً'
      : '${weekday(d)} ${d.day} ${_months[d.month - 1]}';

  /// "غداً • 08:30 ص"
  static String whenText(DateTime day, String slot) =>
      '${dayFull(day)} • $slot';

  /// 08:15 ص
  static String clock(DateTime t) {
    final hour12 = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final hour = hour12.toString().padLeft(2, '0');
    final minute = t.minute.toString().padLeft(2, '0');
    return '$hour:$minute ${t.hour < 12 ? 'ص' : 'م'}';
  }

  /// 01000000482 -> 010••••482
  static String maskPhone(String number) => number.length < 7
      ? number
      : '${number.substring(0, 3)}••••${number.substring(number.length - 3)}';
}