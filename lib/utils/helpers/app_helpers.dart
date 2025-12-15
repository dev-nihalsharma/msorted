import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:msorted/utils/constants/colors.dart';

class AppHelperFunctions {
  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  static String truncateText(String text, int maxLength) {
    if (text.length > maxLength) {
      return '${text.substring(0, maxLength)}...';
    } else {
      return text;
    }
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static String? getAccessToken() {
    final String? token = localStorage.getItem('token');
    if (token != null) {
      return jsonDecode(token)['access'];
    }
    return null;
  }

  // Method to pick a random color from ColorPalate
  static Color getRandomColor() {
    final List<Color> colors = [
      ColorPalate.primaryColor,
      ColorPalate.secondaryColor,
      ColorPalate.tertiaryColor,
      ColorPalate.fourthColor,
    ];

    return colors[DateTime.now().millisecondsSinceEpoch % colors.length];
  }

  static Color getRandomBGColor() {
    final List<Color> colors = [
      ColorPalate.primaryBG,
      ColorPalate.secondaryBG,
      ColorPalate.tertiaryBG,
      ColorPalate.fourthBG,
    ];

    return colors[DateTime.now().millisecondsSinceEpoch % colors.length];
  }
}
