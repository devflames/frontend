import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 03/07/24
///

mixin AppTheme {
  static ThemeData darkTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: scaffoldBgColor,
    fontFamily: "Poppins",
  );

  static ThemeData brightTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
  );
}
