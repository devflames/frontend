import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 04/07/24
///

const logos = [
  AppAssets.apple,
  AppAssets.google,
  AppAssets.twitter,
  AppAssets.fb,
];

class SocialLoginButton extends StatelessWidget {
  final int? type;
  final VoidCallback? onTap;

  const SocialLoginButton({
    super.key,
    this.type,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 75,
        width: 75,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: Color(0x409747FF),
              offset: Offset(10, 10),
              blurRadius: 64.5,
            )
          ],
          color: scaffoldBgColor,
          border: const GradientBoxBorder(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF933FFF),
                Color(0xFFB882FF),
              ],
              stops: [0.555, 1.0],
            ),
            width: 3,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: SvgPicture.asset(
          logos[type! - 1],
        ),
      ),
    );
  }
}
