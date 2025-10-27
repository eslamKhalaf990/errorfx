import 'dart:convert';

import 'package:errorfx/service/home_service.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:flutter/foundation.dart';

class HomeViewModel extends ChangeNotifier {
  final HomeService _homeService;
  final UserViewModel _UserViewModel;

  bool isLoading = false;
  bool isActive = true;

  HomeViewModel(this._homeService, this._UserViewModel) {
    initHome();
  }

  Future<void> initHome() async {
    notifyListeners();
  }

}
