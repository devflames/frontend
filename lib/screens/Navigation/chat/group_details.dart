import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_help.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_userdetails.dart';
import 'package:pinksurfing/screens/Navigation/chat/teams.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class GroupDetails extends StatefulWidget {
  static const routeName = "/groupDetails";
  const GroupDetails({super.key});

  @override
  State<GroupDetails> createState() => _GroupDetailsState();
}

class _GroupDetailsState extends State<GroupDetails> {
  // Initialize with false (3 items)
  List<bool> isSelectedList = List.filled(3, false);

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
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DiffStackImage(
                  img1: "img_search_back",
                  type1: "1",
                  scale1: 1.9,
                  widget: Text(
                    "1.",
                    style: normalText.copyWith(fontSize: 12),
                  ),
                ),
                Text(
                  "Raihan <3 Khan",
                  style: normalText.copyWith(fontSize: 14),
                ),
                DiffStackImage(
                  img1: "img_search_back",
                  type1: "1",
                  scale1: 1.9,
                  widget: Text(
                    "personal",
                    style: normalText.copyWith(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: borderColor),
          //1st
          Row(
            children: [
              Expanded(
                child:
                    // Image.network(
                    //     UserProvider.userModel.value.userInfo!.profileImage!),
                    Image.asset(
                  "assets/images/ic_dummy_user.png",
                ),
              ),
              0.5.w10,
              Column(
                children: [
                  DiffStackImage(
                    img1: "img_search_back",
                    type1: "1",
                    scale1: 2,
                    widget: Text(
                      "1.",
                      style: normalText.copyWith(fontSize: 12),
                    ),
                  ),
                  DiffStackImage(
                    img1: "img_search_back",
                    type1: "1",
                    scale1: 2,
                    widget: Text(
                      "Technology",
                      style: normalText.copyWith(fontSize: 12),
                    ),
                  ),
                  DiffStackImage(
                    img1: "img_search_back",
                    type1: "1",
                    scale1: 2,
                    widget: Text(
                      "Sandy Hill",
                      style: normalText.copyWith(fontSize: 12),
                    ),
                  ),
                  DiffStackImage(
                    img1: "img_search_back",
                    type1: "1",
                    scale1: 2,
                    widget: Text(
                      "Calm",
                      style: normalText.copyWith(fontSize: 12),
                    ),
                  ),
                ],
              ),
              0.5.w10,
              Expanded(
                child:
                    // Image.network(
                    //     UserProvider.userModel.value.userInfo!.profileImage!),
                    Image.asset(
                  "assets/images/ic_dummy_user.png",
                ),
              ),
            ],
          ),

          //2nd
          Container(
            padding: const EdgeInsets.all(10),
            width: wd * 0.8,
            decoration: BoxDecoration(
              border: const Border(
                left: BorderSide(color: borderColor, width: 2),
                top: BorderSide(color: borderColor, width: 2),
              ),
              color: const Color(0xFF0F0E13),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: getImage(name: "arrow_teams", type: "2", scale: 3),
                ),
                getImage(name: "edit_teams", type: "2", scale: 3.5),
                GestureDetector(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (_) {
                          return const ChatHelp();
                        });
                  },
                  child:
                      getImage(name: "question_mark_tab", type: "2", scale: 5),
                ),
                // getImage(name: "arrow_team", type: "2", scale: 3),
              ],
            ),
          ),

          //3rd
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                border: const Border(
                  left: BorderSide(color: borderColor, width: 2),
                  top: BorderSide(color: borderColor, width: 2),
                ),
                color: const Color(0xFF1B1A26),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    width: wd * 0.8,
                    decoration: BoxDecoration(
                      border: const Border(
                        left: BorderSide(color: borderColor, width: 2),
                        top: BorderSide(color: borderColor, width: 2),
                      ),
                      color: const Color(0xFF0F0E13),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Team 1:",
                            style: normalText.copyWith(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        SizedBox(
                          height: 35,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              getImage(
                                  name: "ic_dummy_user", type: "2", height: 10),
                              0.5.w10,
                              getImage(name: "app_logo", type: "2"),
                            ],
                          ),
                        ),
                        InkWell(
                            onTap: () {
                              nextPageRoute(context, const Teams());
                            },
                            child: getImage(
                                name: "arrow_team", type: "2", scale: 3.5)),
                      ],
                    ),
                  ),
                  1.h10,
                  Expanded(
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        // Image.network(UserProvider
                        //     .userModel.value.userInfo!.profileImage!),
                        Image.asset(
                          "assets/images/ic_dummy_user.png",
                        ),
                        1.w10,
                        // Image.network(UserProvider
                        //     .userModel.value.userInfo!.profileImage!),
                        Image.asset(
                          "assets/images/ic_dummy_user.png",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          1.h10,

          //4th
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                border: const Border(
                  left: BorderSide(color: borderColor, width: 2),
                  top: BorderSide(color: borderColor, width: 2),
                ),
                color: const Color(0xFF1B1A26),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          border: Border.all(color: borderColor),
                          color: const Color(0xFF1B1A26),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "Undo",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          border: Border.all(color: borderColor),
                          color: const Color(0xFF1B1A26),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "4/250",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          border: Border.all(color: borderColor),
                          color: const Color(0xFF1B1A26),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Sort obtained",
                              style: normalText.copyWith(fontSize: 12),
                            ),
                            0.5.w10,
                            getImage(name: "sort_arrow", type: "2", scale: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                  1.h10,
                  Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 0.8,
                        crossAxisCount: 4,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      shrinkWrap: true,
                      itemCount: 3,
                      itemBuilder: ((context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onLongPress: () {
                                setState(() {
                                  isSelectedList[index] = true;
                                });
                              },
                              onTap: () {
                                if (isSelectedList[index] == true) {
                                  setState(() {
                                    isSelectedList[index] = false;
                                  });
                                }
                              },
                              child: Stack(
                                alignment: Alignment.topLeft,
                                children: [
                                  // Image.network(
                                  //   UserProvider.userModel.value.userInfo!
                                  //       .profileImage!,
                                  //   height: 80,
                                  // ),
                                  Image.asset(
                                    "assets/images/ic_dummy_user.png",
                                    height: 80,
                                  ),
                                  if (isSelectedList[index])
                                    const CircleAvatar(
                                      radius: 10,
                                      backgroundColor: indicatorColor,
                                      child: Icon(
                                        Icons.done_rounded,
                                        color: whiteColor,
                                        size: 12,
                                      ),
                                    )
                                ],
                              ),
                            ),
                            0.5.h10,
                            Text("Raihan <3 Khan",
                                style: normalText.copyWith(fontSize: 10)),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),

          //5th
          Container(
            color: blackColor,
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buySellButton(text: "Edit Teams", ontap: () {}),
                buySellButton(text: "Change Team Logo", ontap: () {}),
                buySellButton(text: "Undo-Vip", ontap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
