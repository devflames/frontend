import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/flipcard_custom.dart';

class PayChatCard extends StatefulWidget {
  static const routeName = "/paychatcard";
  const PayChatCard({super.key});

  @override
  State<PayChatCard> createState() => _PayChatCardState();
}

class _PayChatCardState extends State<PayChatCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: blackColor,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.share,
              color: whiteColor,
              size: 30,
            ),
          ),
          2.w10,
        ],
      ),
      backgroundColor: blackColor,
      body: Center(
        child: CustomFlipCard(
          front: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(60, 10, 20, 15),
              height: 230,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF6553A0),
                    Color(0xFFA960A3),
                  ],
                ),
                borderRadius: BorderRadius.circular(35),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 13),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFA960A3),
                          Color(0xFF6553A0),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Text(
                      "PS PAY CHAT ID",
                      style: appbarHeading.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
                    ),
                  ),
                  1.5.h10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            UserProvider.userModel.value.userInfo!.profileImage!,
                            height: 90,
                          ),
                          1.w10,
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  UserProvider.userModel.value.userInfo!.firstName!,
                                  style: appbarHeading.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  UserProvider.userModel.value.userInfo!.industry!,
                                  style: appbarHeading.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        color: whiteColor,
                        width: 70,
                        height: 70,
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "PSPAYID:   ${UserProvider.userModel.value.userInfo!.pspayId!}       ",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                        Text(
                          "Scan QR or enter PSPAYID",
                          style: normalText.copyWith(fontSize: 10),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            UserProvider.userModel.value.userInfo!.businessProfile!.website!,
                            style: normalText.copyWith(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
