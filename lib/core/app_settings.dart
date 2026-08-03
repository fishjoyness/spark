import 'package:flutter/material.dart';

class AppSettings extends ChangeNotifier {
  AppSettings._();
  static final instance = AppSettings._();

  ThemeMode themeMode = ThemeMode.system;
  double fontScale = 1;
  bool notifications = true;
  bool cloudSync = true;
  bool aiSuggestions = true;
  TimeOfDay reminderTime = const TimeOfDay(hour: 20, minute: 30);

  void setThemeMode(ThemeMode value) {
    themeMode = value;
    notifyListeners();
  }

  void setFontScale(double value) {
    fontScale = value;
    notifyListeners();
  }

  void setNotifications(bool value) {
    notifications = value;
    notifyListeners();
  }

  void setCloudSync(bool value) {
    cloudSync = value;
    notifyListeners();
  }

  void setAiSuggestions(bool value) {
    aiSuggestions = value;
    notifyListeners();
  }

  void setReminderTime(TimeOfDay value) {
    reminderTime = value;
    notifyListeners();
  }
}
