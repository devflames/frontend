import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class NotificationPreferences extends StatefulWidget {
  const NotificationPreferences({super.key});

  @override
  State<NotificationPreferences> createState() => _NotificationPreferencesState();
}

class _NotificationPreferencesState extends State<NotificationPreferences> {
  bool isReceive = false;
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              "Notification Preference",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          3.h10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text(
                "Notify when amount received",
                style: normalText,
              ),
              Transform.scale(
                scale: 0.8,
                child: Switch(
                  value: isReceive,
                  onChanged: (v) {
                    setState(() {
                      isReceive = v;
                    });
                  },
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
