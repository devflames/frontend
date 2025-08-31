import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/dashboard/widgets/bottom_nav_bar.dart';
import 'package:pinksurfing/screens/Navigation/explore/explore_fragment.dart';
import 'package:pinksurfing/screens/Navigation/home/home_page.dart';
import 'package:pinksurfing/screens/Navigation/notifications/notifications_page.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/pay_chat_fragment.dart';
import 'package:pinksurfing/screens/Navigation/profile/profile_fragment.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/settings_page.dart';
import 'package:pinksurfing/screens/Navigation/share/share_fragmet.dart';
import 'package:pinksurfing/screens/Navigation/shop_now/shop_now_fragment.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/app_divider.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

ValueNotifier<int> dashboardIndexNotifier = ValueNotifier(0);
const pages = [
  'PinkSurfing',
  'Pay-Chat',
  'Shop Now',
  'Share',
  'Explore',
  'Profile'
];

class DashboardPage extends StatefulWidget {
  static const routeName = "/dashboard";

  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int get currentIndex => dashboardIndexNotifier.value;
  String? _fcmToken;
  late PageController _pageController;

  Future<void> _setFCMToken() async {
    _fcmToken = await FirebaseMessaging.instance.getToken();
    print('FCM Token: $_fcmToken');
    final body = {"fcmToken": _fcmToken};
    await UserProvider.updateFCMToken(context: context, body: body);
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(); // Initialize PageController
    Future.delayed(Duration.zero, () async {
      _setFCMToken();
    });
  }

  @override
  void dispose() {
    _pageController.dispose(); // Dispose of the controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: BlurryScaffold(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: ValueListenableBuilder(
            valueListenable: dashboardIndexNotifier,
            builder: (c, value, _) => Column(
              children: [
                AppBar(
                  toolbarHeight: 65,
                  leadingWidth: 80,
                  leading: IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset(
                      AppAssets.question,
                      height: 30,
                    ),
                  ),
                  backgroundColor: appbarColor,
                  centerTitle: true,
                  title: Text(
                    pages[dashboardIndexNotifier.value],
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  actions: [
                    IconButton(
                      onPressed: () {
                        pushRoute(context, SettingsPage.routeName);
                      },
                      icon: SvgPicture.asset(
                        AppAssets.settings,
                        height: 30,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        pushRoute(context, NotificationsPage.routeName);
                      },
                      icon: SvgPicture.asset(
                        AppAssets.notification,
                        height: 24,
                      ),
                    ),
                    const SizedBox(width: 12)
                  ],
                ),
                AppDivider(),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      dashboardIndexNotifier.value =
                          index; // Update notifier on page change
                    },
                    physics: dashboardIndexNotifier.value == 2
                        ? const NeverScrollableScrollPhysics() // Disable scrolling for Shop Now
                        : const AlwaysScrollableScrollPhysics(), // Enable scrolling for other pages
                    children: const [
                      HomePage(),
                      PayChatFragment(),
                      ShopNowFragment(),
                      ShareFragment(),
                      ExploreFragment(),
                      ProfileFragment(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        onPageChange: (index) {
          _pageController.jumpToPage(index); // Jump to the selected page
        },
      ),
    );
  }
}
