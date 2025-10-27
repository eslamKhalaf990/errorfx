import 'package:errorfx/models/user.dart';
import 'package:errorfx/utils/helpers/shared_preference.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

Future<User?> handleAutoLogin(UserViewModel userVM) async {
  final storage = FlutterSecureStorage();

  final firstTime = await SharedPreference.getFirstTime();

  // remove all secure storage if user deleted his data from settings or uninstalled the app
  if (firstTime == null) {
    await storage.deleteAll();
  }

  //extract all his data from secure storage
  final String? email = await storage.read(key: 'email');
  final String? password = await storage.read(key: 'password');
  final String? gymId = await storage.read(key: 'gymId');

  if (email != null && email.isNotEmpty &&
      password != null && password.isNotEmpty && gymId != null && gymId.isNotEmpty) {
    try {
      String state = await userVM.signIn(email, password);
      if (state == "signed_in") {
        // return user with his credentials if user is signed in successfully
        return userVM.user;
      }
      //return null (navigate to login) if not signed in successfully
      return null;
    } catch (_) {
      //return null (navigate to login) if error happens during extraction from secure storage
      return null;
    }
  } else {
    //return null (navigate to login) if not found in secure storage
    return null;
  }
}