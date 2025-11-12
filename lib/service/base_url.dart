import 'dart:convert';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/cupertino.dart';

class BaseURL {
  static String baseURL = "http://67.211.210.15:5000/";

  static Future<void> init() async {
    try {
      final remoteConfig = FirebaseRemoteConfig.instance;

      await remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: Duration.zero,
        ),
      );

      await remoteConfig.setDefaults({
        'base_url': baseURL,
      });

      await remoteConfig.fetchAndActivate();

      final fetchedBase = jsonDecode(remoteConfig.getString('base_url'));
      baseURL = fetchedBase["baseUrls"][2]["url"];

      debugPrint("Using baseURL: $baseURL");
    } catch (e) {
      debugPrint("Remote Config Error: ${e.toString()}");
    }
  }

  /// =============== Authentication APIs ============== ///
  static String signInApi = '${baseURL}Home/Login';
  static String signUpApi = '${baseURL}Home/SignUP';
  static String changePasswordApi = '${baseURL}Home/ChangePassword';
  static String forgetPasswordApi = '${baseURL}Home/ForgetPassword';
  static String deleteAccountApi = '${baseURL}MobileApp/DeleteUser';
  static String verifyOtpApi = '${baseURL}Home/VerifyCode';
  static String createPasswordApi = '${baseURL}Home/ResetPassword';
  /// =============== Authentication APIs ============== ///

  /// ===============   User Data APIs    ============== ///
  static String editUserDataApi = '${baseURL}Customer/GetUserData';
  static String getUserDataApi = '${baseURL}Customer/GetUserData';
  static String getNotifications = '${baseURL}Notification/GetNotifications';
  /// ===============   User Data APIs    ============== ///
}
