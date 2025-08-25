
import 'package:flutter/material.dart';

import 'colors.dart';

class AppTheme{
  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppColors.backgroundColor,
  );
  static final lightThemeMode = ThemeData.light();


}