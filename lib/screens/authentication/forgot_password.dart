import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class ForgotPassword extends StatefulWidget {
  static const routeName = "/forgotPassword";
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController emailController = TextEditingController();
  bool isAgreed = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appbarColor,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                getImage(name: "login_image", type: "1", height: ht * 0.5, fit: BoxFit.cover),
                Positioned(
                  top: 10,
                  child: getImage(name: "img_logo", type: "2"),
                ),
              ],
            ),
            1.5.h10,
            Container(
              color: whiteColor,
              child: Column(
                children: [
                  2.h10,
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Reset Login Password",
                      style: appbarHeading.copyWith(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                  2.5.h10,
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "For security purpose no withdrawl are permitted for 24 hours after modification of security methods.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w400),
                    ),
                  ),
                  2.h10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Text("Email Address"),
                      ),
                      CustomTextfield(
                        contentPadding: const EdgeInsets.only(bottom: 5, left: 10, right: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        style: const TextStyle(color: blackColor),
                        controller: emailController,
                        onChanged: (v) {},
                        hint: "Email Address",
                        fillcolor: whiteColor,
                        borderRadius: 10,
                      ),
                    ],
                  ),
                  2.h10,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: MyButton(
                      borderRadius: 30,
                      ontap: () {},
                      height: 50,
                      width: double.infinity,
                      text: "RECOVER",
                      fontSize: 17,
                    ),
                  ),
                  2.h10,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
