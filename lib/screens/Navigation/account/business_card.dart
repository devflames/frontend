import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/flipcard_custom.dart';

class BusinessCard extends StatefulWidget {
  static const routeName = "/businesscard";
  const BusinessCard({super.key});

  @override
  State<BusinessCard> createState() => _BusinessCardState();
}

class _BusinessCardState extends State<BusinessCard> {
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
            padding: const EdgeInsets.all(5),
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
              height: 230,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A27),
                border: Border.all(color: indicatorColor),
              ),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  getImage(name: "business_block", type: "2", scale: 1.3),
                  1.w10,
                  SizedBox(
                    width: wd * 0.55,
                    child: Column(
                      // mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        1.h10,
                        Text(
                          "${UserProvider.userModel.value.userInfo!.firstName ?? "User"} ${UserProvider.userModel.value.userInfo!.lastName ?? "User"}",
                          style: appbarHeading.copyWith(fontSize: 15),
                        ),
                        2.5.h10,
                        Container(
                          height: 3,
                          color: const Color(0xFFE4CC84),
                          // color: whiteColor,
                        ),
                        1.h10,
                        Text(
                          "${UserProvider.userModel.value.userInfo!.businessProfile!.unit}, ${UserProvider.userModel.value.userInfo!.businessProfile!.streetAddress},\n${UserProvider.userModel.value.userInfo!.businessProfile!.city}, ${UserProvider.userModel.value.userInfo!.businessProfile!.state}, ${UserProvider.userModel.value.userInfo!.businessProfile!.postalCode}",
                          style: normalText.copyWith(
                              fontSize: 10, fontWeight: FontWeight.w300),
                        ),
                        1.h10,
                        Text(
                          "${UserProvider.userModel.value.userInfo!.businessProfile!.phone}",
                          style: normalText.copyWith(
                              fontSize: 12, fontWeight: FontWeight.w300),
                        ),
                        1.h10,
                        Text(
                          "${UserProvider.userModel.value.userInfo!.businessProfile!.email}\n${UserProvider.userModel.value.userInfo!.businessProfile!.website}",
                          style: normalText.copyWith(
                              fontSize: 12, fontWeight: FontWeight.w300),
                        ),
                      ],
                    ),
                  ),
                  1.w10,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      UserProvider.userModel.value.userInfo!.businessProfile!
                                  .logo !=
                              ""
                          ? Image.network(
                              UserProvider.userModel.value.userInfo!
                                  .businessProfile!.logo
                                  .toString(),
                              height: 70,
                              width: 70,
                            )
                          : CircleAvatar(
                              radius: 70,
                              backgroundColor: Colors.transparent,
                              child: ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(defaultPadding * 3),
                                child:
                                    getImage(name: "ic_dummy_user", type: "2"),
                              ),
                            ),
                      Container(
                        color: indicatorColor,
                        height: 70,
                        width: 70,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
