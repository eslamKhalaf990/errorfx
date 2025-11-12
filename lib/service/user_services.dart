import 'dart:async';
import 'package:errorfx/models/user.dart';
import 'package:errorfx/utils/consts/const_vars.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'base_url.dart';

class UserServices {

  //function to return signed in user status
  Future<http.Response> signIn(User user) async {
    print("user email: ${user.email}, password: ${user.password}");

    final http.Response response;
    try {

      response = await http.post (
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        Uri.parse(
            '${BaseURL.signInApi}?email=${user.email}&password=${user.password}',
        ),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch (e) {
      throw Exception('Failed to sign in');
    }

    return response;
  }

  //function to return signed up user status
  Future<http.Response> signUp(User user) async {
    print("user name: ${user.name} email: ${user.email}, "
        "password: ${user.password}");

    final http.Response response;

    try{
      response = await http.post(
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        Uri.parse(
            '${BaseURL.signUpApi}?name=${user.name}&email=${user.email}&password=${user.password}'),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch (e) {

      throw Exception('Failed to sign up');
    }

    return response;
  }

  //function to create user password if forgotten
  Future<http.Response> createPassword(User user, String password) async {

    http.Response response;

    try{

      response = await http.post(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer ${user.token}',
        },
        Uri.parse(
            '${BaseURL.createPasswordApi}?NewPassword=$password'),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to create new password');
    }
    return response;
  }

  //function to change user password
  Future<http.Response> changePassword(User user, String oldPassword, String newPassword) async {

    http.Response response;

    try{

      response = await http.post(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer ${user.token}',
        },
        Uri.parse(
            '${BaseURL.changePasswordApi}?OldPass=$oldPassword&NewPass=$newPassword'),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to change password');
    }
    return response;
  }

  //function to send otp to user if forget password
  Future<http.Response> forgetPassword(String email) async {
    print("forget password email: $email");
    http.Response response;

    try{

      response = await http.post(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        Uri.parse(
            '${BaseURL.forgetPasswordApi}?email=$email'),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
      print(response.statusCode);
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to change password');
    }
    return response;
  }

  //function to create user password if forgotten
  Future<http.Response> verifyOtp(String code, String token) async {

    http.Response response;

    try{

      response = await http.post(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $token',
        },
        Uri.parse(
            '${BaseURL.verifyOtpApi}?Code=$code'),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
      debugPrint(response.body);
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to change password');
    }
    return response;
  }

  //function to return user profile data
  Future<http.Response> getUserData(String token) async {
    http.Response response;

    try{
      response = await http.get(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $token',
        },
        Uri.parse(BaseURL.getUserDataApi),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
      debugPrint("userdata: ${response.body}");
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to get user data');
    }
    return response;
  }

  //function to return user profile data
  Future<http.Response> getUserSchedule(String token) async {
    http.Response response;

    try{
      response = await http.get(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $token',
        },
        Uri.parse(BaseURL.getUserDataApi),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
      debugPrint("userdata: ${response.body}");
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to get user data');
    }
    return response;
  }

  //function to update user profile data
  Future<http.Response> updateUserData(User user) async {

    http.Response response;

    try{
      debugPrint("email: ${user.email}, password: ${user.password}, token: ${user.token}");
      response = await http.post(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer ${user.token}',
        },
        Uri.parse('${BaseURL.editUserDataApi}?name=${user.name}&phone=${user.phone}&location=29.991285:31.001243'),
      ).timeout(const Duration(seconds: Constants.TIMEOUT));
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to update user info');
    }
    return response;
  }

  //function to delete account using user password
  Future<http.Response> deleteAccount(User user, String password) async {

    http.Response response;
    try {

      response = await http.post(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer ${user.token}',
        },
        Uri.parse(
            '${BaseURL.deleteAccountApi}?password=$password'),
      ).timeout(const Duration(seconds: 15));
    } on TimeoutException {

      throw Exception('The request timed out. Please try again later.');
    }
    catch(e){

      throw Exception('Failed to delete account');
    }
    return response;
  }
}