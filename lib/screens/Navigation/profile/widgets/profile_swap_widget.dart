import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';

import '../../../../utils/constants/color_const.dart';

///
/// Created by Auro on 07/07/24
///

class ProfileSwapWidget extends StatefulWidget {
  const ProfileSwapWidget({super.key});

  @override
  _ProfileSwapWidgetState createState() => _ProfileSwapWidgetState();
}

class _ProfileSwapWidgetState extends State<ProfileSwapWidget> {
  bool isPersonalProfile = true;

  // Toggle the profile state
  void _swapProfiles() {
    setState(() {
      isPersonalProfile = !isPersonalProfile;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SizedBox(width: 80),
        Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              child: Transform.translate(
                offset: isPersonalProfile
                    ? const Offset(20, 0)
                    : const Offset(-20, 0),
                child: ProfileAvatar(isPersonalProfile
                    ? '${UserProvider.userModel.value.userInfo?.firstName ?? 'Test'} ${UserProvider.userModel.value.userInfo?.lastName ?? 'User'}'
                    : ""),
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              child: Transform.translate(
                offset: isPersonalProfile
                    ? const Offset(-20, 0)
                    : const Offset(20, 0),
                child: ProfileAvatar(
                  !isPersonalProfile
                      ? UserProvider.userModel.value.userInfo?.businessProfile!
                              .businessName ??
                          'Business Name'
                      : "",
                ),
              ),
            ),
          ],
        ),
        SwapButton(onTap: _swapProfiles),
      ],
    );
  }
}

class SwapButton extends StatelessWidget {
  final VoidCallback? onTap;

  const SwapButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: lightBorder)),
        child: SvgPicture.asset(
          AppAssets.transfer,
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  final String title;

  const ProfileAvatar(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(40),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: buttonBG,
            border: GradientBoxBorder(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF933FFF),
                  Color(0xFFB882FF),
                ],
                stops: [0.555, 1.0],
              ),
              width: 1,
            ),
          ),
          child: UserProvider.userModel.value.userInfo?.profileImage == null ||
                  UserProvider.userModel.value.userInfo!.profileImage!.isEmpty
              ? SvgPicture.asset(
                  AppAssets.profile,
                )
              : Image.network(UserProvider
                  .userModel.value.userInfo!.profileImage
                  .toString()),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}
