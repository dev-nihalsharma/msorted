import 'package:flutter/material.dart';

class ColorPalate {
  ColorPalate._();

  // Main Colors
  static const Color primaryColor = Color(0xFF534AFD);
  static const Color secondaryColor = Color.fromARGB(255, 47, 178, 162);
  static const Color tertiaryColor = Color(0xFF9B419D);
  static const Color fourthColor = Color(0xFF41719D);

  static const Color primaryBG = Color(0xFFCFD0FF);
  static const Color secondaryBG = Color(0xFFC3FFCD);
  static const Color tertiaryBG = Color(0xFFEBD9EB);
  static const Color fourthBG = Color(0xFFD9E3EB);

  // BG Gradients
  static const LinearGradient mSortedBG = LinearGradient(
      colors: [Color(0xFFEFEAFB), whiteBG], begin: Alignment.topCenter, end: Alignment.bottomCenter);

  static const LinearGradient mShopBG = LinearGradient(
      colors: [Color(0xFFEAF4FB), whiteBG], begin: Alignment.topCenter, end: Alignment.bottomCenter);
  static const LinearGradient mPartnersBG = LinearGradient(
      colors: [Color(0xFFF6FFFE), whiteBG], begin: Alignment.topCenter, end: Alignment.bottomCenter);
  static const LinearGradient mAdsBG = LinearGradient(
      colors: [Color(0xFFEBD9EB), whiteBG], begin: Alignment.topCenter, end: Alignment.bottomCenter);

  static const Color whiteBG = Color(0xFFF7F7F7);

  static const Color borderGrey = Color(0xFFDFDFDF);
  static const borderBlue = Color(0xFFCBDAFF);
  static const blue = Color(0xFF238AFF);

  static const Color heading = Color(0xFF060606);
  static const Color lightHeading = Color(0xFF454545);
  static const Color subHeading = Color(0xFF616161);

  static const Color successBG = Color(0xFF69F0AE);
  static const Color errorBG = Color(0xFFFF8A80);
  static const Color warningBG = Color.fromARGB(255, 255, 185, 79);
  static const Color infoBG = Color(0xFFBBDEFB);

  static const Color successText = Color(0xFF00796B);
  static const Color errorText = Color(0xFFD32F2F);
}
