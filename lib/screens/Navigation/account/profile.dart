import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/account/buy_crypto.dart';
import 'package:pinksurfing/screens/Navigation/account/credit_card.dart';
import 'package:pinksurfing/screens/Navigation/account/driver_licence.dart';
import 'package:pinksurfing/screens/Navigation/account/health_passport.dart';
import 'package:pinksurfing/screens/Navigation/account/insurance_card.dart';
import 'package:pinksurfing/screens/Navigation/account/misc_doc.dart';
import 'package:pinksurfing/screens/Navigation/account/national_id.dart';
import 'package:pinksurfing/screens/Navigation/account/passport.dart';
import 'package:pinksurfing/screens/Navigation/settings/tile_settings.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/settings_page.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/expandable_custom.dart';

class Profile extends StatefulWidget {
  static const routeName = "/profile";
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final double availWidth = wd - 70;
  final List<String> coinList = ["BTC", "ETH", "USDT", "MYBIZ"];
  bool isBusinesslogo = false;

  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: customAppbar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: getImage(name: "question_mark_tab", type: "2", scale: 5),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: whiteColor,
              size: 20,
            ),
          ),
          1.w10,
          InkWell(
            onTap: () {
              pushRoute(context, SettingsPage.routeName);
            },
            child: getImage(name: "img_settings", type: "2", scale: 2.5),
          ),
          1.w10,
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        child: Column(
          children: [
            2.h10,
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      1.w10,
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          border: Border.all(color: borderColor, width: 2),
                          borderRadius: isBusinesslogo
                              ? const BorderRadius.horizontal(left: Radius.circular(60))
                              : const BorderRadius.horizontal(right: Radius.circular(60)),
                        ),
                        child: Stack(
                          children: [
                            if (!isBusinesslogo)
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  6.w10,
                                  CircleAvatar(
                                    radius: 60,
                                    child: ClipOval(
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
                                ],
                              ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isBusinesslogo) 6.w10,
                                Image.network(
                                  "https://cdn.pixabay.com/photo/2015/04/23/22/00/tree-736885_1280.jpg",
                                  height: 120,
                                  width: 120,
                                  fit: BoxFit.cover,
                                ),
                                if (!isBusinesslogo) 6.w10,
                              ],
                            ),
                            if (isBusinesslogo)
                              CircleAvatar(
                                radius: 60,
                                child: ClipOval(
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
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            isBusinesslogo = !isBusinesslogo;
                          });
                        },
                        child: getImage(name: "img_exchage_arrow", type: "2", scale: 1.7),
                      ),
                    ],
                  ),
                ),
                1.5.h10,
                Text(
                  "${UserProvider.userModel.value.userInfo!.firstName!} ${UserProvider.userModel.value.userInfo!.lastName!}",
                  style: appbarHeading.copyWith(fontSize: 18),
                ),
              ],
            ),
            assetWidget(),
            myCardsIds(),
            currentTransactions(),
            activeFinances(),
            myGallery(),
            myDocument(),
            createMyStore()
          ],
        ),
      ),
    );
  }

  Widget assetWidget() {
    final filled = availWidth * 0.7;
    return CustomExpandable(
      tapBodyToExpand: true,
      collapedWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        getImage(name: "coin", type: "1", scale: 13),
                        1.w10,
                        Text(
                          "PS Assets",
                          style: normalText.copyWith(fontSize: 18),
                        ),
                      ],
                    ),
                    1.h10,
                    getImage(name: "img_exchage_arrow", type: "2", scale: 1.7)
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    getImage(name: "img_bmenu_home", type: "2", scale: 2),
                    2.h10,
                    Text(
                      "Your Income",
                      style: normalText.copyWith(color: Colors.grey),
                    ),
                    Text(
                      "0.0000000 USD",
                      style: appbarHeading.copyWith(fontSize: 18),
                    ),
                  ],
                ),
              ],
            ),
            2.h10,
            Row(
              children: [
                Container(
                  width: filled,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: Color(0xFFC4E6FB),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),
                ),
                Container(
                  width: availWidth - filled,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: Color(0xFF6184B9),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
            1.h10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Growth Accounts", style: normalText.copyWith(fontSize: 12)),
                    const Text("______", style: normalText),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Current Accounts", style: normalText.copyWith(fontSize: 12)),
                    const Text("______", style: normalText),
                  ],
                ),
              ],
            ),
            1.5.h10,
            // Icon(
            //   isClicked ? CupertinoIcons.chevron_up : CupertinoIcons.chevron_down,
            //   color: whiteColor,
            //   size: 18,
            // ),
          ],
        ),
      ),
      expandedWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: coinList
              .map(
                (e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e, style: normalText),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "0.00000",
                            style: TextStyle(color: whiteColor),
                          ),
                          1.w10,
                          buySellButton(
                              text: "Buy",
                              ontap: () {
                                nextPageRoute(context,  BuyCryptoPage(cryptotype: e,));
                              }),
                          1.w10,
                          buySellButton(text: "Sell", ontap: () {}),
                        ],
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget myCardsIds() {
    return CustomExpandable(
      headingWidget: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 0, 5),
        child: Text(
          "Your cards and IDs",
          style: appbarHeading.copyWith(fontSize: 18),
        ),
      ),
      expandedWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Wrap(
          runSpacing: 5,
          spacing: 12,
          children: [
            gradientCard("Business Card", () {
              pushRoute(context, "/businesscard");
            }),
            gradientCard("My PayChat Card", () {
              pushRoute(context, "/paychatcard");
            }),
            gradientCard("Insurance Cards", () {
              nextPageRoute(context, const InsuranceCard());
            }),
            gradientCard("Driver Licence", () {
              nextPageRoute(context, const Drivericence());
            }),
            gradientCard("Credit Cards", () {
              nextPageRoute(context, const CreditCard());
            }),
            gradientCard("MISC Document", () {
              nextPageRoute(context, const Miscellaneous());
            }),
            gradientCard("National ID Card", () {
              nextPageRoute(context, const NationalCard());
            }),
            gradientCard("Passport", () {
              nextPageRoute(context, const Passport());
            }),
            gradientCard("Health Passport", () {
              nextPageRoute(context, const HealthPassport());
            }),
          ],
        ),
      ),
      collapedWidget: const SizedBox(),
    );
  }

  Widget currentTransactions() {
    return CustomExpandable(
      headingWidget: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 0, 5),
        child: Text(
          "Current Transactions",
          style: appbarHeading.copyWith(fontSize: 18),
        ),
      ),
      expandedWidget: const Column(
        children: [
          SettingsTile(
            icon: "ic_call_nobe",
            name: "Top up / Withdrawal",
            color: Color(0xFF322d37),
          ),
          SettingsTile(
            icon: "ic_call_nobe",
            name: "Buy / Sell",
            color: Color(0xFF322d37),
          ),
          SettingsTile(
            icon: "ic_call_nobe",
            name: "Send / Receive ",
            color: Color(0xFF322d37),
          ),
        ],
      ),
      collapedWidget: const SizedBox(),
    );
  }

  Widget activeFinances() {
    return CustomExpandable(
      headingWidget: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 0, 5),
        child: Text(
          "Active Finances",
          style: appbarHeading.copyWith(fontSize: 18),
        ),
      ),
      expandedWidget: const SizedBox(),
      collapedWidget: const SizedBox(),
    );
  }

  Widget myGallery() {
    return CustomExpandable(
      headingWidget: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 0, 5),
        child: Text(
          "My Gallery",
          style: appbarHeading.copyWith(fontSize: 18),
        ),
      ),
      expandedWidget: const SizedBox(),
      collapedWidget: const SizedBox(),
    );
  }

  Widget myDocument() {
    return CustomExpandable(
      headingWidget: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 0, 5),
        child: Text(
          "My Documents",
          style: appbarHeading.copyWith(fontSize: 18),
        ),
      ),
      expandedWidget: const SizedBox(),
      collapedWidget: const SizedBox(),
    );
  }

  Widget createMyStore() {
    return CustomExpandable(
      headingWidget: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 0, 5),
        child: Text(
          "Create My Store",
          style: appbarHeading.copyWith(fontSize: 18),
        ),
      ),
      expandedWidget: const SizedBox(),
      collapedWidget: const SizedBox(),
    );
  }

  Widget gradientCard(String name, Function()? ontap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: InkWell(
        onTap: ontap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(defaultPadding * 2)),
            gradient: LinearGradient(
              colors: [
                Color(0xFF4B02B1),
                // Color(0xFF3802eb),
                Color(0xFF1D9EDC),
              ],
            ),
          ),
          child: Text(
            name,
            style: normalText.copyWith(fontSize: 14),
          ),
        ),
      ),
    );
  }

  Widget buySellButton({required String text, required Function()? ontap}) {
    return InkWell(
      onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: whiteColor.withOpacity(0.8),
              offset: const Offset(-1, -1),
              blurRadius: 1,
              spreadRadius: 0,
            ),
            const BoxShadow(
              color: blackColor,
              offset: Offset(1, 1),
              blurRadius: 1,
              spreadRadius: 0,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          text,
          style: normalText.copyWith(fontSize: 12),
        ),
      ),
    );
  }
}
