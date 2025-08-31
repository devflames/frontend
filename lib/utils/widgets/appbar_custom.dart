import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';

AppBar customAppbar({
  final String? title,
  final List<Widget>? actions,
  final Widget? leading,
  final bool? autoImplyLeading,
}) {
  return AppBar(
    centerTitle: true,
    iconTheme: const IconThemeData(color: whiteColor),
    titleTextStyle: appbarHeading.copyWith(fontSize: 17),
    automaticallyImplyLeading: autoImplyLeading ?? false,
    leading: leading,
    backgroundColor: appbarColor,
    shape: RoundedRectangleBorder(
      side: const BorderSide(color: borderColor),
      borderRadius: BorderRadius.circular(8),
    ),
    title: title != null
        ? Text(
            title,
            style: appbarHeading,
          )
        : getImage(name: "img_logo_1", type: "2", scale: 2),
    actions: actions,
  );
}
