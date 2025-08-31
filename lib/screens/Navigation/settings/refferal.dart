import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class Refferal extends StatefulWidget {
  const Refferal({super.key});

  @override
  State<Refferal> createState() => _RefferalState();
}

class _RefferalState extends State<Refferal> {
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              "Refferal",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Use the code to Refer Friends",
                  style: normalText.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                1.h10,
                Container(
                  color: whiteColor,
                  height: 200,
                  width: 200,
                  child: const Text(
                    "QR Code",
                    textAlign: TextAlign.center,
                  ),
                ),
                2.h10,
                
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          splashColor: Colors.grey,
                          splashRadius: 20,
                          onPressed: () {},
                          icon: const Icon(
                            Icons.copy,
                            color: whiteColor,
                            size: 30,
                          ),
                        ),
                        0.5.h10,
                        const Text(
                          "Copy",
                          style: TextStyle(color: whiteColor),
                        )
                      ],
                    ),
                    2.w10,
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          splashColor: Colors.grey,
                          splashRadius: 20,
                          onPressed: () {},
                          icon: const Icon(
                            Icons.share,
                            color: whiteColor,
                            size: 30,
                          ),
                        ),
                        0.5.h10,
                        const Text(
                          "Share",
                          style: TextStyle(color: whiteColor),
                        ),
                      ],
                    ),
                  ],
                ),
              
              ],
            ),
          ),
        ],
      ),
    );
  }
}
