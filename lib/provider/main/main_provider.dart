import 'package:flutter/material.dart';

class MainProvider with ChangeNotifier {
  bool isDark = false;
  void changeTheme(bool isthemeChange) {
    isDark = isthemeChange;
    notifyListeners();
  }
}
