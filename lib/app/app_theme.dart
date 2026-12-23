import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightCanvas,

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.lightAccent,
      primary: AppColors.lightAccent,
      surface: AppColors.lightPanel,
      onSurface: AppColors.lightInk
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.lightAccent,
        foregroundColor: AppColors.lightCanvas,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        minimumSize:Size(double.infinity, 50)
      )
    )
  );


  static ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.lightCanvas,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.darkAccent,
          primary: AppColors.darkAccent,
          surface: AppColors.darkPanel,
          onSurface: AppColors.darkInk
      ),

      filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
              backgroundColor: AppColors.darkAccent,
              foregroundColor: AppColors.darkInk,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              minimumSize:Size(double.infinity, 50)
          )
      )
  );

}
