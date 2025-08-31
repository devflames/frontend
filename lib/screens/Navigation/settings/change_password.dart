import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmNewPasswordController = TextEditingController();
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
              "Change Login Password",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            1.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    "Old Password",
                    style: TextStyle(color: whiteColor),
                  ),
                ),
                CustomTextfield(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  style: textFieldStyle.copyWith(color: Colors.black),
                  shadow: false,
                  controller: oldPasswordController,
                  onChanged: (v) {},
                  hint: "Old Password",
                  fillcolor: whiteColor,
                  borderRadius: 10,
                ),
              ],
            ),
            1.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    "New Password",
                    style: TextStyle(color: whiteColor),
                  ),
                ),
                CustomTextfield(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  style: textFieldStyle.copyWith(color: Colors.black),
                  shadow: false,
                  controller: newPasswordController,
                  onChanged: (v) {},
                  hint: "New Password",
                  fillcolor: whiteColor,
                  borderRadius: 10,
                ),
              ],
            ),
            1.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    "Confirm New Password",
                    style: TextStyle(color: whiteColor),
                  ),
                ),
                CustomTextfield(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  style: textFieldStyle.copyWith(color: Colors.black),
                  shadow: false,
                  controller: newPasswordController,
                  onChanged: (v) {},
                  hint: "Confirm New Password",
                  fillcolor: whiteColor,
                  borderRadius: 10,
                ),
              ],
            ),
            2.h10,
            MyButton(
              borderRadius: 10,
              width: double.infinity,
              shadow: false,
              ontap: () {},
              text: "UPDATE",
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
