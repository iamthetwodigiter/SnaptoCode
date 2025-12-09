import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:snaptocode/core/utils/util_services.dart';

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(_getInitialTheme());

  static ThemeMode _getInitialTheme() {
    final mode = UtilServices.getCurrentThemeChoice();
    if (mode == 0) return ThemeMode.light;
    if (mode == 1) return ThemeMode.dark;
    if (mode == 2) return ThemeMode.system;
    return ThemeMode.dark;
  }

  void setTheme(int mode) {
    UtilServices.setDarkMode(mode);
    if (mode == 0) {
      state = ThemeMode.light;
    } else if (mode == 1) {
      state = ThemeMode.dark;
    } else {
      state = ThemeMode.system;
    }
  }

   bool isDarkMode(BuildContext context) {
    return UtilServices.getDarkMode(context);
  }
}

final themeModeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>(
  (ref) => ThemeNotifier(),
);
