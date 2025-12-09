import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class UtilServices {
  static Box userBox = Hive.box('user');

  static bool getDarkMode(BuildContext context) {
    final themeChoice = userBox.get('darkMode') ?? 0;

    if (themeChoice == 0) {
      return false;
    } else if (themeChoice == 1) {
      return true;
    } else {
      return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    }
  }

  static void setDarkMode(int darkModeIndex) {
    userBox.put('darkMode', darkModeIndex);
  }

  static int getCurrentThemeChoice() {
    return userBox.get('darkMode') ?? 1;
  }

  static bool isProModelInUse() {
    return userBox.get('proModel');
  }

  static void setProModelInUse(bool isProModel) {
    userBox.put('proModel', isProModel);
  }

  static String getGeminiApiKey() {
    return userBox.get('geminiApiKey');
  }

  static void setGeminiApiKey(String key) {
    userBox.put('geminiApiKey', key);
  }

  static Future<List<ConnectivityResult>> getConnectivityResults() async {
    return await Connectivity().checkConnectivity();
  }
}
