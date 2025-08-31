import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/explore/create_invoice/create_invoice_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/settings_page.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      assetName: "assets/images/bg.webp",
      appBar: customAppbar(
        title: "Explore",
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: GestureDetector(
              onTap: () {},
              child: getImage(name: "question_mark_tab", type: "2", scale: 2)),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: whiteColor,
              size: 28,
            ),
          ),
          1.w10,
          InkWell(
              onTap: () {
                pushRoute(context, SettingsPage.routeName);
              },
              child: getImage(name: "img_settings", type: "2", scale: 2)),
          0.5.w10,
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics()),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: wd * 0.5,
                    child: ListTile(
                      onTap: () {
                        pushRoute(context, "/payandreceive");
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      tileColor: tileColor,
                      leading: Text(
                        "Pay and Receive",
                        style: normalText.copyWith(
                            fontSize: 15, fontWeight: FontWeight.w300),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: wd * 0.4,
                    child: ListTile(
                      onTap: () {
                        pushRoute(context, CreateInvoicePage.routeName);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      tileColor: tileColor,
                      leading: Text(
                        "Create Invoice",
                        style: normalText.copyWith(
                            fontSize: 15, fontWeight: FontWeight.w300),
                      ),
                    ),
                  ),
                ],
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Deposit and Withdraw",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Shopping Mall and Marketplace",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Sell item/Create your store",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Trade Arena",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
                trailing: const Text("(Coming Soon)"),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Healthcare",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
                trailing: const Text("(Coming Soon)"),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Video",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Game: V Juris Forces",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
                trailing: const Text("(Coming Soon)"),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Gigs/Freelance",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
                trailing: const Text("(Coming Soon)"),
              ),
              1.h10,
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                tileColor: tileColor,
                leading: Text(
                  "Job Posting",
                  style: normalText.copyWith(
                      fontSize: 15, fontWeight: FontWeight.w300),
                ),
                trailing: const Text("(Coming Soon)"),
              ),
              1.h10,
            ],
          ),
        ),
      ),
    );
  }
}
