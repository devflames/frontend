import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 14/07/24
///

class BusinessTabs extends StatelessWidget {
  const BusinessTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        BusinessTab(
          title: "Filter",
          active: true,
        ),
        const SizedBox(width: 12),
        BusinessTab(
          title: "Industry",
          active: false,
        ),
        const SizedBox(width: 12),
        BusinessTab(
          title: "location",
          active: false,
        ),
      ],
    );
  }
}

class BusinessTab extends StatelessWidget {
  final String title;
  final bool active;

  const BusinessTab({
    super.key,
    this.title = '',
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: active ? primaryColor.withOpacity(0.5) : Colors.transparent,
        border: const GradientBoxBorder(
          gradient: borderGradient,
          width: 2,
        ),
      ),
      child: Text(title),
    );
  }
}
