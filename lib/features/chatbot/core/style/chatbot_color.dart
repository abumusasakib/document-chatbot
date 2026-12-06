import 'package:flutter/material.dart';

class ChatbotColor {
  static const Map<int, Color> gray = {
    200: Color(0xffF5F7FA),
    300: Color(0xffF2F2F2),
    400: Color(0xffE0E0E0),
    500: Color(0xffBDBDBD),
    600: Color(0xff828282),
    700: Color(0xff4F4F4F),
    800: Color(0xff333333),
  };
  static const cardColor = Color.fromRGBO(255, 255, 255, 1);
  static const appPrimaryColor = Color.fromRGBO(12, 95, 32, 1);
  static const chipSideColor = Color.fromRGBO(55, 146, 55, 1);
  static const disableChipSideColor = Color.fromRGBO(55, 146, 55, 0.2);
  static const cancelChipSideColor = Color.fromRGBO(245, 1, 0, 1);
  static const confirmationBorderColor = Color.fromRGBO(235, 29, 54, 1);

  static const chatbotCardColor = Color.fromRGBO(26, 77, 46, 1);
  static const cardShadowColor = Color.fromRGBO(79, 79, 79, 0.1);
  static const listSeparatorColor = Color.fromRGBO(210, 210, 210, 1);
  static const textFieldFillColor = Color.fromRGBO(50, 166, 79, 0.15);
  static const kResendButtonDisableColor = Color.fromRGBO(12, 95, 32, 0.5);
  static const timerColor = Color.fromRGBO(12, 95, 32, 1);
  static const appBarBgColor = appPrimaryColor;
  static const kOrange = Color(0xFFF7941D);
  static const backgroundColor = Color(0xfff5f5f5);
  static const kGrayLightColor = Color(0x08000000); // Opacity 35% of black
  static const kGrayDarkColor = Color(0x80000000); // Opacity 35% of black
  static const kWhiteColor = Color(0x00ffffff);
  static const kAccountNameTextStyleColor = Color(0x9122241C);
  static const kAccountNoTextStyleColor = Color.fromRGBO(79, 79, 79, 1);
  static const kSuccessTitleColor = Color.fromRGBO(50, 166, 79, 1);
  static const kBranchNameTextStyleColor = Color(0x7822241C);
  static const kAccountTitleTextStyleColor = Color(0xAB22241C);

  static const gradientCircularBoxColor = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [Color.fromRGBO(22, 143, 51, 1), Color.fromRGBO(12, 95, 32, 1)],
  );
}
