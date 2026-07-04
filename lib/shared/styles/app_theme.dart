import 'package:flutter/material.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';

class AppTheme
{
  static ThemeData lightTheme=ThemeData(
    scaffoldBackgroundColor: AppColors.BGColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.brownColor,
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        fontSize: 16,
        color: Colors.white,
      ),
    ),
  );
}