import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_tile.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_small_button.dart';

///
/// Created by Auro on 07/07/24
///

class ProfileAssets extends StatelessWidget {
  ProfileAssets({super.key});

  List<Map<String, dynamic>> data = [
    {
      "name": "BTC",
      "price": 0,
    },
    {
      "name": "ETH",
      "price": 0,
    },
    {
      "name": "USDT",
      "price": 0,
    },
    {
      "name": "MYBIZ",
      "price": 0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ProfileExpandableTile(
      headingWidget: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            getImage(name: "coins", type: "2", scale: 2),
            const SizedBox(width: 16),
            const Text(
              "PS Assets",
              style: TextStyle(
                fontSize: 18,
              ),
            ),
            const Spacer(),
            SvgPicture.asset(
              AppAssets.cliGraph,
              height: 26,
            )
          ],
        ),
      ),
      collapsedWidget: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    border: GradientBoxBorder(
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
                  child: SvgPicture.asset(AppAssets.transfer, height: 14),
                ),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Total Balance",
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      "0.00000 USD",
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            CustomProgressBar(
              progress: 0.5,
              height: 26,
              backgroundColor: const Color(0xff28272E),
              progressColor: primaryColor,
              borderRadius: BorderRadius.circular(15),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(
                  child: Text(
                    "Growth Accounts",
                    style: TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  "Current Accounts",
                  style: TextStyle(
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      expandedWidget: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            ...data.map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${e['name']}",
                            ),
                          ),
                          Text(
                            "${e['price'].toStringAsFixed(4)}",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 30),
                    AppSmallButton(
                      title: "Buy",
                      onTap: () {},
                    ),
                    const SizedBox(width: 16),
                    AppSmallButton(
                      title: "Sell",
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      tapBodyToExpand: true, // Allows the body to be tapped to expand/collapse
    );
  }
}

class CustomProgressBar extends StatelessWidget {
  final double progress;
  final double height;
  final Color backgroundColor;
  final Color progressColor;
  final BorderRadius borderRadius;

  const CustomProgressBar({
    super.key,
    required this.progress,
    required this.height,
    required this.backgroundColor,
    required this.progressColor,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                color: progressColor,
                borderRadius: borderRadius,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Make sure to define the ProfileExpandableTile as shown in your original code.
