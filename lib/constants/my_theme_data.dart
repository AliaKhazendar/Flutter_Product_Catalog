import 'package:flutter/material.dart';
import 'my_app_colors.dart';

class MyThemeData {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: MyAppColors.pageBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: MyAppColors.orange,
      primary: MyAppColors.orange,
      secondary: MyAppColors.yellow,
    ),
  );
}
