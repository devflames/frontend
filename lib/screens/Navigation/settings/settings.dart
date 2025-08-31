import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pinksurfing/provider/helper_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/settings/bank_account.dart';
import 'package:pinksurfing/screens/Navigation/settings/business_details.dart';
import 'package:pinksurfing/screens/Navigation/settings/change_language.dart';
import 'package:pinksurfing/screens/Navigation/settings/change_password.dart';
import 'package:pinksurfing/screens/Navigation/settings/edit_profile_page.dart';
import 'package:pinksurfing/screens/Navigation/settings/idVerification/identity_verification.dart';
import 'package:pinksurfing/screens/Navigation/settings/logout.dart';
import 'package:pinksurfing/screens/Navigation/settings/notification_prefs.dart';
import 'package:pinksurfing/screens/Navigation/settings/personal_details.dart';
import 'package:pinksurfing/screens/Navigation/settings/preferences.dart';
import 'package:pinksurfing/screens/Navigation/settings/refferal.dart';
import 'package:pinksurfing/screens/Navigation/settings/tile_settings.dart';
import 'package:pinksurfing/screens/Navigation/settings/twoStepVerification/two_step_verification.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  File? profilePic;

  List<String> tileList = [
    "My Profile",
    "Personal Details",
    "Business Details",
    "Change Details",
    "Preferences",
    "Notification Preferences",
    "Refferal",
    "Change Language",
    "Identity Verification",
    "2 Step Verification",
    "Bank Account",
    "Support",
    "Log Out"
  ];

  List<String> tileIconList = [
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
    "ic_menu_account",
  ];

  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      await HelperProvider.getCountryList(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Function()?> onTapList = [
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EditProfile()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PersonalDetails()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BusinessDetails()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChangePassword()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const Preferences()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NotificationPreferences()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const Refferal()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChangeLanguage()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const IdentityVerification()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TwoStepVerification()),
        );
      },
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BankAccount()),
        );
      },
      () {},
      () {
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) {
              return const Logout();
            });
      },
    ];

    return BgScaffold(
      appBar: customAppbar(
        autoImplyLeading: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              2.h10,
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 60,
                        child: profilePic != null
                            ? ClipOval(
                                child: Image.file(
                                  profilePic!,
                                  fit: BoxFit.cover,
                                  height: 120,
                                  width: 120,
                                ),
                              )
                            : ClipOval(
                                child: UserProvider.userModel.value.userInfo!.profileImage == ""
                                    ? getImage(
                                        name: "ic_dummy_user",
                                        type: "2",
                                        height: 120,
                                        width: 120,
                                      )
                                    : Image.network(
                                        UserProvider.userModel.value.userInfo!.profileImage!,
                                        height: 120,
                                        width: 120,
                                      ),
                              ),
                      ),
                      InkWell(
                          onTap: () async {
                            final pickedfile = await ImagePicker().pickImage(
                              source: ImageSource.gallery,
                              imageQuality: 20,
                            );
                            if (pickedfile != null) {
                              profilePic = await imageCropper(pickedfile);
                            }
                            setState(() {});
                          },
                          child: getImage(name: "img_edit_profile", type: "2", scale: 4))
                    ],
                  ),
                  1.h10,
                  Text(
                    UserProvider.userModel.value.userInfo!.firstName!,
                    style: normalText.copyWith(fontSize: 20),
                  ),
                ],
              ),
              3.h10,
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return 1.h10;
                  },
                  itemCount: tileList.length,
                  itemBuilder: (_, index) {
                    return SettingsTile(
                      ontap: onTapList[index],
                      icon: tileIconList[index],
                      name: tileList[index],
                      action: index == 8
                          ? Text(
                              "Not Verified",
                              style: normalText.copyWith(fontSize: 10, color: Colors.grey),
                            )
                          : const SizedBox(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
