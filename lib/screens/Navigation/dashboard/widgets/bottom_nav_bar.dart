import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/screens/Navigation/dashboard/dashboard_page.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';

import '../../../../utils/constants/color_const.dart';

///
/// Created by Auro on 05/07/24
///

class BottomNavBar extends StatelessWidget {
  final Function(int)? onPageChange;

  const BottomNavBar({super.key, this.onPageChange});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: dashboardIndexNotifier,
      builder: (ctx, value, _) => Container(
        clipBehavior: Clip.antiAlias,
        padding: const EdgeInsets.fromLTRB(6, 0, 6, 0),
        decoration: BoxDecoration(
          color: appbarColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff4F4F4F).withOpacity(0.05),
              offset: const Offset(0, -4),
              blurRadius: 20,
              spreadRadius: 0,
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: dashboardIndexNotifier.value,
          selectedItemColor: const Color(0xff333333),
          onTap: onPageChange,
          backgroundColor: appbarColor,
          elevation: 0,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
          selectedFontSize: 12,
          unselectedFontSize: 12,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: [
            BottomNavigationBarItem(
              icon: NavItem(
                asset: AppAssets.home,
                selected: dashboardIndexNotifier.value == 0,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: NavItem(
                asset: AppAssets.chat,
                selected: dashboardIndexNotifier.value == 1,
              ),
              label: 'Pay Chat',
            ),
            BottomNavigationBarItem(
              icon: NavItem(
                asset: AppAssets.shop,
                selected: dashboardIndexNotifier.value == 2,
              ),
              label: 'Shop Now',
            ),
            BottomNavigationBarItem(
              icon: NavItem(
                asset: AppAssets.share,
                selected: dashboardIndexNotifier.value == 3,
              ),
              label: 'Share',
            ),
            BottomNavigationBarItem(
              icon: NavItem(
                asset: AppAssets.explore,
                selected: dashboardIndexNotifier.value == 4,
              ),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: NavItem(
                asset: AppAssets.profile,
                selected: dashboardIndexNotifier.value == 5,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final String? asset;
  final bool selected;

  const NavItem({super.key, this.asset, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: selected ? 60 : 45,
      width: selected ? 60 : 45,
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        boxShadow: selected
            ? [
                const BoxShadow(
                  color: Color(0x409747FF),
                  offset: Offset(10, 10),
                  blurRadius: 64.5,
                )
              ]
            : null,
        color: appbarColor,
        shape: BoxShape.circle,
        border: selected
            ? const GradientBoxBorder(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF933FFF),
                    Color(0xFFB882FF),
                  ],
                  stops: [0.555, 1.0],
                ),
                width: 3,
              )
            : Border.all(color: Colors.grey, width: 0.2),
      ),
      child: SvgPicture.asset(
        "$asset",
        color: selected ? primaryColor : Colors.white,
      ),
    );
  }
}
