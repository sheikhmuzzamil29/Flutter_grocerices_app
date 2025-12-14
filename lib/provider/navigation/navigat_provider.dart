import 'package:flutter/material.dart';

class NavigationProvider with ChangeNotifier {
  int selectedIndex = 0;
  void onchangeTap(index) {
    selectedIndex = index;
    notifyListeners();
  }
}
