import 'package:url_launcher/url_launcher.dart';

class LinkLauncher {
  const LinkLauncher._();

  /// بيفتح الرابط في المتصفح أو التطبيق المناسب. بيرجع false لو فشل.
  static Future<bool> open(String url) async {
    try {
      return await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      return false;
    }
  }
}