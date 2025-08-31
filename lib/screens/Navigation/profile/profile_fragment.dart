import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/business_details/business_card_page.dart';
import 'package:pinksurfing/screens/Navigation/explore/pay_and_recieve/pay_and_receive_page.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/ps_pay_chat_card_screen.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_assets.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_swap_widget.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_tile.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_ourtlined_button.dart';
import 'package:url_launcher/url_launcher.dart';

///
/// Created by Auro on 07/07/24
///

class ProfileFragment extends StatefulWidget {
  const ProfileFragment({super.key});

  @override
  State<ProfileFragment> createState() => _ProfileFragmentState();
}

class _ProfileFragmentState extends State<ProfileFragment> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      children: [
        const SizedBox(height: 12),
        const ProfileSwapWidget(),
        const SizedBox(height: 20),
        ProfileAssets(),
        const SizedBox(height: 16),
        ProfileExpandableTile(
          headingWidget: const Padding(
            padding: EdgeInsets.fromLTRB(20, 14, 10, 14),
            child: Text(
              "My Cards & IDs",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          expandedWidget: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "Business Card",
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => BusinessCardPage()));
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "My PayChat Card",
                        onTap: () {
                          pushRoute(
                            context,
                            PsPayChatCardScreen.routeName,
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "Insurance Cards",
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "Driver Licence",
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "Credit Cards",
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "MISC Licence",
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "National Id Card",
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppOutlinedButton(
                        fontSize: 13,
                        title: "Passport",
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Center(
                  child: AppOutlinedButton(
                    fontSize: 13,
                    title: "Health Passport",
                    onTap: () {},
                  ),
                )
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // const SizedBox(height: 12),
        ProfileExpandableTile(
          headingWidget: const Padding(
            padding: EdgeInsets.fromLTRB(20, 14, 10, 14),
            child: Text(
              "Current Transactions",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          expandedWidget: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Center(
                  child: AppOutlinedButton(
                    fontSize: 14,
                    title: "Top Up/Withdrawl",
                    onTap: () {},
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: AppOutlinedButton(
                    fontSize: 14,
                    title: "Buy/Sell",
                    onTap: () {
                      pushRoute(context, PayAndReceivePage.routeName);
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: AppOutlinedButton(
                    fontSize: 14,
                    title: "Send/Receive",
                    onTap: () {
                      pushRoute(context, PayAndReceivePage.routeName);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ProfileTile(
          title: "Active Finance",
          onTap: () {},
        ),
        const SizedBox(height: 16),
        ProfileTile(
          title: "My Gallery",
          onTap: () {},
        ),
        const SizedBox(height: 16),
        ProfileTile(
          title: "My document",
          onTap: () {},
        ),
        const SizedBox(height: 16),
        ProfileTile(
          title: "Create My Store",
          onTap: () async {
            if (await canLaunchUrl(
                Uri.parse("https://vendors.pinksurfing.com/"))) {
              launchUrl(Uri.parse("https://vendors.pinksurfing.com/"));
            } else {
              snakBar('Could not redirect!', context);
            }
          },
          asset: AppAssets.circleAdd,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
