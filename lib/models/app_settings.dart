import 'package:flutter/material.dart';

class AppSettings extends ChangeNotifier {
  bool _isDarkMode = false;
  double _fontSize = 14.0;
  String _language = 'vi';

  bool get isDarkMode => _isDarkMode;
  double get fontSize => _fontSize;
  String get language => _language;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setFontSize(double size) {
    _fontSize = size;
    notifyListeners();
  }

  void setLanguage(String lang) {
    _language = lang;
    notifyListeners();
  }

  // Đặt lại về mặc định
  void resetToDefault() {
    _isDarkMode = false;
    _fontSize = 14.0;
    _language = 'vi';
    notifyListeners();
  }
}
