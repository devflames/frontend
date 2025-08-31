import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 11/07/24
///

class ShareFragment extends StatelessWidget {
  const ShareFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: cardBG,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Copy link",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      "https://pinksurfing.com",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    AppAssets.copy,
                    height: 30,
                  )
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
