class Validators {
  static String? name(String? v) =>
      (v == null || v.trim().length < 3) ? 'اكتب الاسم الكامل' : null;

  static String? phone(String? v) {
    final reg = RegExp(r'^01[0125][0-9]{8}$');
    return (v == null || !reg.hasMatch(v.replaceAll(' ', '')))
        ? 'رقم الهاتف غير صحيح'
        : null;
  }

  static String? password(String? v) =>
      (v == null || v.length < 6) ? 'كلمة المرور 6 أحرف على الأقل' : null;

  static String? Function(String?) confirmPassword(String Function() original) =>
      (v) => v != original() ? 'كلمة المرور غير متطابقة' : null;

  static String? height(String? v) {
    final n = int.tryParse(v?.trim() ?? '');
    return (n == null || n < 50 || n > 250) ? 'اكتب طولاً صحيحاً' : null;
  }

  static String? weight(String? v) {
    final n = int.tryParse(v?.trim() ?? '');
    return (n == null || n < 10 || n > 300) ? 'اكتب وزناً صحيحاً' : null;
  }

  static String toArabicDigits(int n) {
    const d = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return n.toString().split('').map((c) => d[int.parse(c)]).join();
  }
}