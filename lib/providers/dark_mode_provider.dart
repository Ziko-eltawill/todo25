import 'package:flutter/widgets.dart';

class DarkModeProvider extends ChangeNotifier {
  bool isDark = false;

  void switchMode() {
    isDark = !isDark;
    notifyListeners();
  }
} 