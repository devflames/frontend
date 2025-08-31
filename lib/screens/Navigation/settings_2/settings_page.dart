import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/screens/Navigation/profile/profile_details_page.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_tile.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/bank_details_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/document_verification_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/edit_business_profile_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/notification_preferences_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/preferences_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/two_step_verification_page.dart';
import 'package:pinksurfing/screens/authentication/login.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/helpers/dialog_helper.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/color_const.dart';

///
/// Created by Auro on 08/07/24
///

class SettingsPage extends StatefulWidget {
  static const routeName = "/settings";

  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  List<Map<String, dynamic>> data = [];

  @override
  Widget build(BuildContext context) {
    data = [
      {
        "title": "Profile Details",
        "onTap": () {
          pushRoute(context, ProfileDetailsPage.routeName);
        },
      },
      {
        "title": "Business Profile Details",
        "onTap": () {
          pushRoute(context, EditBusinessProfilePage.routeName);
        },
      },
      {
        "title": "Preferences",
        "onTap": () {
          pushRoute(context, SettingsPreferencesPage.routeName);
        },
      },
      {
        "title": "Notification Preferences",
        "onTap": () {
          pushRoute(context, NotificationPreferencesPage.routeName);
        },
      },
      {
        "title": "Referral",
        "onTap": () {},
      },
      {
        "title": "Change Language",
        "onTap": () {},
      },
      {
        "title": "Identity Verification",
        "errorMsg": "Not verified",
        "onTap": () {
          pushRoute(context, DocumentVerificationPage.routeName);
        },
      },
      {
        "title": "2 step verification",
        "onTap": () {
          pushRoute(context, TwoStepVerificationPage.routeName);
        },
      },
      {
        "title": "Bank Account",
        "onTap": () {
          pushRoute(context, BankDetailsPage.routeName);
        },
      },
      {
        "title": "Contact Us",
        "onTap": () {},
      },
      {
        "title": "Support",
        "onTap": () {},
      },
      {
        "title": "FAQs",
        "onTap": () {},
      },
      {
        "title": "Log Out",
        "onTap": () {
          showAppDialog(
            title: "Are you sure you want to Log Out?",
            buttonColor: const Color(0xffFF0000),
            positiveCallback: () async {
              final authProvider =
                  Provider.of<AuthProvider>(context, listen: false);
              String? _fcmToken = await FirebaseMessaging.instance.getToken();
              await authProvider.logoutUser(_fcmToken!, context);
              await authProvider.setSignOf();
              await authProvider.removeTokenLocal();
              pushReplacementRoute(context, Login.routeName);
            },
          );
        },
      },
    ];
    return Scaffold(
      body: BlurryScaffold(
        child: Column(
          children: [
            AppBar(
              backgroundColor: appbarColor,
              centerTitle: true,
              title: const Text(
                "Settings",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                itemBuilder: (c, i) => ProfileTile(
                  title: data[i]['title'],
                  errorMessage: data[i]['errorMsg'],
                  onTap: data[i]['onTap'],
                ),
                separatorBuilder: (c, i) => const SizedBox(
                  height: 16,
                ),
                itemCount: data.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
