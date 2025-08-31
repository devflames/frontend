import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/explore/pay_and_recieve/widgets/receive.dart';
import 'package:pinksurfing/screens/Navigation/explore/pay_and_recieve/widgets/send.dart';
import 'package:pinksurfing/screens/Navigation/home/widgets/custom_tab_bar.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

///
/// Created by Auro on 14/07/24
///

class PayAndReceivePage extends StatefulWidget {
  static const routeName = "/pay-receive";

  const PayAndReceivePage({super.key});

  @override
  State<PayAndReceivePage> createState() => _PayAndReceivePageState();
}

class _PayAndReceivePageState extends State<PayAndReceivePage> {
  int type = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarColor,
        centerTitle: true,
        title: const Text(
          "Pay and Receive",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: BlurryScaffold(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: CustomTabBar(
                      title: "Send",
                      isSelected: type == 1,
                      onTap: () {
                        setState(() {
                          type = 1;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTabBar(
                      title: "Receive",
                      isSelected: type == 2,
                      onTap: () {
                        setState(() {
                          type = 2;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: cardBG,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(
                    milliseconds: 300,
                  ),
                  child: type == 1 ? const Send() : const Receive(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
