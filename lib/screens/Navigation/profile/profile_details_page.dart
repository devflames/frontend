import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_sliver_app_bar.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';

///
/// Created by Auro on 08/07/24
///

class ProfileDetailsPage extends StatelessWidget {
  static const routeName = "/profile-details";

  const ProfileDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userData = UserProvider.userModel.value.userInfo;

    final data = [
      {
        "key": 'Username',
        "value": "${userData!.firstName}",
      },
      {
        "key": 'Firstname',
        "value": "${userData.firstName}",
      },
      {
        "key": 'Lastname',
        "value": "${userData.lastName}",
      },
      {
        "key": 'Email',
        "value": "${userData.email}",
      },
      {
        "key": 'Password',
        "value": "******",
      },
      {
        "key": 'Country Code',
        "value": "${userData.countrycode}",
      },
      {
        "key": 'Phone no.',
        "value": "${userData.phone}",
      },
      {
        "key": 'Position',
        "value": "${userData.position}",
      },
      {
        "key": 'Industry',
        "value": "${userData.industry}",
      },
      {
        "key": 'Mood',
        "value": "${userData.mood}",
      },
    ];
    return Scaffold(
      body: BlurryScaffold(
        child: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              delegate: ProfileSliverAppBar(expandedHeight: 260),
              pinned: true,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TFTitle("${data[index]['key']}"),
                      DisabledField("${data[index]['value']}"),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                childCount: data.length,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DisabledField extends StatelessWidget {
  final String title;

  const DisabledField(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      decoration: BoxDecoration(
        color: cardBG,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(title),
    );
  }
}
