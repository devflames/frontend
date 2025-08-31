import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';
import 'package:pinput/pinput.dart';

class GoogleAuthenticator extends StatefulWidget {
  const GoogleAuthenticator({super.key});

  @override
  State<GoogleAuthenticator> createState() => _GoogleAuthenticatorState();
}

class _GoogleAuthenticatorState extends State<GoogleAuthenticator> {
  bool isObsecure = true;
  late final TextEditingController backupKeyController;
  late final TextEditingController passwordController;
  late final TextEditingController otpController;

  final defaultPinTheme = PinTheme(
    width: 45,
    height: 45,
    textStyle: const TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
    decoration: BoxDecoration(
      color: whiteColor,
      border: Border.all(color: const Color.fromARGB(234, 96, 96, 96)),
      borderRadius: BorderRadius.circular(5),
    ),
  );

  @override
  void initState() {
    backupKeyController = TextEditingController();
    passwordController = TextEditingController();
    otpController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              "Google Authenticator",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Text(
                      "2FA Backup Key",
                      style: TextStyle(color: whiteColor),
                    ),
                  ),
                  0.3.h10,
                  CustomTextfield(
                    fillcolor: whiteColor,
                    borderRadius: 10,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    style: const TextStyle(color: Colors.black),
                    shadow: false,
                    controller: backupKeyController,
                    onChanged: (v) {},
                    hint: "Enter Key",
                    suffix: Padding(
                      padding: const EdgeInsets.only(bottom: 2, left: 2),
                      child: ElevatedButton(
                        style: ButtonStyle(
                          shape:
                              MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                          backgroundColor: const MaterialStatePropertyAll(blackColor),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Copy",
                          style: TextStyle(color: whiteColor),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              1.h10,
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Text(
                        "Download and Install",
                        style: TextStyle(color: whiteColor),
                      ),
                    ),
                    0.3.h10,
                    Align(
                      alignment: Alignment.center,
                      child: getImage(name: "ic_playstore", type: "1"),
                    ),
                  ],
                ),
              ),
              1.h10,
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Text(
                        "Scan QR",
                        style: TextStyle(color: whiteColor),
                      ),
                    ),
                    0.3.h10,
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(defaultPadding),
                          color: whiteColor,
                        ),
                        height: 220,
                        width: 220,
                      ),
                    ),
                  ],
                ),
              ),
              1.h10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Text(
                      "Password",
                      style: TextStyle(color: whiteColor),
                    ),
                  ),
                  0.3.h10,
                  CustomTextfield(
                    isObsecure: isObsecure,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    style: const TextStyle(color: Colors.black),
                    shadow: false,
                    controller: passwordController,
                    onChanged: (v) {},
                    hint: "password",
                    fillcolor: whiteColor,
                    borderRadius: 10,
                    suffix: IconButton(
                      onPressed: () {
                        setState(() {
                          isObsecure = !isObsecure;
                        });
                      },
                      icon: Icon(
                        isObsecure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              1.5.h10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Text(
                      "Enter 2FA code from the app",
                      style: TextStyle(color: whiteColor),
                    ),
                  ),
                  0.3.h10,
                  Align(
                    alignment: Alignment.center,
                    child: Pinput(
                      length: 6,
                      controller: otpController,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: defaultPinTheme,
                      submittedPinTheme: defaultPinTheme,
                      // validator: (s) {
                      //   return s == '2222' ? null : 'Pin is incorrect';
                      // },
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      onCompleted: (pin) => print(pin),
                    ),
                  ),
                ],
              ),
              2.h10,
              MyButton(
                width: wd * 0.8,
                height: 60,
                shadow: false,
                ontap: () {},
                text: "SUBMIT",
                fontSize: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
