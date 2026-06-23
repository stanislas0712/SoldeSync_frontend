import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  bool _isDark = false;
  bool _isLocked = true;

  bool get isDark => _isDark;
  bool get isLocked => _isLocked;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }

  void unlock() {
    _isLocked = false;
    notifyListeners();
  }

  void lock() {
    _isLocked = true;
    notifyListeners();
  }
}
