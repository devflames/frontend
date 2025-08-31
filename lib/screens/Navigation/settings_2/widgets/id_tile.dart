import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 10/07/24
///

class IDCard extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;

  const IDCard({super.key, this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cardBG,
          borderRadius: BorderRadius.circular(12),
          border: const GradientBoxBorder(
            gradient: borderGradient,
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SvgPicture.asset(
              AppAssets.document,
              height: 100,
            ),
            const SizedBox(height: 20),
            Text(
              "$title",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
