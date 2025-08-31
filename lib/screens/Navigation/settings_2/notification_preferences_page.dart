import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/custom_switch.dart';

import '../../../utils/constants/color_const.dart';

///
/// Created by Auro on 10/07/24
///

class NotificationPreferencesPage extends StatefulWidget {
  static const routeName = "/notification-preferences";

  const NotificationPreferencesPage({super.key});

  @override
  State<NotificationPreferencesPage> createState() =>
      _NotificationPreferencesPageState();
}

class _NotificationPreferencesPageState
    extends State<NotificationPreferencesPage> {
  bool notify = false;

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
                "Preferences",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            "Notify when amount received",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        CustomSwitch(
                          value: notify,
                          onChanged: () {
                            setState(
                              () {
                                notify = !notify;
                              },
                            );
                          },
                        ),
                      ],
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
