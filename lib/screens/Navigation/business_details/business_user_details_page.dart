import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinksurfing/screens/Navigation/account/business_card.dart';
import 'package:pinksurfing/screens/Navigation/business_details/business_card_page.dart';
import 'package:pinksurfing/screens/Navigation/business_details/widgets/business_connections.dart';
import 'package:pinksurfing/screens/Navigation/business_details/widgets/business_profile_user_card.dart';
import 'package:pinksurfing/screens/Navigation/business_details/widgets/business_tabs.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';

///
/// Created by Auro on 14/07/24
///

class BusinessUserDetailsPage extends StatefulWidget {
  static const routeName = "/business-chats";

  const BusinessUserDetailsPage({super.key});

  @override
  State<BusinessUserDetailsPage> createState() =>
      _BusinessUserDetailsPageState();
}

class _BusinessUserDetailsPageState extends State<BusinessUserDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarColor,
        titleSpacing: 0,
        title: const Text("Business Profile"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              AppAssets.call,
              height: 20,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.videocam,
              size: 26,
              color: primaryColor,
            ),
          ),
          PopupMenuButton<String>(
            child: const Icon(
              Icons.more_vert_outlined,
              size: 30,
              color: primaryColor,
            ),
            itemBuilder: (BuildContext context) {
              return <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'option1',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('View Profile'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'option2',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Media'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'option3',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Block'),
                  ),
                ),
              ];
            },
            onSelected: (String value) {
              // Handle the selected option
              switch (value) {
                case 'option1':
                  // Perform delete operation
                  break;
                case 'option2':
                  // Perform edit operation
                  break;
                case 'option3':
                  // Perform share operation
                  break;
              }
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: BlurryScaffold(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: cardBG,
          ),
          child: ListView(
            children: [
              const BusinessProfileUserCard(),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 10),
              const BusinessTabs(),
              const SizedBox(height: 10),
              const BusinessConnections(title: "1st Line"),
              const SizedBox(height: 20),
              const BusinessConnections(title: "2nd Line"),
              const SizedBox(height: 30),
              AppPrimaryButton(
                child: const Text("Business Card"),
                onPressed: () {
                  pushRoute(context, BusinessCardPage.routeName);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
