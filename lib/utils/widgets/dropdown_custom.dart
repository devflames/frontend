import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';

class MyDropDown extends StatelessWidget {
  const MyDropDown(
      {Key? key,
      required this.onChange,
      this.defaultValue,
      required this.array,
      this.margin = const EdgeInsets.only(
        top: defaultPadding * 0.4,
        right: defaultPadding * 0.5,
        bottom: defaultPadding * 0.2,
      ),
      this.hintText,
      this.icon,
      this.borderWidth = 2.0,
      this.fillColor = whiteColor,
      this.textColor = Colors.black})
      : super(key: key);
  final Function(String?) onChange;
  final String? defaultValue;
  final List array;
  final EdgeInsetsGeometry margin;
  final icon;
  final Color fillColor;
  final Color textColor;

  final String? hintText;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    // customPrint("defaultValue :: $defaultValue");
    // customPrint("array :: $array");

    return SizedBox(
      width: double.infinity,
      child: Card(
        color: fillColor,
        margin: margin,
        semanticContainer: true,
        elevation: 0,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        shape: RoundedRectangleBorder(
          // side: BorderSide(color: colorDark, width: borderWidth),
          borderRadius: BorderRadius.circular(12),
        ),
        child: DropdownButton<String>(
          value: defaultValue,
          dropdownColor: scaffoldBgColor,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          underline: Container(),
          hint: Padding(
            padding: const EdgeInsets.only(left: defaultPadding),
            child: Text('$hintText'),
          ),
          icon: icon ??
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 30,
                color: Colors.white.withOpacity(0.5),
              ),
          isExpanded: true,
          items: array.toSet().toList().map((value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Padding(
                padding: const EdgeInsets.only(left: defaultPadding),
                child: Text(
                  value,
                  style: TextStyle(color: textColor),
                ),
              ),
            );
          }).toList(),
          onChanged: onChange,
        ),
      ),
    );
  }
}
