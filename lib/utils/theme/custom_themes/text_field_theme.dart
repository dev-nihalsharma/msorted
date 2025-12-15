import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/colors.dart';

class AppTextFieldTheme {
  AppTextFieldTheme._();

  static final lightTextFieldTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: Colors.grey,
    suffixIconColor: Colors.grey,
    hintStyle: TextStyle(fontSize: 14, color: ColorPalate.lightHeading, fontWeight: FontWeight.w400),
    labelStyle: TextStyle(fontSize: 14, color: ColorPalate.lightHeading, fontWeight: FontWeight.w400),
    errorStyle: TextStyle(fontSize: 14, color: Colors.red, fontWeight: FontWeight.w400),
    floatingLabelStyle: TextStyle().copyWith(color: Colors.black.withValues(alpha: 0.5)),
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: ColorPalate.borderGrey, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: ColorPalate.borderGrey, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: ColorPalate.borderBlue, width: 1),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.red.withValues(alpha: 0.65), width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.red.withValues(alpha: 0.65), width: 1),
    ),
  );

  static final darkTextFieldTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: Colors.grey,
    suffixIconColor: Colors.grey,
    hintStyle: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w400),
    labelStyle: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w400),
    errorStyle: TextStyle(fontSize: 14, color: Colors.red, fontWeight: FontWeight.w400),
    floatingLabelStyle: TextStyle().copyWith(color: Colors.white.withValues(alpha: 0.5)),
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.white, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.white, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: ColorPalate.borderBlue, width: 1),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.red.withValues(alpha: 0.5), width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.red.withValues(alpha: 0.7), width: 1),
    ),
  );
}
