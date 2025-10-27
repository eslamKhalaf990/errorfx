import 'package:url_launcher/url_launcher.dart';

class WhatsAppHelper {

  static Future<void> openWhatsApp(String phone) async {

    final uri = Uri.parse(
      "whatsapp://send?phone=$phone",
    );
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      print("error opening WhatsApp: $e");
    }
  }
  static Future<void> openPhoneDialer(String phone) async {
    final uri = Uri.parse("tel:$phone");

    try {
      await launchUrl(uri, mode: LaunchMode.platformDefault);

    } catch (e) {
      print("Error opening phone dialer: $e");
    }

  }
}