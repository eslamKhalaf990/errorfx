import 'package:url_launcher/url_launcher.dart';

class URLRedirection {
  static Future<void> redirectToWebPage(String url) async {

    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  }
}