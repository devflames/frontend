import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/widgets/two_step_verification_tile.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

///
/// Created by Auro on 11/07/24
///

class TwoStepVerificationPage extends StatefulWidget {
  static const routeName = "/two-step-verification";

  const TwoStepVerificationPage({super.key});

  @override
  State<TwoStepVerificationPage> createState() =>
      _TwoStepVerificationPageState();
}

class _TwoStepVerificationPageState extends State<TwoStepVerificationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurryScaffold(
        child: Column(
          children: [
            AppBar(
              backgroundColor: appbarColor,
              centerTitle: true,
              title: const Text(
                "Two Step Verification",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(26.0),
                child: Column(
                  children: [
                    TwoStepVerificationTile(
                      title: "Google Authentication",
                      onTap: () {},
                    ),
                    const SizedBox(height: 20),
                    TwoStepVerificationTile(
                      title: "SMS Authentication",
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
