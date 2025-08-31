import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';

class ChatTile extends StatelessWidget {
  final String name;
  final bool isRead;
  final String profilePic;
  final Function()? ontap;
  const ChatTile(
      {super.key,
      required this.ontap,
      required this.isRead,
      required this.profilePic,
      required this.name});

  @override
  Widget build(BuildContext context) {
    log("aprofile Pic :: $profilePic");
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 5),
      child: GestureDetector(
        onTap: ontap,
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding / 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.transparent,
            border: const Border(
              bottom: BorderSide(
                color: Colors.grey,
                width: 0.3, // This is the width of the underline
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.transparent,
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(defaultPadding * 3),
                          child: profilePic == ""
                              ? getImage(name: "ic_dummy_user", type: "2")
                              : Image.network(profilePic),
                        ),
                      ),
                    ],
                  ),
                  1.w10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        name,
                        style: normalText.copyWith(fontSize: 18),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          getImage(
                              name: isRead ? "ic_read" : "ic_received",
                              type: "2"),
                          0.5.w10,
                          Text(
                            "Hello",
                            style: normalText.copyWith(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "1:12 AM",
                        style: normalText.copyWith(
                            color: Colors.lightBlue,
                            fontWeight: FontWeight.w400,
                            fontSize: 12),
                      ),
                      1.w10,
                      const CircleAvatar(
                        radius: 10,
                        backgroundColor: indicatorColor,
                        child: Text(
                          "2",
                          style: TextStyle(
                              color: whiteColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
// Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
//       child: ListTile(
//         shape: const RoundedRectangleBorder(
//           side: BorderSide(
//             width: 0.4,
//             color: borderColor,
//           ),
//           borderRadius: BorderRadius.all(Radius.circular(10)),
//         ),
//         tileColor: primaryColor,
//         isThreeLine: true,
//         title: const Text(
//           "Raihan",
//           style: TextStyle(
//             color: whiteColor,
//           ),
//         ),
//         subtitle: const Text(
//           "Text",
//           style: TextStyle(color: Colors.white54),
//         ),
//         leading: const CircleAvatar(
//           backgroundColor: Colors.black,
//           radius: 25,
//           backgroundImage: AssetImage("assets/images/img_login_chat.png"),
//         ),
//         trailing: Column(
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   "1:12 AM",
//                   style: normalText.copyWith(color: Colors.lightBlue, fontWeight: FontWeight.w400, fontSize: 12),
//                 ),
//                 1.w10,
//                 const CircleAvatar(
//                   radius: 10,
//                   backgroundColor: indicatorColor,
//                   child: Text(
//                     "2",
//                     style: TextStyle(color: whiteColor, fontWeight: FontWeight.bold, fontSize: 15),
//                   ),
//                 )
//               ],
//             ),
//           ],
//         ),
//         onTap: ontap,
//       ),
//     );