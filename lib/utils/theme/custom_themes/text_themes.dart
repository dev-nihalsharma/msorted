import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/colors.dart';

class TextThemes {
  TextThemes._();

  static TextTheme lightTextTheme = TextTheme(
    // headline
    headlineLarge:
        TextStyle().copyWith(fontSize: 32, fontWeight: FontWeight.bold, color: ColorPalate.heading),
    headlineMedium:
        TextStyle().copyWith(fontSize: 24, fontWeight: FontWeight.w600, color: ColorPalate.heading),
    headlineSmall:
        TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w600, color: ColorPalate.heading),

    // title
    titleLarge: TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w500, color: ColorPalate.heading),
    titleMedium: TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w400, color: ColorPalate.heading),
    titleSmall: TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w300, color: ColorPalate.heading),

    // body
    bodyLarge: TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: ColorPalate.heading),
    bodyMedium: TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w400, color: ColorPalate.heading),
    bodySmall: TextStyle().copyWith(
        fontSize: 14, fontWeight: FontWeight.w500, color: ColorPalate.heading.withValues(alpha: 0.5)),

    // label
    labelLarge: TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: ColorPalate.heading),
    labelMedium: TextStyle().copyWith(
        fontSize: 12, fontWeight: FontWeight.w400, color: ColorPalate.heading.withValues(alpha: 0.5)),
    labelSmall: TextStyle().copyWith(fontSize: 10, fontWeight: FontWeight.w400, color: Colors.white),
  );

  static TextTheme darkTextTheme = TextTheme(
    // headline
    headlineLarge:
        TextStyle().copyWith(fontSize: 32, fontWeight: FontWeight.bold, color: ColorPalate.heading),
    headlineMedium:
        TextStyle().copyWith(fontSize: 24, fontWeight: FontWeight.w600, color: ColorPalate.heading),
    headlineSmall:
        TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w600, color: ColorPalate.heading),

    // title
    titleLarge: TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w500, color: ColorPalate.heading),
    titleMedium: TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w400, color: ColorPalate.heading),
    titleSmall: TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w300, color: ColorPalate.heading),

    // body
    bodyLarge: TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: ColorPalate.heading),
    bodyMedium: TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w400, color: ColorPalate.heading),
    bodySmall: TextStyle().copyWith(
        fontSize: 14, fontWeight: FontWeight.w500, color: ColorPalate.heading.withValues(alpha: 0.5)),

    // label
    labelLarge: TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: ColorPalate.heading),
    labelMedium: TextStyle().copyWith(
        fontSize: 12, fontWeight: FontWeight.w400, color: ColorPalate.heading.withValues(alpha: 0.5)),
    labelSmall: TextStyle().copyWith(fontSize: 10, fontWeight: FontWeight.w400, color: Colors.white),
  );
}
