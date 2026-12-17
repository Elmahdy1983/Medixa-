import 'package:url_launcher/url_launcher.dart';

class PhoneLauncher {
  const PhoneLauncher._();

  static const emergencyNumber = '123';

  /// بيفتح تطبيق الاتصال على الرقم. بيرجع false لو فشل (زي الإيميوليتر).
  static Future<bool> call(String number) async {
    try {
      return await launchUrl(Uri(scheme: 'tel', path: number));
    } catch (_) {
      return false;
    }
  }
}