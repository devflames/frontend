import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';

class SettingsTile extends StatelessWidget {
  final String name;
  final String icon;
  final Color color;
  final Function()? ontap;
  final Widget? action;
  const SettingsTile({
    super.key,
    required this.icon,
    required this.name,
    this.action,
    this.ontap,
    this.color = primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultPadding / 2),
          color: color,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                getImage(name: icon, type: "2", scale: 4),
                // const Icon(
                //   Icons.password_outlined,
                //   color: whiteColor,
                // ),
                1.w10,
                Text(
                  name,
                  style: normalText,
                ),
              ],
            ),
            Row(
              children: [
                action ?? const SizedBox(),
                1.w10,
                const Icon(
                  Icons.keyboard_arrow_right,
                  color: whiteColor,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
