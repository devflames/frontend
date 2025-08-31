import 'package:flutter/material.dart';
import 'package:gradient_borders/input_borders/gradient_outline_input_border.dart';

const Color primaryColor = Color(0xFF9747FF);
const Color appbarColor = Color(0xFF1b1b27);
const Color textfieldFillColor = Color.fromARGB(255, 23, 6, 51);
const Color borderColor = Color(0xFF5d5d60);
const Color indicatorColor = Color(0xFFde2fd6);
const Color navigationBarColor = Color(0xFF0e0f13);
const Color whiteColor = Colors.white;
const Color blackColor = Colors.black;
const Color tileColor = Color.fromARGB(255, 25, 25, 36);
const Color tileColor2 = Color(0xFF2d3d45);
const Color scaffoldBgColor = Color(0xFF0E0F13);
const Color tabSelectedColor = Color(0xFF1E1C25);
const Color buttonBG = Color(0xFF1E1C25);
Color cardBG = Colors.white.withOpacity(0.05);
Color cardBGDark = Colors.white.withOpacity(0.05);
const textFieldBorder = Color(0xFFA9A9A9);
const lightBorder = Color(0xFF1E1C25);
const blue = Color(0xff3582EC);

const List<Color> gradientColorList = [
  Color(0xFF262533),
  Color(0xFF0a0a0e),
];

const borderGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFF933FFF),
    Color(0xFFB882FF),
  ],
  stops: [0.555, 1.0],
);

const LinearGradient buttonGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [Color(0xFF9747FF), Color(0xFF6F00FF)],
);

InputDecoration textFieldDecoration(BuildContext context,
    {double radius = 10, alwaysBorder = false}) {
  return InputDecoration(
    fillColor: Colors.white.withOpacity(0.05),
    filled: true,
    counterText: '',
    hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
    contentPadding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 16.0),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide.none,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide.none,
    ),
    focusedBorder: GradientOutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      gradient: borderGradient,
      width: 2,
    ),
    enabledBorder: alwaysBorder
        ? GradientOutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            gradient: borderGradient,
            width: 2,
          )
        : OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.0),
              width: 2,
            ),
          ),
  );
}
