import 'dart:convert';
import 'package:errorfx/controller/connection_controller.dart';
import 'package:errorfx/models/user.dart';
import 'package:errorfx/service/user_services.dart';
import 'package:errorfx/utils/consts/localization.dart';
import 'package:errorfx/utils/defaults/pop_message.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:errorfx/utils/helpers/secure_storage.dart';
import 'package:errorfx/utils/helpers/shared_preference.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UserViewModel extends ChangeNotifier {
  //link user_view_model (controller) to user_service to call the api
  late final UserServices _userServices;

  //dependency injection to inject users API to controller
  UserViewModel({required UserServices userServices}) : _userServices = userServices;

  //calling user model to inject his data sign in or sign up
  User? user;


  //to show loader
  bool isLoading = false;

  //to check user state
  String isUserExist = "exist";

  //to check network connection
  bool isActive = false;

  //to show password text
  bool obscureText = true;

  //to show password text
  bool isLoggedOut = false;

  //calling the service of sign in api
  Future<String> signIn(String email, String password) async {
    String state = "";

    //check internet connection
    final internetStatus = await ConnectionController.checkInternet();;

    if (internetStatus) {
      try {
        isActive = true;
        changeLoader(true);
        obscureText = true;
        changeUserExist("exist");

        User signedInUser = User.signIn(email, password);

        http.Response response = await _userServices.signIn(signedInUser);

        final responseData = jsonDecode(response.body);
        debugPrint(responseData.toString());

        final token = responseData['token'];

        //check if user signed in successfully
        if (responseData["messageText"] == "Loged in Successfuly") {
          state = "signed_in";

          //save user credentials in secure storage
          await SecureStorage.write("email", email);
          await SecureStorage.write("password", password);
          await SharedPreference.saveFirstTime("false");

          //fetch user data
          http.Response userData = await _userServices.getUserData(token);
          final decodedUserData = jsonDecode(userData.body)["customer"];

          //create user profile
          User profile = User.fromJson(decodedUserData);
          profile.token = token;
          profile.email = email;
          profile.password = password;

          user = profile;
          isLoggedOut = false;
        }
        //if user not found
        else if (responseData["messageText"] == "No Such User") {

          PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, "No Such User", false);
          state = "wrong_email_password";
        } else {
          //if user entered wrong email or password
          PopupMessage.showFeedBackMessage(
              navigatorKey.currentContext!, "Wrong email or password", false);
          state = "no_such_user";
        }
      } catch (e) {
        //if any error occur
        state = "failed_to_sign_in";

        if (e.toString() == 'Exception: The request timed out. Please try again later.') {

          PopupMessage.showFeedBackMessage(
            navigatorKey.currentContext!,
            "Request time out",
            false,
          );
          isActive = false;
        } else {

          PopupMessage.showFeedBackMessage(
            navigatorKey.currentContext!,
            "Something went wrong",
            false,
          );
        }
        debugPrint(e.toString());
      } finally {
        changeLoader(false);
        notifyListeners();
      }
    }
    else {
      //if no internet access
      state = "no_internet";
      isActive = false;
      changeLoader(false);
      notifyListeners();
      PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, "No internet access", false);
    }
    return state;
  }

  //calling the service of sign in api
  Future<String> signUp(String name, String email, String password) async {
    String state = "";
    final internetStatus = await ConnectionController.checkInternet();

    if (internetStatus) {
      try {
        isActive = true;
        changeLoader(true);
        obscureText = true;

        User signedUpUser = User.signUp(name, email, password);

        http.Response response = await _userServices.signUp(signedUpUser);
        debugPrint("messageText: ${response.statusCode}");

        final responseData = jsonDecode(response.body);

        final messageText = responseData['messageText'];
        final token = responseData['token'];

        final decodedMessage = jsonDecode('"$messageText"');

        debugPrint("messageText: $decodedMessage");

        if (decodedMessage == "User Created Successfuly ,") {

          //save user credentials in secure storage
          await SecureStorage.write("email", email);
          await SecureStorage.write("password", password);
          await SharedPreference.saveFirstTime("false");
          final memberData = responseData["customer"];

          //create user profile
          User profile = User();
          profile.token = token;
          profile.email = email;
          profile.password = password;
          profile.email = memberData["email"];

          state = "signed_up";
          user = profile;
          isLoggedOut = false;
        } else if (decodedMessage == "User Already Exists") {

          state = "not_signed_up";
          PopupMessage.showFeedBackMessage(
              navigatorKey.currentContext!, Strings.user_exists, false);
        } else {

          state = "not_signed_up";
          PopupMessage.showFeedBackMessage(
              navigatorKey.currentContext!, Strings.something_went_wrong, false);
        }
      } catch (e) {

        state = "failed_to_sign_up";
        if (e.toString() == 'Exception: The request timed out. Please try again later.') {

          isActive = false;
          PopupMessage.showFeedBackMessage(
              navigatorKey.currentContext!, Strings.request_time_out, false);
        } else {
          PopupMessage.showFeedBackMessage(
              navigatorKey.currentContext!, Strings.something_went_wrong, false);
        }
      } finally {

        changeLoader(false);
        notifyListeners();
      }
    } else {

      isActive = false;
      changeLoader(false);
      PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, Strings.no_internet, false);
      notifyListeners();
    }
    return state;
  }

  //calling the service of password changing api
  Future<String> changePassword(String oldPassword, String newPassword) async {
    String state = "";
    await ConnectionController.checkInternet().then((onValue) async {
      if (onValue) {
        try {
          isActive = true;
          changeLoader(true);
          obscureText = true;

          http.Response response = await _userServices.changePassword(
            user!,
            oldPassword,
            newPassword,
          );

          final responseData = jsonDecode(response.body);

          if (responseData['messageText'].toString() == "Password Changed Successfuly") {
            state = "changed";
          } else {
            state = "not_changed";
          }
        } catch (e) {
          state = "not_changed";
        } finally {
          changeLoader(false);
          notifyListeners();
        }
      } else {
        isActive = false;
        changeLoader(false);
        PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, "No internet access", false);
        notifyListeners();
      }
    });

    return state;
  }

  //calling the service of password creation api
  Future<String> createPassword(String password, User user) async {
    String state = "";
    await ConnectionController.checkInternet().then((onValue) async {
      if (onValue) {
        try {
          isActive = true;
          changeLoader(true);
          obscureText = true;
          // await Future.delayed(Duration(seconds: 1));

          http.Response response = await _userServices.createPassword(user, password);

          final responseData = jsonDecode(response.body);

          debugPrint(responseData['messageText']);

          if (responseData['messageText'].toString() == "Password Changed Successfuly") {
            state = "created";
            await SecureStorage.write("password", password);
          } else {
            state = "not_created";
          }
        } catch (e) {
          if (e.toString() == 'Exception: The request timed out. Please try again later.') {
            PopupMessage.showFeedBackMessage(
              navigatorKey.currentContext!,
              "Request Time Out",
              false,
            );
            isActive = false;
          }

          state = "not_created";
        } finally {
          changeLoader(false);
          notifyListeners();
        }
      } else {
        state = "no_internet";
        isActive = false;
        changeLoader(false);
        PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, "No internet access", false);
        notifyListeners();
      }
    });

    return state;
  }

  //calling the service of password changing api
  Future<String> forgetPassword(String email) async {
    String state = "";
    await ConnectionController.checkInternet().then((onValue) async {
      if (onValue) {
        try {
          isActive = true;
          changeLoader(true);
          obscureText = true;

          http.Response response = await _userServices.forgetPassword(email);

          final responseData = jsonDecode(response.body);
          debugPrint(responseData.toString());

          if (responseData['messageText'] == "OTP Sent Successfuly") {
            state = "sent";
            user = User.token(responseData["token"]);
          } else {
            state = "not_sent";
          }
        } catch (e) {
          state = "not_sent";
        } finally {
          changeLoader(false);
          notifyListeners();
        }
      } else {
        isActive = false;
        changeLoader(false);
        PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, "No internet access", false);
        notifyListeners();
      }
    });

    return state;
  }

  Future<String> verifyOtp(String code, String token) async {
    String state = "";
    await ConnectionController.checkInternet().then((onValue) async {
      if (onValue) {
        try {
          isActive = true;
          changeLoader(true);
          obscureText = true;
          debugPrint(token);
          debugPrint(code);

          http.Response response = await _userServices.verifyOtp(code, token);

          final responseData = jsonDecode(response.body);

          if (responseData["messageText"] == "OTP Verified") {
            state = "verified";
          } else if(responseData["messageText"] == "E-mail Verified Successfully") {
            state = "signed_up";
          }
        } catch (e) {
          state = "not_verified";
        } finally {
          changeLoader(false);
          notifyListeners();
        }
      } else {
        isActive = false;
        changeLoader(false);
        PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, "No internet access", false);
        notifyListeners();
      }
    });

    return state;
  }

  //calling the service of password changing api
  Future<String> deleteAccount(User user, String password) async {
    String state = "";
    await ConnectionController.checkInternet().then((onValue) async {
      if (onValue) {
        try {
          isActive = true;
          changeLoader(true);
          obscureText = true;

          http.Response response = await _userServices.deleteAccount(user, password);

          final responseData = jsonDecode(response.body);
          debugPrint(response.body);

          if (responseData['messageText'].toString() == "User Deleted Successfully") {
            state = "deleted";
          } else {
            state = "not_deleted";
          }
        } catch (e) {
          state = "not_deleted";
        } finally {
          changeLoader(false);
          notifyListeners();
        }
      } else {
        isActive = false;
        changeLoader(false);
        PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, Strings.no_internet, false);
        notifyListeners();
      }
    });

    return state;
  }

  //logout user
  Future<void> logout() async {
    //remove user data from session
    changeLoader(true);
    await Future.delayed(const Duration(seconds: 1));
    await SecureStorage.deleteAll();
    await SharedPreference.clear();
    user = null;
    changeLoader(false);

    notifyListeners();
  }

  //calling the native of biometric authentication
  Future<User> checkUserAuth() async {
    return User.signIn("_email", "_password");
  }

  void setUser(User member) async {
    user = member;
  }

  void changeObscureText() {
    obscureText = !obscureText;
    notifyListeners();
  }

  void changeLoader(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  void changeUserExist(String state) {
    isUserExist = state;
    notifyListeners();
  }
}
