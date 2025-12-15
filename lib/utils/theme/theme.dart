import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/theme/custom_themes/appbar_theme.dart';
import 'package:msorted/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:msorted/utils/theme/custom_themes/outlined_button_theme.dart';
import 'package:msorted/utils/theme/custom_themes/text_field_theme.dart';
import 'package:msorted/utils/theme/custom_themes/text_themes.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: ColorPalate.primaryColor,
    textTheme: TextThemes.lightTextTheme,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: CustomAppBarTheme.lightAppBarTheme,
    elevatedButtonTheme: AppEleveatedButtonTheme.lightElevatedButtonTheme,
    inputDecorationTheme: AppTextFieldTheme.lightTextFieldTheme,
    outlinedButtonTheme: AppOutlinedButtonTheme.lightOutlinedButtonTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: ColorPalate.primaryColor,
    textTheme: TextThemes.lightTextTheme,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: CustomAppBarTheme.lightAppBarTheme,
    elevatedButtonTheme: AppEleveatedButtonTheme.lightElevatedButtonTheme,
    inputDecorationTheme: AppTextFieldTheme.lightTextFieldTheme,
    outlinedButtonTheme: AppOutlinedButtonTheme.lightOutlinedButtonTheme,
  );
}
