import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_tile.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/add_pay_in.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/add_pay_out.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/channel_chat.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/knob_page.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/paychat_help.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/clipped_Container.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class PayChat extends StatefulWidget {
  static const routeName = "/paychat";
  const PayChat({super.key});

  @override
  State<PayChat> createState() => _PayChatState();
}

class _PayChatState extends State<PayChat> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(14, 14, 22, 1),
        appBar: customAppbar(
          title: "Pay - Chat",
          leading: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) {
                      return const PayChatHelp();
                    },
                  );
                },
                child:
                    getImage(name: "question_mark_tab", type: "2", scale: 5)),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: ht * 0.07,
              decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: gradientColorList)),
              // color: Colors.black,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "0000",
                        style: normalText,
                      ),
                      1.w10,
                      getImage(name: "coins", type: "2", scale: 2),
                    ],
                  ),
                  SizedBox(
                    width: wd * 0.6,
                    child: CustomTextfield(
                      borderRadius: 10,
                      height: 40,
                      fillcolor: blackColor,
                      shadow: true,
                      controller: searchController,
                      onChanged: (v) {},
                      hint: "Search",
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      nextPageRoute(context, const KnobPage());
                    },
                    child:
                        getImage(name: "pay_chat_dialer", type: "2", scale: 3),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 3),
                  Expanded(
                    child: ClippedContainer(
                      cornorButtonName: "Pay Me",
                      ontapAdd: () {
                        nextPageRoute(context, const AddPayIn());
                      },
                      child: Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: GestureDetector(
                                onTap: () {
                                  pushRoute(context, ChannelChat.routeName);
                                },
                                child: Container(
                                  height: 65,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    image: const DecorationImage(
                                      image: AssetImage(
                                          'assets/images/banner.png'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
                                        child: Image.asset(
                                          'assets/images/ic_dummy_user.png',
                                          height: 55,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.only(left: 8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Raihan the great lol',
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              'Pinksurfing is awesome',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            )
                            // Stack(
                            //   children: <Widget>[
                            //     Padding(
                            //       padding:
                            //           const EdgeInsets.symmetric(horizontal: 5.0),
                            //       child: ClipRRect(
                            //         borderRadius: BorderRadius.circular(10.0),
                            //         child: Image.asset(
                            //           'assets/images/banner.png',
                            //           width: MediaQuery.of(context).size.width,
                            //           height: 60,
                            //           fit: BoxFit.cover,
                            //         ),
                            //       ),
                            //     ),
                            //     // Other widgets go here
                            //     Row(
                            //       children: [
                            //         Image.asset(
                            //           'assets/images/ic_dummy_user.png',
                            //           height: 40,
                            //           fit: BoxFit.cover,
                            //         ),
                            //       ],
                            //     )
                            //   ],
                            // ),
                          ],
                        ),
                      ),
                      // child: Obx(
                      //   () => (ChatProvider.allchatModel.value.userInfo!.where(
                      //             (e) {
                      //               return e.chatType == "personal";
                      //             },
                      //           ).isNotEmpty &&
                      //           ContactsProvider.contactListModel.value.data!.where(
                      //             (e) {
                      //               return e.type == "personal";
                      //             },
                      //           ).isNotEmpty)
                      //       ? ListView(
                      //           children: [
                      //             //Personal 1 to 1 Chat
                      //             for (int i = 0;
                      //                 i <
                      //                     ContactsProvider
                      //                         .contactListModel.value.data!
                      //                         .where(
                      //                       (e) {
                      //                         return e.type == "business";
                      //                       },
                      //                     ).length;
                      //                 i++)
                      //               ChatTile(
                      //                 isRead: i % 2 == 0 ? true : false,
                      //                 ontap: () {},
                      //                 name: ContactsProvider
                      //                     .contactListModel.value.data!
                      //                     .where(
                      //                       (e) {
                      //                         return e.type == "personal";
                      //                       },
                      //                     )
                      //                     .toList()[i]
                      //                     .firstName!,
                      //                 profilePic: ContactsProvider
                      //                     .contactListModel.value.data!
                      //                     .where(
                      //                       (e) {
                      //                         return e.type == "personal";
                      //                       },
                      //                     )
                      //                     .toList()[i]
                      //                     .profileImage!,
                      //               ),
                      //             // Personal Group Chat
                      //             for (int i = 0;
                      //                 i <
                      //                     ChatProvider.allchatModel.value.groupInfo!
                      //                         .where((e) {
                      //                       return e.chatType == "personal";
                      //                     }).length;
                      //                 i++)
                      //               ChatTile(
                      //                 isRead: i % 2 == 0 ? true : false,
                      //                 ontap: () {},
                      //                 name: ChatProvider.allchatModel.value.groupInfo!
                      //                     .where(
                      //                       (e) {
                      //                         return e.chatType == "personal";
                      //                       },
                      //                     )
                      //                     .toList()[i]
                      //                     .groupName!,
                      //                 profilePic:
                      //                     ChatProvider.allchatModel.value.groupInfo!
                      //                         .where(
                      //                           (e) {
                      //                             return e.chatType == "personal";
                      //                           },
                      //                         )
                      //                         .toList()[i]
                      //                         .groupImage!,
                      //               ),
                      //           ],
                      //         )
                      //       : const SizedBox(
                      //           width: double.infinity,
                      //           child: Center(
                      //             child: Text(
                      //               "No Chats available",
                      //               style: normalText,
                      //             ),
                      //           ),
                      //         ),
                      // ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Expanded(
                    child: ClippedContainer(
                      cornorButtonName: "Pay Out",
                      ontapAdd: () {
                        nextPageRoute(context, const AddPayOut());
                      },
                      child: Column(
                        children: [
                          ChatTile(
                            isRead: true,
                            ontap: () {},
                            name: 'Raihan2',
                            profilePic: '',
                          ),
                        ],
                      ),
                      // Obx(
                      //   () => (ChatProvider.allchatModel.value.userInfo!.where(
                      //             (e) {
                      //               return e.chatType == "personal";
                      //             },
                      //           ).isNotEmpty &&
                      //           ContactsProvider.contactListModel.value.data!.where(
                      //             (e) {
                      //               return e.type == "personal";
                      //             },
                      //           ).isNotEmpty)
                      //       ? ListView(
                      //           children: [
                      //             //Personal 1 to 1 Chat
                      //             for (int i = 0;
                      //                 i <
                      //                     ContactsProvider
                      //                         .contactListModel.value.data!
                      //                         .where(
                      //                       (e) {
                      //                         return e.type == "business";
                      //                       },
                      //                     ).length;
                      //                 i++)
                      //               ChatTile(
                      //                 isRead: i % 2 == 0 ? true : false,
                      //                 ontap: () {},
                      //                 name: ContactsProvider
                      //                     .contactListModel.value.data!
                      //                     .where(
                      //                       (e) {
                      //                         return e.type == "personal";
                      //                       },
                      //                     )
                      //                     .toList()[i]
                      //                     .firstName!,
                      //                 profilePic: ContactsProvider
                      //                     .contactListModel.value.data!
                      //                     .where(
                      //                       (e) {
                      //                         return e.type == "personal";
                      //                       },
                      //                     )
                      //                     .toList()[i]
                      //                     .profileImage!,
                      //               ),
                      //             // Personal Group Chat
                      //             for (int i = 0;
                      //                 i <
                      //                     ChatProvider.allchatModel.value.groupInfo!
                      //                         .where((e) {
                      //                       return e.chatType == "personal";
                      //                     }).length;
                      //                 i++)
                      //               ChatTile(
                      //                 isRead: i % 2 == 0 ? true : false,
                      //                 ontap: () {},
                      //                 name: ChatProvider.allchatModel.value.groupInfo!
                      //                     .where(
                      //                       (e) {
                      //                         return e.chatType == "personal";
                      //                       },
                      //                     )
                      //                     .toList()[i]
                      //                     .groupName!,
                      //                 profilePic:
                      //                     ChatProvider.allchatModel.value.groupInfo!
                      //                         .where(
                      //                           (e) {
                      //                             return e.chatType == "personal";
                      //                           },
                      //                         )
                      //                         .toList()[i]
                      //                         .groupImage!,
                      //               ),
                      //           ],
                      //         )
                      //       : const SizedBox(
                      //           width: double.infinity,
                      //           child: Center(
                      //             child: Text(
                      //               "No Chats available",
                      //               style: normalText,
                      //             ),
                      //           ),
                      //         ),
                      // ),
                      //  ListView.builder(
                      //     itemCount: 10,
                      //     itemBuilder: (_, index) {
                      //       // return ChatTile(ontap: () {});
                      //       return ChatTile(
                      //         name: "",
                      //         profilePic: "pay_chat_dialer",
                      //         isRead: index % 2 == 0 ? true : false,
                      //         ontap: () {
                      //           pushRoute(context, "/chatpage");
                      //         },
                      //       );
                      //     }),
                    ),
                  ),
                  const SizedBox(height: 5),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
