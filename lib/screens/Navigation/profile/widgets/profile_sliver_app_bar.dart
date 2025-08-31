import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/edit_profile_page.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';

///
/// Created by Auro on 08/07/24
///

class ProfileSliverAppBar extends SliverPersistentHeaderDelegate {
  final double? expandedHeight;

  ProfileSliverAppBar({this.expandedHeight = 200});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    double width = MediaQuery.sizeOf(context).width;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          left: 0,
          top: 0 - shrinkOffset,
          right: 0,
          bottom: 60,
          child: Opacity(
            opacity: (1 - shrinkOffset / expandedHeight!),
            child: SvgPicture.asset(
              AppAssets.profileGradient,
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
        Positioned(
          // height: 53,
          left: 0,
          right: 0,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 100),
            opacity: shrinkOffset / expandedHeight!,
            child: AppBar(
              backgroundColor: primaryColor,
              centerTitle: true,
              title: const Text(
                "Profile",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    pushRoute(context, EditProfilePage.routeName);
                  },
                  icon: SvgPicture.asset(
                    AppAssets.edit,
                    height: 26,
                  ),
                ),
                const SizedBox(width: 12),
              ],
            ),
          ),
        ),
        Positioned(
          // height: 53,
          left: 0,
          right: 0,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 100),
            opacity: 1 - (shrinkOffset / expandedHeight!),
            child: AppBar(
              backgroundColor: Colors.transparent,
              centerTitle: true,
              title: const Text(
                "Profile",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    pushRoute(context, EditProfilePage.routeName);
                  },
                  icon: SvgPicture.asset(
                    AppAssets.edit,
                    height: 26,
                  ),
                ),
                const SizedBox(width: 12),
              ],
            ),
          ),
        ),
        Positioned(
          top: expandedHeight! / 2 - shrinkOffset - 4,
          left: 0,
          right: 0,
          child: Opacity(
            opacity: (1 - shrinkOffset / expandedHeight!),
            child: Transform.translate(
              offset: const Offset(0, 0),
              child: Container(
                padding: const EdgeInsets.all(40),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  AppAssets.profile,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  double get maxExtent => expandedHeight ?? 200;

  @override
  double get minExtent => 100;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}
