import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

class OtpScreen extends StatefulWidget {
  static const routeName = "/verifyotp";
  // final String username;
  final String email;
  final String phone;
  final String password;
  final String firstName;
  final String lastName;

  const OtpScreen(
      {super.key,
      // required this.username,
      required this.email,
      required this.password,
      required this.firstName,
      required this.lastName,
      required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late final TextEditingController otpController;
  final GlobalKey<AppPrimaryButtonState> buttonKey =
      GlobalKey<AppPrimaryButtonState>();

  final defaultPinTheme = PinTheme(
    width: 60,
    height: 60,
    textStyle: const TextStyle(
        fontSize: 20,
        color: Color.fromRGBO(30, 60, 87, 1),
        fontWeight: FontWeight.w600),
    decoration: BoxDecoration(
      color: whiteColor,
      border: Border.all(color: const Color.fromARGB(234, 96, 96, 96)),
      borderRadius: BorderRadius.circular(5),
    ),
  );

  @override
  void initState() {
    otpController = TextEditingController();
    super.initState();
  }

  handleVerification() async {
    if (otpController.text.isEmpty) {
      snakBar("Please enter OTP first.", context);
      return;
    }
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    buttonKey.currentState!.showLoader();
    await authProvider.register(
      phone: widget.phone,
      context: context,
      email: widget.email,
      password: widget.password,
      otp: otpController.text,
      firstName: widget.firstName,
      lastName: widget.lastName,
      // username: widget.username,
    );
    buttonKey.currentState!.hideLoader();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarColor,
        centerTitle: true,
        title: const Text(
          "OTP Verification",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: BlurryScaffold(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: ListView(
                children: [
                  const SizedBox(height: 100),
                  Text(
                    "Verify your OTP sent to your E-mail",
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall!
                        .copyWith(color: whiteColor, fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(5),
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
                  // MyButton(
                  //   ontap: () async {
                  //     await authProvider
                  //         .register(
                  //       context: context,
                  //       email: widget.email,
                  //       password: widget.password,
                  //       otp: otpController.text,
                  //       firstName: widget.firstName,
                  //       lastName: widget.lastName,
                  //       username: widget.username,
                  //     )
                  //         .then((value) {
                  //       if (value) {
                  //         pushRoute(context, "/login");
                  //         snakBar("Now Login with credential.", context);
                  //       } else {
                  //         snakBar("Wrong OTP try again later", context);
                  //       }
                  //     });
                  //   },
                  //   text: "Verify OTP",
                  //   color: Colors.black,
                  // ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: AppPrimaryButton(
                key: buttonKey,
                onPressed: handleVerification,
                child: const Text("Verify OTP"),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
