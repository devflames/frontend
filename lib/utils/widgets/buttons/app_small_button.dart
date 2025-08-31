import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

import '../../constants/color_const.dart';

///
/// Created by Auro on 08/07/24
///

class AppSmallButton extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;

  const AppSmallButton({super.key, this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: buttonBG,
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
          width: 1,
        ),
      ),
      child: Text(
        "$title",
        style: const TextStyle(
          fontSize: 12,
        ),
      ),
    );
  }
}

class AppSmallFilledButton extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;
  final Color? color;

  const AppSmallFilledButton({
    super.key,
    this.title,
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: color ?? primaryColor,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
          child: Text(
            "$title",
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
