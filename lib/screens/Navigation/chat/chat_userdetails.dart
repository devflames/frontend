import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';

class ChatUserDetails extends StatefulWidget {
  const ChatUserDetails({super.key});

  @override
  State<ChatUserDetails> createState() => _ChatUserDetailsState();
}

class _ChatUserDetailsState extends State<ChatUserDetails> {
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: customAppbar(
        autoImplyLeading: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: whiteColor,
              size: 28,
            ),
          ),
          1.5.w10,
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // top widget
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        Image.network(UserProvider.userModel.value.userInfo!.profileImage!),
                        DiffStackImage(
                          widget: Text(
                            "Profile",
                            style: normalText.copyWith(fontSize: 10),
                          ),
                          img1: 'profile_background',
                          type1: '2',
                          scale1: 2,
                        ),
                      ],
                    ),
                  ),
                  0.5.w10,
                  Column(
                    children: [
                      DiffStackImage(
                        img1: "img_search_back",
                        type1: "1",
                        scale1: 1.7,
                        widget: Text(
                          "1.",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                      ),
                      DiffStackImage(
                        img1: "img_search_back",
                        type1: "1",
                        scale1: 1.7,
                        widget: Text(
                          "Technology",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                      ),
                      DiffStackImage(
                        img1: "img_search_back",
                        type1: "1",
                        scale1: 1.7,
                        widget: Text(
                          "Sandy Hill",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                      ),
                      DiffStackImage(
                        img1: "img_search_back",
                        type1: "1",
                        scale1: 1.7,
                        widget: Text(
                          "Calm",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                      ),
                      1.h10,
                      Image.network(
                        UserProvider.userModel.value.userInfo!.profileImage!,
                        width: 50,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            1.5.h10,
            // mid 1
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "1st Line",
                          style: normalText.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              "Filter",
                              style: normalText,
                            ),
                            1.3.w10,
                            buySellButton(text: "Industry", ontap: () {}),
                            0.7.w10,
                            buySellButton(text: "Location", ontap: () {}),
                          ],
                        ),
                      ],
                    ),
                    Expanded(
                      child: Container(
                        height: 220,
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B1A26),
                          borderRadius: BorderRadius.circular(10),
                          border: const Border(
                            left: BorderSide(color: borderColor),
                            top: BorderSide(color: borderColor),
                          ),
                        ),
                        width: double.infinity,
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemCount: 1,
                          itemBuilder: ((context, index) {
                            return Image.network(
                              UserProvider.userModel.value.userInfo!.profileImage!,
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            0.5.h10,
            // mid 2
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "2nd Line",
                          style: normalText.copyWith(fontWeight: FontWeight.bold),
                        ),
                        // Row(
                        //   mainAxisSize: MainAxisSize.min,
                        //   children: [
                        //     const Text(
                        //       "Filter",
                        //       style: normalText,
                        //     ),
                        //     1.3.w10,
                        //     buySellButton(text: "Industry", ontap: () {}),
                        //     0.7.w10,
                        //     buySellButton(text: "Location", ontap: () {}),
                        //   ],
                        // ),
                        const SizedBox(),
                      ],
                    ),
                    Expanded(
                      child: Container(
                        height: 220,
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B1A26),
                          borderRadius: BorderRadius.circular(10),
                          border: const Border(
                            left: BorderSide(color: borderColor),
                            top: BorderSide(color: borderColor),
                          ),
                        ),
                        width: double.infinity,
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemCount: 7,
                          itemBuilder: ((context, index) {
                            return getImage(name: "ic_dummy_user", type: "2");
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // business card
            Padding(
              padding: const EdgeInsets.only(top: 7, bottom: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1B1A26),
                  borderRadius: BorderRadius.circular(30),
                  border: const Border(
                    left: BorderSide(color: borderColor),
                    top: BorderSide(color: borderColor),
                  ),
                ),
                child: MyButton(
                  shadow: false,
                  ontap: () {},
                  text: "Business Card",
                  height: 50,
                  width: wd * 0.7,
                  borderRadius: 30,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buySellButton({required String text, required Function()? ontap}) {
  return InkWell(
    onTap: ontap,
    child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1B1A26),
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

class DiffStackImage extends StatelessWidget {
  final String img1;
  final String type1;
  final double scale1;
  final Widget widget;
  final Alignment alignment;
  const DiffStackImage({
    super.key,
    required this.img1,
    required this.type1,
    this.scale1 = 1,
    required this.widget,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: alignment,
      children: [
        getImage(name: img1, type: type1, scale: scale1),
        widget,
      ],
    );
  }
}
