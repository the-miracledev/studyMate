import 'package:flutter/material.dart';
import 'package:studymate/app/app.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    fontFamily: 'Manrope',
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightCanvas,

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: AppColors.lightPanel,
      onSurface: AppColors.lightInk,
      outline: AppColors.lightLine,
        surfaceDim: AppColors.lightMuted

    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.lightAccent,
        foregroundColor: AppColors.lightCanvas,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        minimumSize:Size(double.infinity, 50)
      )
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(width: 1, color: AppColors.lightLine),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(width: 1, color: AppColors.lightLine),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(width: 1.5, color: AppColors.lightAccent),
      ),
    ),

  );


  static ThemeData darkTheme = ThemeData(
      fontFamily: 'Manrope',
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.lightCanvas,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.darkPanel,
          onSurface: AppColors.darkInk,
          outline: AppColors.darkLine,
          surfaceDim: AppColors.darkMuted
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
