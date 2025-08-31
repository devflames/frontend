import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/screens/authentication/otp_verification.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/app_divider.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';
import 'package:provider/provider.dart';

import '../../utils/widgets/buttons/app_primary_button.dart';
import '../../utils/widgets/tf_title.dart';

class Signup extends StatefulWidget {
  static const routeName = "/signup";
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<AppPrimaryButtonState> buttonKey =
      GlobalKey<AppPrimaryButtonState>();
  bool isAgreed = false;
  late FocusNode passwordfocusNode;
  late FocusNode passwordfocusNode2;
  bool isTextFieldFocused = false;
  bool isObscure = true;
  bool isTextFieldFocused2 = false;
  bool isObscure2 = true;

  @override
  void initState() {
    passwordfocusNode = FocusNode();
    passwordfocusNode2 = FocusNode();
    passwordfocusNode.addListener(() {
      setState(() {
        isTextFieldFocused = passwordfocusNode.hasFocus;
      });
    });
    passwordfocusNode2.addListener(() {
      setState(() {
        isTextFieldFocused2 = passwordfocusNode2.hasFocus;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    passwordfocusNode.dispose();
    passwordfocusNode2.dispose();
    super.dispose();
  }

  handleSignUp() async {
    if (emailController.text.isEmpty) {
      snakBar("Email is required!", context);
      return;
    } else if (passwordController.text.isEmpty) {
      snakBar("Password is required!", context);
      return;
    } else if (phoneController.text.isEmpty) {
      snakBar("Phone number is required!", context);
      return;
    } else if (passwordController.text != confirmPasswordController.text) {
      snakBar(
          "Both passwords and confirm password must have same value!", context);
      return;
    } else if (!isAgreed) {
      snakBar("Agree to continue!", context);
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    try {
      buttonKey.currentState!.showLoader();
      await authProvider
          .sendOtp(emailController.text, true, context)
          .then((value) {
        buttonKey.currentState!.hideLoader();
        if (value) {
          Navigator.pushNamed(
            context,
            OtpScreen.routeName,
            arguments: {
              'phone_number': phoneController.text,
              'email': emailController.text,
              'firstName': firstnameController.text,
              'lastName': lastnameController.text,
              'password': passwordController.text,
            },
          );
          // nextPageRoute(
          //   context,
          //   OtpScreen(
          //     username: phoneController.text,
          //     email: emailController.text,
          //     firstName: firstnameController.text,
          //     lastName: lastnameController.text,
          //     password: passwordController.text,
          //   ),
          // );
        }
      });
    } catch (err) {
      buttonKey.currentState!.hideLoader();
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    return SafeArea(
      child: Scaffold(
        body: BlurryScaffold(
          child: Column(
            children: [
              AppBar(
                backgroundColor: appbarColor,
                centerTitle: true,
                title: const Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              AppDivider(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const TFTitle("Your First Name"),
                    TextFormField(
                      controller: firstnameController,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      decoration: textFieldDecoration(context)
                          .copyWith(hintText: "Enter your first name"),
                    ),
                    const SizedBox(height: 20),
                    const TFTitle("Your Last Name"),
                    TextFormField(
                      controller: lastnameController,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      decoration: textFieldDecoration(context)
                          .copyWith(hintText: "Enter your last name"),
                    ),
                    const SizedBox(height: 20),
                    const TFTitle("Your Phone Number"),
                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      decoration: textFieldDecoration(context)
                          .copyWith(hintText: "Enter your phone number"),
                    ),
                    const SizedBox(height: 20),
                    const TFTitle("Your Email"),
                    TextFormField(
                      controller: emailController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      decoration: textFieldDecoration(context)
                          .copyWith(hintText: "Enter email id"),
                    ),
                    const SizedBox(height: 20),
                    const TFTitle("Password"),
                    TextFormField(
                      controller: passwordController,
                      obscureText: isObscure,
                      textInputAction: TextInputAction.next,
                      decoration: textFieldDecoration(context).copyWith(
                        hintText: "*********************",
                        suffixIcon: IconButton(
                          icon: Icon(
                            isObscure ? Icons.visibility_off : Icons.visibility,
                            color: Colors.grey,
                            size: 22,
                          ),
                          onPressed: () {
                            setState(() {
                              isObscure = !isObscure;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const TFTitle("Confirm Password"),
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: isObscure2,
                      textInputAction: TextInputAction.next,
                      decoration: textFieldDecoration(context).copyWith(
                        hintText: "*********************",
                        suffixIcon: IconButton(
                          icon: Icon(
                            isObscure2
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                            size: 22,
                          ),
                          onPressed: () {
                            setState(() {
                              isObscure2 = !isObscure2;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const SizedBox(height: 24),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: isAgreed,
                          onChanged: (c) {
                            setState(() {
                              isAgreed = !isAgreed;
                            });
                          },
                        ),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              text:
                                  "I certify that I am 18 years old or older agree to",
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontFamily: fontFamily,
                                fontSize: 14,
                                color: Color(0xff868686),
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: " User Agreement ",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: primaryColor,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      FocusScope.of(context)
                                          .requestFocus(FocusNode());
                                      pushRoute(context, Signup.routeName);
                                    },
                                ),
                                const TextSpan(
                                  text: "   and   ",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                TextSpan(
                                  text: " Privacy Policy ",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: primaryColor,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      FocusScope.of(context)
                                          .requestFocus(FocusNode());
                                      pushRoute(context, Signup.routeName);
                                    },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: AppPrimaryButton(
                  key: buttonKey,
                  onPressed: handleSignUp,
                  child: const Text("Submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
