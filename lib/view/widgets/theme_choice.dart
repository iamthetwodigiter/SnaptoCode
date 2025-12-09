import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:snaptocode/core/theme/theme.dart';

class ThemeChoice extends StatelessWidget {
  final int currentThemeChoice;
  final Color themeColor;
  final String title;
  final Color titleTextColor;
  final int themeMode;
  final VoidCallback onTap;
  const ThemeChoice({
    super.key,
    required this.currentThemeChoice,
    required this.themeColor,
    required this.title,
    required this.titleTextColor,
    required this.themeMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 150,
        child: DeviceFrame(
          device: Devices.android.googlePixel9ProXL,
          isFrameVisible: true,
          orientation: Orientation.portrait,
          screen: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: double.infinity,
                width: double.infinity,
                color: themeColor,
                child: Column(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: titleTextColor,
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              if (currentThemeChoice == themeMode)
                Container(
                  height: 75,
                  width: 200,
                  margin: EdgeInsets.only(bottom: 75),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    'Selected',
                    style: TextStyle(
                      color: AppTheme.primaryWhite,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
