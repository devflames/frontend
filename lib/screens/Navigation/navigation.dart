import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/paychat.dart';
import 'package:pinksurfing/screens/Navigation/explore/explore.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat.dart';
import 'package:pinksurfing/screens/Navigation/account/profile.dart';
import 'package:pinksurfing/screens/Navigation/share.dart';
import 'package:pinksurfing/screens/Navigation/shop.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';

// class Navigation extends StatefulWidget {
//   const Navigation({super.key});

//   @override
//   State<Navigation> createState() => _NavigationState();
// }

// class _NavigationState extends State<Navigation> {
//   final PersistentTabController _controller = PersistentTabController(initialIndex: 0);

//   List<Widget> _buildScreens() {
//     return [
//       const Chat(),
//       const Paychat(),
//       const Shop(),
//       const SharePage(),
//       const Explore(),
//       const Profile(),
//     ];
//   }

//   List<PersistentBottomNavBarItem> _navBarsItems() {
//     return [
//       PersistentBottomNavBarItem(
//         icon: naviagtionbaritem("name", "type"),
//         title: _controller.index == 0 ? " " : "Chat",
//         activeColorPrimary: indicatorColor,
//         inactiveColorPrimary: whiteColor,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.home),
//         title: _controller.index == 1 ? " " : ("Pay-Chat"),
//         activeColorPrimary: indicatorColor,
//         inactiveColorPrimary: whiteColor,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.home),
//         title: _controller.index == 2 ? " " : "Shop Now",
//         activeColorPrimary: indicatorColor,
//         inactiveColorPrimary: whiteColor,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.home),
//         title: _controller.index == 3 ? " " : ("Share"),
//         activeColorPrimary: indicatorColor,
//         inactiveColorPrimary: whiteColor,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.home),
//         title: _controller.index == 4 ? " " : "Explore",
//         activeColorPrimary: indicatorColor,
//         inactiveColorPrimary: whiteColor,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(CupertinoIcons.settings),
//         title: _controller.index == 5 ? " " : ("Profile"),
//         activeColorPrimary: indicatorColor,
//         inactiveColorPrimary: whiteColor,
//       ),
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 2),
//       child: PersistentTabView(
//         context,
//         onItemSelected: (value) {
//           setState(() {
//             _controller.index = value;
//           });
//         },
//         controller: _controller,
//         screens: _buildScreens(),
//         items: _navBarsItems(),
//         confineInSafeArea: true,
//         backgroundColor: navigationBarColor,
//         handleAndroidBackButtonPress: true,
//         resizeToAvoidBottomInset: true,
//         stateManagement: true,
//         hideNavigationBarWhenKeyboardShows: true,
//         decoration: NavBarDecoration(
//           boxShadow: [
//             BoxShadow(
//               color: Colors.white.withOpacity(0.6),
//               offset: const Offset(
//                 -2,
//                 -2,
//               ),
//               blurRadius: 5.0,
//               spreadRadius: 1.0,
//             ),
//           ],
//           border: Border.all(color: borderColor),
//           borderRadius: BorderRadius.circular(10.0),
//           colorBehindNavBar: navigationBarColor,
//         ),
//         popAllScreensOnTapOfSelectedTab: true,
//         popActionScreens: PopActionScreensType.all,
//         itemAnimationProperties: const ItemAnimationProperties(
//           // Navigation Bar's items animation properties.
//           duration: Duration(milliseconds: 200),
//           curve: Curves.ease,
//         ),
//         screenTransitionAnimation: const ScreenTransitionAnimation(
//           // Screen transition animation on change of selected tab.
//           animateTabTransition: true,
//           curve: Curves.ease,
//           duration: Duration(milliseconds: 200),
//         ),
//         navBarStyle: NavBarStyle.style14,
//       ),
//     );
//   }

//   Widget naviagtionbaritem(String name, String type) {
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         getImage(
//           name: "img_menu_shop_now",
//           type: "2",
//         ),
//         // getImage(name: name, type: type),
//       ],
//     );
//   }
// }

// class MyApp extends StatelessWidget {
//   const MyApp({Key key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return
//   }
// }

class Navigation extends StatefulWidget {
  static const routeName = "/navigation";
  const Navigation({super.key});

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  String? _fcmToken;

  Future<void> _setFCMToken() async {
    _fcmToken = await FirebaseMessaging.instance.getToken();
    print('FCM Token: $_fcmToken');
    final body = {"fcmToken": _fcmToken};
    await UserProvider.updateFCMToken(context: context, body: body);
  }

  final List<Widget> _widgetOptions = <Widget>[
    const Chat(),
    const PayChat(),
    const Shop(),
    const SharePage(),
    const Explore(),
    const Profile(),
  ];

  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // @override
  // void initState() {
  //   Future.delayed(Duration.zero, () async {
  //     // loading(true);
  //     // await ContactsProvider.getContactList(context).then((value) {
  //     //    loading(false);
  //     // });
  //     final body = {"fcmToken": fcmToken};
  //     await UserProvider.updateFCMToken(context: context, body: body);
  //   });
  //   super.initState();
  // }
  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      // loading(true);
      // await ContactsProvider.getContactList(context).then((value) {
      //    loading(false);
      // });
      _setFCMToken();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        height: ht * 0.09,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.6),
              offset: const Offset(
                -1,
                -1,
              ),
              blurRadius: 3,
              spreadRadius: 1.0,
            ),
          ],
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: BottomNavigationBar(
          backgroundColor: navigationBarColor,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: naviagtionbaritem("img_bmenu_chat_live", "2", 4, 0),
              label: _selectedIndex == 0 ? ' ' : "Chat",
            ),
            BottomNavigationBarItem(
              icon: naviagtionbaritem("img_bmenu_chat_live_old", "2", 3.6, 1),
              label: _selectedIndex == 1 ? ' ' : "Pay-Chat",
            ),
            BottomNavigationBarItem(
              icon: naviagtionbaritem("img_bmenu_shop_now", "2", 2.5, 2),
              label: _selectedIndex == 2 ? ' ' : "Shop",
            ),
            BottomNavigationBarItem(
              icon: naviagtionbaritem("img_bmenu_share", "2", 4.6, 3),
              label: _selectedIndex == 3 ? ' ' : "Share",
            ),
            BottomNavigationBarItem(
              icon: naviagtionbaritem("img_bmenu_explore", "2", 4.2, 4),
              label: _selectedIndex == 4 ? " " : "Explore",
            ),
            BottomNavigationBarItem(
              icon: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      getImage(
                          name: "img_message_send_back", type: "2", scale: 5),
                      ClipOval(
                        child: UserProvider
                                    .userModel.value.userInfo!.profileImage ==
                                ""
                            ? getImage(
                                name: "ic_dummy_user",
                                type: "2",
                                height: 25,
                                width: 25,
                              )
                            : Image.network(
                                UserProvider
                                    .userModel.value.userInfo!.profileImage!,
                                height: 25,
                                width: 25,
                              ),
                      )
                    ],
                  ),
                  if (_selectedIndex == 5)
                    Container(
                      height: 3,
                      width: 40,
                      decoration: const BoxDecoration(
                        color: indicatorColor,
                      ),
                    )
                ],
              ),
              // label: _selectedIndex == 5
              //     ? " "
              //     : UserProvider.userModel.value.userInfo!.firstName.toString(),
              label: _selectedIndex == 5
                  ? " "
                  : (UserProvider.userModel.value.userInfo!.firstName
                              .toString()
                              .length >
                          7
                      ? UserProvider.userModel.value.userInfo!.firstName
                          .toString()
                          .substring(0, 7)
                      : UserProvider.userModel.value.userInfo!.firstName
                          .toString()),
            ),
          ],
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          elevation: 1,
          unselectedItemColor: whiteColor,
          selectedFontSize: 8,
          // unselectedFontSize: 8,
          showSelectedLabels: false,
          showUnselectedLabels: true,
        ),
      ),
    );
  }

  Widget naviagtionbaritem(String name, String type, double scale, int index) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            getImage(name: "img_message_send_back", type: "2", scale: 5),
            getImage(name: name, type: type, scale: scale),
          ],
        ),
        if (_selectedIndex == index)
          Container(
            height: 3,
            width: 40,
            decoration: const BoxDecoration(
              color: indicatorColor,
            ),
          )
      ],
    );
  }
}
