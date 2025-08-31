import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/screens/Navigation/dashboard/dashboard_page.dart';
import 'package:pinksurfing/screens/authentication/forgot_password.dart';
import 'package:pinksurfing/screens/authentication/signup.dart';
import 'package:pinksurfing/screens/authentication/widgets/social_login_button.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/app_divider.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  static const routeName = "/login";
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  Rx<bool> loading = false.obs;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isTextFieldFocused = false;
  bool isObscure = true;
  late FocusNode emailFocusNode;
  late FocusNode passwordfocusNode;
  final GlobalKey<AppPrimaryButtonState> buttonKey =
      GlobalKey<AppPrimaryButtonState>();

  @override
  void initState() {
    emailFocusNode = FocusNode();
    passwordfocusNode = FocusNode();
    emailFocusNode.addListener(() {
      setState(() {
        isTextFieldFocused = emailFocusNode.hasFocus;
      });
    });
    passwordfocusNode.addListener(() {
      setState(() {
        isTextFieldFocused = passwordfocusNode.hasFocus;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    passwordfocusNode.dispose();
    emailFocusNode.dispose();
    super.dispose();
  }

  handleLogin() async {
    if (emailController.text.isEmpty) {
      snakBar("Email is required!", context);
      return;
    } else if (passwordController.text.isEmpty) {
      snakBar("Password is required!", context);
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    try {
      buttonKey.currentState!.showLoader();
      await authProvider
          .loginUser(
              context: context,
              // email: "logicredefined@gmail.com",
              // password: "Akshay@12"
              email: emailController.text,
              password: passwordController.text)
          // context: context,
          // email: "raihandeveloper001@gmail.com",
          // password: "Raihan@001")
          .then((value) {
        buttonKey.currentState!.hideLoader();
        if (value) {
          pushReplacementRoute(context, DashboardPage.routeName);
          snakBar("User Logged In", context);
        } else {
          snakBar("Somthing went wrong. Try again later", context);
        }
      });
    } catch (err) {
      buttonKey.currentState!.hideLoader();
      log("$err");
      throw Exception(err);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            AppBar(
              backgroundColor: appbarColor,
              centerTitle: true,
              title: const Text(
                "Sign In",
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
                  const SizedBox(height: 40),
                  const TFTitle("Email"),
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: textFieldDecoration(context)
                        .copyWith(hintText: "Enter email id"),
                  ),
                  const SizedBox(height: 20),
                  const TFTitle("Password"),
                  TextFormField(
                    controller: passwordController,
                    obscureText: isObscure,
                    textInputAction: TextInputAction.done,
                    decoration: textFieldDecoration(context).copyWith(
                      hintText: "Enter password",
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
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: InkWell(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                        pushRoute(context, ForgotPassword.routeName);
                      },
                      child: const Padding(
                        padding: EdgeInsets.fromLTRB(6, 10, 10, 10),
                        child: Text(
                          "Forgot Password?",
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 70),
                  const Center(
                    child: Text(
                      "Or",
                    ),
                  ),
                  const SizedBox(height: 70),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: SocialLoginButton(
                            type: 1,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: SocialLoginButton(
                            type: 2,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: SocialLoginButton(
                            type: 3,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: SocialLoginButton(
                            type: 4,
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: AppPrimaryButton(
                key: buttonKey,
                onPressed: handleLogin,
                child: const Text("Login"),
              ),
            ),
            const SizedBox(height: 24),
            RichText(
              text: TextSpan(
                text: "   Don't have an account? ",
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: fontFamily,
                  fontSize: 14,
                  color: Color(0xff868686),
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: ' ' + "Sign Up",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        pushRoute(context, Signup.routeName);
                      },
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
    // ignore: dead_code
    return SafeArea(
      child: Stack(
        children: [
          getImage(name: "login_back", type: "2"),
          Obx(
            () => Scaffold(
              backgroundColor: loading.value ? appbarColor : Colors.transparent,
              resizeToAvoidBottomInset: false,
              body: !loading.value
                  ? Column(
                      mainAxisAlignment: (isTextFieldFocused)
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(),
                        Container(
                          width: double.infinity,
                          height: ht * 0.43,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(
                                "assets/images/img_login_base_back.webp",
                              ),
                            ),
                          ),
                          child: Align(
                            alignment: Alignment.bottomRight,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(right: 38.0),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          getImage(
                                              name: "bg_wallet",
                                              type: "1",
                                              scale: 2.2),
                                          Row(
                                            children: [
                                              Image.asset(
                                                "assets/images/img_wallet.png",
                                                scale: 2.5,
                                              ),
                                              const Text(
                                                "Wallet",
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    color: whiteColor),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                2.h10,
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Container(
                                    padding: const EdgeInsets.only(right: 5),
                                    width: wd * 0.8,
                                    child: CustomTextfield(
                                      contentPadding: const EdgeInsets.only(
                                          bottom: 2, left: 5),
                                      height: 45,
                                      focusNode: emailFocusNode,
                                      controller: emailController,
                                      onChanged: (v) {},
                                      hint: "Email Address",
                                      // fillcolor: const Color(0xFF281f5f),
                                      borderRadius: 10,
                                      border: false,
                                      suffix: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              getImage(
                                                  name: "login_button_back_1",
                                                  type: "2",
                                                  scale: 2.2),
                                              getImage(
                                                  name: "img_login_google",
                                                  type: "2",
                                                  scale: 3),
                                            ],
                                          ),
                                          Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              getImage(
                                                  name: "login_button_back_1",
                                                  type: "2",
                                                  scale: 2.2),
                                              getImage(
                                                  name: "img_login_facebook",
                                                  type: "2",
                                                  scale: 3),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                1.5.h10,
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Container(
                                    padding: const EdgeInsets.only(right: 5),
                                    width: wd * 0.8,
                                    child: CustomTextfield(
                                      contentPadding: const EdgeInsets.only(
                                          bottom: 2, left: 5),
                                      shadow: true,
                                      borderRadius: 10,
                                      isObsecure: isObscure,
                                      height: 45,
                                      border: false,
                                      focusNode: passwordfocusNode,
                                      controller: passwordController,
                                      suffix: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isObscure = !isObscure;
                                          });
                                        },
                                        icon: Icon(
                                          isObscure
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      onChanged: (v) {},
                                      hint: "Password",
                                      // fillcolor: textfieldFillColor,
                                    ),
                                  ),
                                ),
                                1.5.h10,
                                MyButton(
                                  ontap: () async {
                                    loading(true);
                                    // await authProvider
                                    //     .loginUser(
                                    //         context: context,
                                    //         // email: "logicredefined@gmail.com",
                                    //         // password: "Akshay@12"
                                    //         email: emailController.text,
                                    //         password: passwordController.text)
                                    //     // context: context,
                                    //     // email: "raihandeveloper001@gmail.com",
                                    //     // password: "Raihan@001")
                                    //     .then((value) {
                                    //   if (value) {
                                    //     pushReplacementRoute(
                                    //         context, "/navigation");
                                    //     snakBar("User Logged In", context);
                                    //   } else {
                                    //     snakBar(
                                    //         "Somthing went wrong. Try again later",
                                    //         context);
                                    //   }
                                    // });
                                    // loading(false);
                                  },
                                  height: 40,
                                  width: wd * 0.35,
                                  text: "Sign In",
                                  fontSize: 18,
                                  // color: const Color(0xFF281f5f),
                                  color: textfieldFillColor,
                                ),
                                1.h10,
                                InkWell(
                                  onTap: () {
                                    pushRoute(context, ForgotPassword.routeName);
                                  },
                                  child: const Text(
                                    "Recover password",
                                    style: normalText,
                                  ),
                                ),
                                // 0.5.h10,
                                Container(
                                  height: 40,
                                  alignment: Alignment.center,
                                  width: double.infinity,
                                  color: Colors.black,
                                  child: GestureDetector(
                                    onTap: () {
                                      pushRoute(context, Signup.routeName);
                                    },
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          const TextSpan(
                                            text: "Don't have account?",
                                            style: normalText,
                                          ),
                                          TextSpan(
                                            text: "Sign Up Here!",
                                            style: normalText.copyWith(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : const Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }
}
