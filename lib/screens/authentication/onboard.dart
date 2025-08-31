import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/authentication/splash_screen.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

// OnBoarding content Model
class OnBoard {
  final String image, title, description, imgType;

  OnBoard({
    this.imgType = "1",
    required this.image,
    required this.title,
    required this.description,
  });
}

// OnBoarding content list
final List<OnBoard> onboardData = [
  OnBoard(
    image: "img_onboard1",
    title: "A web3 & AI integrated social marketplace\n\n\n",
    description: "Support almost any cards.",
  ),
  OnBoard(
    image: "img_onboard2",
    imgType: "2",
    title:
        "Create an enterprise grade shop with blockchain infrastructure in seconds made for new businesses and existing large businesses.",
    description: "Convert all your IDs as Digital one.",
  ),
  OnBoard(
    image: "img_intro_3",
    title: "Create your own marketplace, multiple chats and monetise multiple streams of income on one platform.",
    description: "Manage anything with crypto balancing.",
  ),
];

// OnBoardingScreen
class OnBoardingScreen extends StatefulWidget {
  static const routeName = "/onboard";
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  // Variables
  late PageController _pageController;
  int _pageIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Initialize page controller
    _pageController = PageController(initialPage: 0);
    // Automatic scroll behaviour
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_pageIndex < 2) {
        _pageIndex++;
      } else {
        _pageIndex = 0;
      }

      _pageController.animateToPage(
        _pageIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    // Dispose everything
    _pageController.dispose();
    _timer!.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        centerTitle: true,
        title: getImage(name: "img_logo", type: "2"),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            // Carousel area
            Expanded(
              child: PageView.builder(
                onPageChanged: (index) {
                  setState(() {
                    _pageIndex = index;
                  });
                },
                itemCount: onboardData.length,
                controller: _pageController,
                itemBuilder: (context, index) => OnBoardContent(
                  title: onboardData[index].title,
                  imgType: index == 2 ? "1" : "2",
                  description: onboardData[index].description,
                  image: onboardData[index].image,
                ),
              ),
            ),

            // Button area
            InkWell(
              borderRadius: BorderRadius.circular(40),
              onTap: () {
                pushReplacementRoute(context, SplashScreen.routeName);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                height: ht * 0.075,
                width: wd * 0.8,
                decoration: BoxDecoration(
                  color: const Color(0xFF010001),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Text(
                  "GET STARTED",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: defaultPadding * 3),

            // Indicator area
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ...List.generate(
                    onboardData.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(right: defaultPadding * 1.5),
                      child: DotIndicator(isActive: index == _pageIndex),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnBoardContent extends StatelessWidget {
  const OnBoardContent({
    super.key,
    required this.image,
    this.imgType = "2",
    required this.title,
    required this.description,
  });

  final String image;
  final String title;
  final String imgType;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(flex: 2),
        ClipRRect(borderRadius: BorderRadius.circular(10), child: getImage(name: image, type: imgType)),
        const Spacer(),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Text(
        //   description,
        //   textAlign: TextAlign.center,
        //   style: const TextStyle(
        //     color: Colors.white,
        //     fontSize: 16,
        //     fontWeight: FontWeight.w300,
        //   ),
        // ),
        const Spacer(flex: 2),
      ],
    );
  }
}

// Dot indicator widget
class DotIndicator extends StatelessWidget {
  const DotIndicator({
    this.isActive = false,
    super.key,
  });

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    var kPrimaryColor = const Color(0xFF2A2A2B);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 12,
      width: 12,
      decoration: BoxDecoration(
        color: isActive ? kPrimaryColor : const Color(0xFFC6C7C7),
        // border: isActive ? null : Border.all(color: kPrimaryColor),
        borderRadius: const BorderRadius.all(
          Radius.circular(12),
        ),
      ),
    );
  }
}
