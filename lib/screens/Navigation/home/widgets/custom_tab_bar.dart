import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

import '../../../../utils/constants/color_const.dart';

///
/// Created by Auro on 06/07/24
///

class CustomTabBar extends StatelessWidget {
  final String? title;
  final bool isSelected;
  final VoidCallback? onTap;

  const CustomTabBar({
    super.key,
    this.title,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? tabSelectedColor : Colors.white.withOpacity(0.1),
          border: isSelected
              ? const GradientBoxBorder(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF933FFF),
                      Color(0xFFB882FF),
                    ],
                    stops: [0.555, 1.0],
                  ),
                  width: 2,
                )
              : Border.all(
                  width: 1,
                  color: Colors.white.withOpacity(0.1),
                ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          "$title",
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
