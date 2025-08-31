import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:pinksurfing/utils/widgets/dropdown_custom.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';

class Send extends StatefulWidget {
  const Send({super.key});

  @override
  State<Send> createState() => _SendState();
}

class _SendState extends State<Send> {
  late final TextEditingController amountController;
  late final TextEditingController addressController;
  String defaultCoinValue = "BTC";
  List<String> currencyList = ["BTC", "ETH", "USDT", "MYBIZ"];

  @override
  void initState() {
    amountController = TextEditingController();
    addressController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                "assets/images/cash_gun.gif",
                scale: 4,
              ),
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TFTitle("USD"),
                TextField(
                  textAlign: TextAlign.center,
                  decoration: textFieldDecoration(context, alwaysBorder: true).copyWith(
                    fillColor: Colors.black,
                    filled: true,
                    hintText: '00000',
                  ),
                ),
              ],
            ),
            2.h10,
            Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "~0",
                    style: normalText.copyWith(fontSize: 18),
                  ),
                  1.h10,
                  Text(
                    "Current Price 1 BTC = 43000 USD",
                    style: normalText.copyWith(fontSize: 16),
                  ),
                ],
              ),
            ),
            2.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const TFTitle("Send"),
                MyDropDown(
                  onChange: (val) {
                    setState(() {
                      defaultCoinValue = val!;
                    });
                  },
                  fillColor: cardBG,
                  textColor: whiteColor,
                  array: currencyList,
                  defaultValue: defaultCoinValue,
                ),
              ],
            ),
            2.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TFTitle("Address"),
                TextField(
                  decoration: textFieldDecoration(context).copyWith(
                    hintText: "Wallet Address",
                  ),
                ),
              ],
            ),
            4.h10,
            Align(
              alignment: Alignment.center,
              child: AppPrimaryButton(
                child: const Text("SEND"),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
