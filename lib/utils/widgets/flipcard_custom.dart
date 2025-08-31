import 'package:flip_card/flip_card.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:qr_flutter/qr_flutter.dart';

class CustomFlipCard extends StatefulWidget {
  final Widget front;
  final FlipCardController? controller;

  const CustomFlipCard({
    super.key,
    required this.front,
    this.controller,
  });

  @override
  State<CustomFlipCard> createState() => _CustomFlipCardState();
}

class _CustomFlipCardState extends State<CustomFlipCard> {
  @override
  Widget build(BuildContext context) {
    return FlipCard(
      controller: widget.controller,
      fill: Fill.fillBack,
      direction: FlipDirection.VERTICAL,
      front: widget.front,
      back: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: cardBG,
          border: const GradientBoxBorder(gradient: borderGradient, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Container(
              color: primaryColor,
              height: 100,
              width: 100,
              child: QrImageView(
                // data: UserProvider.userModel.value.userInfo!.wallets!.eth
                //     .toString(),
                data: "F weewewewewu",
                version: QrVersions.auto,
                size: 200.0,
              ),
            ),
            const SizedBox(width: 20),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Scan and download the",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    "PinkSurfing",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: Color(0xffF327EE),
                    ),
                  ),
                  Text(
                    "App now.",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
