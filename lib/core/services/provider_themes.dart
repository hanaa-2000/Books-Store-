import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


class ProviderAppTheme extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.system;

  bool get isDarkTheme {
    if (themeMode == ThemeMode.system) {
      final brightness = SchedulerBinding.instance.window.platformBrightness;
      return brightness == Brightness.dark;
    } else {
      return themeMode == ThemeMode.dark;
    }
  }

  void toggleThemeMode(bool isOn) {
    themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }


}
