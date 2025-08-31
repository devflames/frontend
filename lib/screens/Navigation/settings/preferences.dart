import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class Preferences extends StatefulWidget {
  const Preferences({super.key});

  @override
  State<Preferences> createState() => _PreferencesState();
}

class _PreferencesState extends State<Preferences> {
  final TextEditingController localCurrencyController = TextEditingController();
  final TextEditingController timeZoneController = TextEditingController();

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
              "Preferences",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            1.5.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    "Local Currency",
                    style: TextStyle(color: whiteColor),
                  ),
                ),
                CustomTextfield(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  shadow: false,
                  controller: localCurrencyController,
                  onChanged: (v) {},
                  hint: "Local Currency",
                  fillcolor: whiteColor,
                  borderRadius: 10,
                ),
              ],
            ),
            2.5.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    "Time Zone",
                    style: TextStyle(color: whiteColor),
                  ),
                ),
                CustomTextfield(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  shadow: false,
                  controller: timeZoneController,
                  onChanged: (v) {},
                  hint: "Time Zone",
                  fillcolor: whiteColor,
                  borderRadius: 10,
                ),
              ],
            ),
            3.h10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: MyButton(
                borderRadius: 10,
                width: double.infinity,
                shadow: false,
                ontap: () {},
                text: "SAVE",
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
