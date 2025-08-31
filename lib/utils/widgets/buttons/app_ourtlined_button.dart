import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

import '../../global.dart';

///
/// Created by Auro on 06/07/24
///

class AppOutlinedButton extends StatelessWidget {
  final String title;
  final String? asset;
  final VoidCallback? onTap;
  final double? fontSize;
  final bool isCancel;

  const AppOutlinedButton({
    super.key,
    this.title = '',
    this.onTap,
    this.asset,
    this.fontSize,
    this.isCancel = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: buttonBG,
        border: GradientBoxBorder(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isCancel
                ? [
                    Colors.red,
                    Colors.red.withOpacity(0.7),
                  ]
                : [
                    Color(0xFF933FFF),
                    Color(0xFFB882FF),
                  ],
            stops: [0.555, 1.0],
          ),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: fontSize ?? 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (asset != null)
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: SvgPicture.asset(
                    asset!,
                    height: 16,
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    return OutlinedButton(
      onPressed: onTap,
      style: const ButtonStyle(),
      child: Text(
        "$title",
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xff6A6A6A),
          fontFamily: fontFamily,
          letterSpacing: 1,
        ),
      ),
      // padding: EdgeInsets.all(16),
      // borderSide: BorderSide(color: Color(0xff6A6A6A)),
      // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
    );
  }
}
