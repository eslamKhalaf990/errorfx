import 'package:flutter/cupertino.dart';

class NavBarController with ChangeNotifier {
  int currentPage = 0;

  void setCurrentPage(int index){
    currentPage = index;
    notifyListeners();
  }
}
