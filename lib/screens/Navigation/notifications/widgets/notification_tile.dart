import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 10/07/24
///

class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: const GradientBoxBorder(
          gradient: borderGradient,
          width: 1,
        ),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Text("Price has increased by 5% in the last 24 hours."),
          ),
          SizedBox(width: 16),
          Text(
            "Just Now",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
