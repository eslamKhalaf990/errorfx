import 'dart:async';
import 'package:errorfx/utils/consts/const_vars.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import 'base_url.dart';

class HomeService {

  Future<http.Response> getLatestNews(String token) async {
    debugPrint("getLatestNews called");
    http.Response response;
    try {
      response = await http
          .get(
        Uri.parse(BaseURL.getUserDataApi),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization' : 'Bearer $token',
        },
      )
          .timeout(const Duration(seconds: Constants.TIMEOUT));

      debugPrint(response.body.toString());
    } on TimeoutException {
      throw Exception('The request timed out. Please try again later.');
    } catch (e) {
      throw Exception('Failed to get your offers: $e');
    }
    return response;
  }
}