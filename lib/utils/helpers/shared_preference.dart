import 'package:shared_preferences/shared_preferences.dart';

class SharedPreference {
  static Future<SharedPreferences> get _instance async =>
      await SharedPreferences.getInstance();

  static Future<void> saveFirstTime(String value) async {
    final prefs = await _instance;
    await prefs.setString("firstTime", value);
  }

  static Future<void> saveLatestCampaign(String value) async {
    final prefs = await _instance;
    await prefs.setString("latestCampaign", value);
  }

  static Future<void> saveLanguage(String value) async {
    final prefs = await _instance;
    await prefs.setString("language", value);
  }

  static Future<String?> getLanguage() async {
    final prefs = await _instance;
    return prefs.getString("language");
  }

  static Future<void> saveMode(bool value) async {
    final prefs = await _instance;
    await prefs.setBool("mode", value);
  }

  static Future<bool?> getMode() async {
    final prefs = await _instance;
    return prefs.getBool("mode");
  }

  static Future<String?> getFirstTime() async {
    final prefs = await _instance;
    return prefs.getString("firstTime");
  }

  static Future<String?> getLatestCampaign() async {
    final prefs = await _instance;
    return prefs.getString("latestCampaign");
  }

  static Future<void> removeFirstTime() async {
    final prefs = await _instance;
    await prefs.remove("firstTime");
  }

  static Future<void> clear() async {
    final prefs = await _instance;
    await prefs.clear();
  }
}