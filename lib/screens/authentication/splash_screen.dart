import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/dashboard/dashboard_page.dart';
import 'package:pinksurfing/screens/authentication/landing_page.dart';
import 'package:pinksurfing/screens/authentication/login.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = "/splash";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to another page after 2 seconds
    Timer(const Duration(seconds: 2), () async {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      authProvider.checkSignIn();
      authProvider.getTokenLocal();
      log(authProvider.isSignedIn.toString());
      if (authProvider.isSignedIn) {
        await userProvider.fetchUser(context).then((value) {
          if (value) {
            // pushReplacementRoute(context, "/navigation");
            pushReplacementRoute(context, DashboardPage.routeName);
            // snakBar("Welcome Back!", context);
          } else {
            pushReplacementRoute(context, Login.routeName);
            // snakBar("Please Login!", context);
          }
        });
      } else {
        if (authProvider.isFirstTime) {
          pushReplacementRoute(context, LandingPage.routeName);
        } else {
          pushReplacementRoute(context, Login.routeName);
        }
        // snakBar("Please Login!", context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: getImage(
            name: "splash_bg",
            type: "2",
            fit: BoxFit.fill,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            getImage(
              name: "splash_logo",
              type: "2",
              scale: 2,
            ),
            2.h10,
            getImage(
              name: "splash_pink_surfing",
              type: "2",
              scale: 3,
            ),
            getImage(
              name: "splash_mybiz",
              type: "2",
              scale: 3,
            ),
            2.h10,
            getImage(
              name: "splash_peoples_crypto",
              type: "2",
              scale: 2,
            ),
            2.h10,
            getImage(
              name: "splash_peoples_coin",
              type: "2",
              scale: 2,
            ),
          ],
        ),
      ],
    );
  }
}
