import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_userdetails.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';

class Teams extends StatefulWidget {
  static const routeName = "/teams";
  const Teams({super.key});

  @override
  State<Teams> createState() => _TeamsState();
}

class _TeamsState extends State<Teams> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1B27),
      appBar: customAppbar(
        autoImplyLeading: true,
        title: "Select Teams to Edit",
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: borderColor, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.all(5),
                child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return teamsContainer("ee", "logo");
                  },
                ),
              ),
            ),
            Container(
              alignment: Alignment.centerRight,
              height: 80,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor:
                      const MaterialStatePropertyAll(indicatorColor),
                  shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    getImage(name: "arrow_teams", type: "2", scale: 4),
                    1.w10,
                    const Text(
                      "Back",
                      style: normalText,
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget teamsContainer(String name, String logo) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        padding: const EdgeInsets.all(5),
        width: double.infinity,
        height: ht * 0.3,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.redAccent[700] as Color, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text.rich(
                  TextSpan(
                    text: "Team : ",
                    children: [
                      TextSpan(
                        text: name,
                        style: normalText.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xFF5613C5),
                          decorationThickness: 3,
                        ),
                      ),
                    ],
                  ),
                  style: normalText,
                ),
                Image.asset(
                  "assets/images/app_logo.png",
                  height: 55,
                  width: 55,
                ),
              ],
            ),
            Expanded(
              child:
                  // Image.network(
                  //   UserProvider.userModel.value.userInfo!.profileImage!,
                  //   height: 55,
                  //   width: 55,
                  // ),
                  Image.asset(
                "assets/images/ic_dummy_user.png",
                height: 55,
                width: 55,
              ),
            ),
            Expanded(
              child:
                  // Image.network(
                  //   UserProvider.userModel.value.userInfo!.profileImage!,
                  //   height: 55,
                  //   width: 55,
                  // ),
                  Image.asset(
                "assets/images/ic_dummy_user.png",
                height: 55,
                width: 55,
              ),
            ),
            Container(
              alignment: Alignment.centerRight,
              child: DiffStackImage(
                img1: "img_search_back",
                type1: "1",
                scale1: 1.9,
                widget: Text(
                  "Select",
                  style: normalText.copyWith(fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
