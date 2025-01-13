import 'package:landing_page_samples/share/firebase/analytics.dart';
import 'package:url_launcher/url_launcher.dart';

class Util {
  Util._();

  /// launchUrl에 대한 공통 처리입니다.
  static Future<void> launchURL(String url) async {
    FbAnalytics.logEvent(
      name: 'launch_url',
      parameters: {'url': url},
    );
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch \$url');
    }
  }
}
