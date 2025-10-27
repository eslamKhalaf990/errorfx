import 'package:flutter/cupertino.dart';

class AppLocalization with ChangeNotifier {

  late Locale _locale = const Locale('en', 'US');

  Locale get locale => _locale;

  void changeLocale (Locale value) {

    _locale = value;
    notifyListeners();
  }
}