import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/dropdown_custom.dart';

class ChangeLanguage extends StatefulWidget {
  const ChangeLanguage({super.key});

  @override
  State<ChangeLanguage> createState() => _ChangeLanguageState();
}

class _ChangeLanguageState extends State<ChangeLanguage> {
  String language = "English";
  List<String> languageList = [
    "English",
    "Spanish",
    "French",
    "German",
    "Japanese",
    "Korean",
    "Chinese",
    "Turkish",
  ];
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
              "Update Language",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Row(
              children: [
                Flexible(
                  child: MyDropDown(
                    array: languageList,
                    defaultValue: language,
                    onChange: (v) {
                      setState(() {
                        language = v!;
                      });
                    },
                  ),
                ),
              ],
            ),
            2.h10,
            MyButton(
              width: double.infinity,
              height: 60,
              shadow: false,
              ontap: () {},
              text: "SAVE",
            ),
          ],
        ),
      ),
    );
  }
}
