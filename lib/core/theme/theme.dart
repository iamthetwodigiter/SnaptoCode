import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Colors.pink;
  static const Color primaryWhite = Colors.white;
  static const Color primaryBlack = Colors.black;

  static const Color errorColor = Colors.red;
  static const Color successColor = Colors.green;
  static const Color warningColor = Colors.amber;
  static const Color infoColor = Colors.blue;

  static const Color transparentColor = Colors.transparent;

  static const Color backgroundColor = Color.fromARGB(255, 20, 18, 18);

  static const AppBarTheme _appBarTheme = AppBarTheme(
    titleTextStyle: TextStyle(
      color: primaryColor,
      fontFamily: 'SFPro',
      fontSize: 28,
      fontWeight: FontWeight.bold,
    ),
  );

  static const ProgressIndicatorThemeData _progressIndicatorTheme =
      ProgressIndicatorThemeData(color: primaryColor);

  static const IconThemeData _iconTheme = IconThemeData(color: primaryColor);
  static const IconButtonThemeData _iconButtonThemeData = IconButtonThemeData(
    style: ButtonStyle(
      iconColor: WidgetStatePropertyAll(primaryColor),
      enableFeedback: true,
    ),
  );

  static const SwitchThemeData _switchThemeData = SwitchThemeData(
    trackColor: WidgetStatePropertyAll(primaryWhite),
    thumbColor: WidgetStatePropertyAll(primaryColor),
    trackOutlineColor: WidgetStatePropertyAll(primaryColor),
  );

  static const ListTileThemeData _listTileThemeData = ListTileThemeData(
    titleTextStyle: TextStyle(
      fontFamily: 'SFPro',
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
    subtitleTextStyle: TextStyle(fontFamily: 'SFPro', fontSize: 12),
  );

  static final DropdownMenuThemeData _dropdownMenuThemeData =
      DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppTheme.primaryColor),
            borderRadius: BorderRadius.circular(15),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppTheme.primaryColor),
            borderRadius: BorderRadius.circular(15),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppTheme.primaryColor),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        menuStyle: MenuStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
      );

  static final FloatingActionButtonThemeData _floatingActionButtonThemeData =
      FloatingActionButtonThemeData(
        backgroundColor: primaryWhite,
        foregroundColor: primaryColor,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      );

  static ThemeData get _theme => ThemeData(
    primaryColor: primaryColor,
    fontFamily: 'SFPro',

    appBarTheme: _appBarTheme,
    progressIndicatorTheme: _progressIndicatorTheme,
    iconTheme: _iconTheme,
    iconButtonTheme: _iconButtonThemeData,
    listTileTheme: _listTileThemeData,
    dropdownMenuTheme: _dropdownMenuThemeData,
    switchTheme: _switchThemeData,
    floatingActionButtonTheme: _floatingActionButtonThemeData,
  );

  static ThemeData get darkTheme => _theme.copyWith(
    scaffoldBackgroundColor: backgroundColor,
    appBarTheme: _appBarTheme.copyWith(backgroundColor: backgroundColor),
  );
  static ThemeData get lightTheme =>
      _theme.copyWith(scaffoldBackgroundColor: primaryWhite);
}
