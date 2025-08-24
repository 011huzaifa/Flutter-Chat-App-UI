import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:flutter/material.dart';

class Appthemes {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldLight,
    brightness: Brightness.light,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonLightMode,
      ),
    ),
    textTheme: TextTheme(
      bodySmall: TextStyle(color: AppColors.textLightMode),
      bodyLarge: TextStyle(color: AppColors.textLightMode),
    ),
    
  );

  static final ThemeData darksTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldDark,
    brightness: Brightness.dark,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonDarkMode,
      ),
    ),
    textTheme: TextTheme(
      bodySmall: TextStyle(color: AppColors.textDarkMode),
      bodyLarge: TextStyle(color: AppColors.textDarkMode),
    ),
  );
}
