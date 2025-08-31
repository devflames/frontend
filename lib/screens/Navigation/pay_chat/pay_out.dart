import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class Payout extends StatefulWidget {
  const Payout({super.key});

  @override
  State<Payout> createState() => _PayoutState();
}

class _PayoutState extends State<Payout> {
  late final TextEditingController searchController;
  late final TextEditingController pasPayIdController;
  @override
  void initState() {
    searchController = TextEditingController();
    pasPayIdController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: customAppbar(autoImplyLeading: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    "Add Someone",
                    style: TextStyle(color: whiteColor),
                  ),
                ),
                0.5.h10,
                CustomTextfield(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  style: normalText.copyWith(color: whiteColor),
                  fillcolor: blackColor,
                  controller: searchController,
                  onChanged: (v) {},
                  hint: "Search",
                )
              ],
            ),
            2.h10,
            CustomTextfield(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              contentPadding: const EdgeInsets.symmetric(vertical: 1, horizontal: 10),
              style: normalText.copyWith(color: blackColor),
              fillcolor: whiteColor,
              borderRadius: 10,
              controller: pasPayIdController,
              shadow: false,
              onChanged: (v) {},
              hint: "Enter PSPAY ID",
            ),
            2.h10,
            Text(
              "--OR--",
              style: normalText.copyWith(fontStyle: FontStyle.italic),
            ),
            2.h10,
            MyButton(
              height: ht * 0.06,
              width: wd * 0.8,
              borderRadius: 30,
              shadow: false,
              ontap: () {},
              text: "SCAN QR CODE",
              fontSize: 14,
            ),
            2.h10,
            MyButton(
              color: Colors.blue,
              height: ht * 0.06,
              width: wd * 0.7,
              borderRadius: 30,
              shadow: false,
              ontap: () {},
              text: "ADD TO CHAT",
              fontSize: 14,
            ),
          ],
        ),
      ),
    );
  }
}
