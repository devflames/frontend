import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 11/07/24
///

class TwoStepVerificationTile extends StatelessWidget {
  final String title;
  final bool? enabled;
  final VoidCallback? onTap;

  const TwoStepVerificationTile({
    super.key,
    this.title = '',
    this.enabled = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: const GradientBoxBorder(
          gradient: borderGradient,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text("$title"),
          ),
          const SizedBox(width: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            color: primaryColor,
            child: InkWell(
              onTap: () {},
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: const Text(
                  "Enable",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
