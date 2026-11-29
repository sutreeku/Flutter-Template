import 'package:url_launcher/url_launcher.dart';

class CallLauncher {
  static Future<bool> call(String phone) {
    final uri = Uri(scheme: 'tel', path: phone);
    return launchUrl(uri);
  }
}
