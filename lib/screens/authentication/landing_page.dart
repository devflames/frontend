import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/authentication/intro_page.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';

///
/// Created by Auro on 04/07/24
///

class LandingPage extends StatelessWidget {
  static const routeName = "/landing";

  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: BlurryScaffold(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.translate(
              offset: Offset(size.width * 0.4, 10),
              child: Transform.scale(
                scale: 4,
                child: Image.asset(
                  AppAssets.bitcoin_1,
                  height: 100,
                ),
              ),
            ),
            // const SizedBox(height: 80),
            Center(
              child: Column(
                children: [
                  Image.asset(
                    AppAssets.logoSvg,
                    height: 140,
                    width: 140,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "PinkSurfing",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: AppPrimaryButton(
                child: const Text("Get Started"),
                onPressed: () {
                  pushReplacementRoute(context, IntroPage.routeName);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
