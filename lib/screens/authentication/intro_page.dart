import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/screens/authentication/login.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

///
/// Created by Auro on 04/07/24
///

import 'dart:async' show Future;
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';

Future<void> preloadSvg(String svgAsset) async {
  final svgString = await rootBundle.loadString(svgAsset);
  // You can store the svgString in a cache or use it immediately
}

class IntroPage extends StatefulWidget {
  static const routeName = "/intro";

  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  int selectedIndex = 0;
  PageController controller = PageController();
  List<Map<String, dynamic>> data = [
    {
      "title": "Thousands of doctors & experts to help your health!",
      "description": "\n\n\nA web3 & AI integrated social marketplace",
      "asset": "assets/images_2/intro_1.svg",
    },
    {
      "title": "Health checks & consultations easily anywhere anytime",
      "description":
          "Create an enterprise grade shop with blockchain infrastructure in seconds made for new businesses and existing large businesses.",
      "asset": "assets/images_2/intro_2.svg",
    },
    {
      "title": "Let's start living healthy and well with us right now!",
      "description":
          "Create your own marketplace, multiple chats and monetise multiple streams of income on one platform.",
      "asset": "assets/images_2/intro_3.png",
    },
  ];

  handleGoToLogin() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    authProvider.setFirstTimeVisit();
    pushReplacementRoute(context, Login.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: BlurryScaffold(
        child: Column(
          children: [
            const SizedBox(height: 50),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextButton(
                  onPressed: handleGoToLogin,
                  child: const Text(
                    "Skip",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: SizedBox(
                  height: size.height * 0.4,
                  child: PageView.builder(
                    itemCount: data.length,
                    controller: controller,
                    onPageChanged: (c) {
                      setState(() {
                        selectedIndex = c;
                      });
                    },
                    itemBuilder: (c, i) => Padding(
                      padding: const EdgeInsets.fromLTRB(50, 56, 50, 0),
                      child: i == 2
                          ? Image.asset(
                              data[i]['asset'],
                            )
                          : SvgPicture.asset(
                              data[i]['asset'],
                            ),
                    ),
                  ),
                ),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "${data[selectedIndex]["description"]}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: data.map(
                    (e) {
                      int index = data.indexOf(e);
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 13,
                        width: index == selectedIndex ? 45 : 13,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              index == selectedIndex ? 10 : 100),

                          // shape: index == selectedIndex
                          //     ? BoxShape.rectangle
                          //     : BoxShape.circle,
                          color: index == selectedIndex
                              ? primaryColor
                              : Colors.white,
                        ),
                      );
                    },
                  ).toList(),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: Ink(
                    color: Colors.white,
                    child: InkWell(
                      onTap: () {
                        if (selectedIndex != 2) {
                          controller.animateToPage(selectedIndex + 1,
                              duration: const Duration(milliseconds: 100),
                              curve: Curves.linear);
                        } else {
                          handleGoToLogin();
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.all(14.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: primaryColor),
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(20.0),
                          margin: const EdgeInsets.all(14.0),
                          decoration: const BoxDecoration(
                            color: primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_right_alt_outlined),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
