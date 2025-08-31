import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

import '../../../utils/constants/color_const.dart';
import '../../../utils/widgets/buttons/app_primary_button.dart';
import '../../../utils/widgets/tf_title.dart';

///
/// Created by Auro on 10/07/24
///

class SettingsPreferencesPage extends StatefulWidget {
  static const routeName = "/settings-preferences";

  const SettingsPreferencesPage({super.key});

  @override
  State<SettingsPreferencesPage> createState() =>
      _SettingsPreferencesPageState();
}

class _SettingsPreferencesPageState extends State<SettingsPreferencesPage> {
  final TextEditingController currencyController = TextEditingController();
  final TextEditingController timeZoneController = TextEditingController();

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
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const TFTitle("Local Currency"),
                  TextFormField(
                    controller: currencyController,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    decoration: textFieldDecoration(context)
                        .copyWith(hintText: "Enter your Local Currency"),
                  ),
                  const SizedBox(height: 20),
                  const TFTitle("Time Zone"),
                  TextFormField(
                    controller: timeZoneController,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.done,
                    decoration: textFieldDecoration(context)
                        .copyWith(hintText: "Enter your Time zone"),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: AppPrimaryButton(
                child: const Text("Save"),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
