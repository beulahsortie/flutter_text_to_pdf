import 'package:flutter/material.dart';

class UsernameProvider extends ChangeNotifier {
  String? username;
  int _currentPage = 0;

   int get currentPage => _currentPage;

  void setUsername(String name) {
    username = name;
    notifyListeners();
  }

   void setPage(int index) {
    _currentPage = index;
    notifyListeners();
  }
}
