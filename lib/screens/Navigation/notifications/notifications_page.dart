import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/notifications/widgets/notification_tile.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

import '../../../utils/constants/color_const.dart';
import '../../../utils/widgets/buttons/app_primary_button.dart';

///
/// Created by Auro on 10/07/24
///

class NotificationsPage extends StatefulWidget {
  static const routeName = "/notifications";

  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurryScaffold(
        child: Column(
          children: [
            AppBar(
              backgroundColor: appbarColor,
              centerTitle: true,
              title: const Text(
                "Notifications",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: cardBG,
                ),
                child: ListView(
                  padding: const EdgeInsets.all(10),
                  children: [
                    ListView.separated(
                      padding: const EdgeInsets.all(0),
                      separatorBuilder: (c, i) => const SizedBox(height: 20),
                      itemBuilder: (c, i) => const NotificationTile(),
                      itemCount: 10,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: AppPrimaryButton(
                        child: const Text("Clear All"),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
