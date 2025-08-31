import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/chat_provider.dart';
import 'package:pinksurfing/provider/contacts_provider.dart';
import 'package:pinksurfing/screens/Navigation/chat/add_group_chat.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_tile.dart';
import 'package:pinksurfing/screens/Navigation/chat/chatpage.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_help.dart';
import 'package:pinksurfing/screens/Navigation/chat/group_details.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/settings_page.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/clipped_Container.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class Chat extends StatefulWidget {
  static const routeName = "/chat";
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final TextEditingController searchController = TextEditingController();
  Rx<bool> loading = false.obs;
  // final contactListData = ContactsProvider.contactListModel.value.data;
  int coins = 2000;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () async {
      loading(true);
      await ContactsProvider.getContactList(context).then((value) async {
        await ChatProvider.getallChats(context);
        loading(false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // final chatData = ChatProvider.allchatModel.value;
    // final businessGroupChatList = chatData.groupInfo!.where((e) {
    //   return e.chatType == "business";
    // });
    // final businesUserChatList = chatData.userInfo!.where(
    //   (e) {
    //     return e.chatType == "business";
    //   },
    // );
    // final personalUserChatList = chatData.userInfo!.where(
    //   (e) {
    //     return e.chatType == "personal";
    //   },
    // );
    // final personalUserGroupList = chatData.groupInfo!.where(
    //   (e) {
    //     return e.chatType == "personal";
    //   },
    // );
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(14, 14, 22, 1),
        appBar: customAppbar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: GestureDetector(
              onTap: () {
                showDialog(
                    context: context,
                    builder: (_) {
                      return const ChatHelp();
                    });
              },
              child: getImage(name: "question_mark_tab", type: "2", scale: 5),
            ),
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
            0.2.w10,
            InkWell(
              onTap: () {
                pushRoute(context, SettingsPage.routeName);
              },
              child: getImage(name: "img_settings", type: "2", scale: 2.5),
            ),
            1.w10,
          ],
        ),
        body: Obx(
          () {
            return loading.isFalse
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        height: 50,
                        decoration: const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(width: 1, color: borderColor)),
                          gradient: LinearGradient(colors: gradientColorList),
                        ),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                getImage(name: "coins", type: "2", scale: 3),
                                1.w10,
                                Text(
                                  "$coins MyBiz",
                                  style: normalText,
                                ),
                              ],
                            ),
                            Expanded(
                              child: CustomTextfield(
                                border: false,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                contentPadding: EdgeInsets.zero,
                                borderRadius: 10,
                                height: 30,
                                fillcolor: blackColor,
                                shadow: true,
                                prefix: const Icon(
                                  Icons.search,
                                  color: whiteColor,
                                ),
                                controller: searchController,
                                onChanged: (v) {},
                                hint: "",
                              ),
                            ),
                            getImage(name: "ic_call_nobe", type: "2", scale: 4),
                            1.w10,
                            getImage(name: "img_contact", type: "1", scale: 4),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      ClippedContainer(
                        cornorButtonName: "Business Contact",
                        ontapAdd: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const AddGroupOrContact(isBusiness: true),
                            ),
                          );
                        },
                        child: Obx(
                          () => (ChatProvider.allchatModel.value.userInfo!
                                      .where(
                                    (e) {
                                      return e.chatType == "business";
                                    },
                                  ).isNotEmpty ||
                                  ContactsProvider.contactListModel.value.data!
                                      .where(
                                    (e) {
                                      return e.chatType == "business";
                                    },
                                  ).isNotEmpty)
                              ? ListView(
                                  children: [
                                    //Business 1 to 1 Chat
                                    for (int i = 0;
                                        i <
                                            ContactsProvider
                                                .contactListModel.value.data!
                                                .where(
                                              (e) {
                                                return e.chatType == "business";
                                              },
                                            ).length;
                                        i++)
                                      ChatTile(
                                        isRead: i % 2 == 0 ? true : false,
                                        ontap: () {
                                          nextPageRoute(
                                            context,
                                            ChatPage(
                                              userProfile: ContactsProvider
                                                  .contactListModel.value.data!
                                                  .where(
                                                (e) {
                                                  return e.chatType ==
                                                      "business";
                                                },
                                              ).toList()[i],
                                              isGroup: false,
                                              isBusiness: true,
                                            ),
                                          );
                                        },
                                        name: ContactsProvider
                                            .contactListModel.value.data!
                                            .where(
                                              (e) {
                                                return e.chatType == "business";
                                              },
                                            )
                                            .toList()[i]
                                            .firstName!,
                                        profilePic: ContactsProvider
                                            .contactListModel.value.data!
                                            .where(
                                              (e) {
                                                return e.chatType == "business";
                                              },
                                            )
                                            .toList()[i]
                                            .profileImage!,
                                      ),
                                    //Business group Chat
                                    for (int i = 0;
                                        i <
                                            ChatProvider
                                                .allchatModel.value.groupInfo!
                                                .where(
                                              (e) {
                                                return e.chatType == "business";
                                              },
                                            ).length;
                                        i++)
                                      ChatTile(
                                        isRead: i % 2 == 0 ? true : false,
                                        ontap: () {
                                          nextPageRoute(
                                              context, const GroupDetails());
                                        },
                                        name: ChatProvider
                                            .allchatModel.value.groupInfo!
                                            .where(
                                              (e) {
                                                return e.chatType == "business";
                                              },
                                            )
                                            .toList()[i]
                                            .groupName!,
                                        profilePic: ChatProvider
                                                .allchatModel.value.groupInfo!
                                                .where(
                                                  (e) {
                                                    return e.chatType ==
                                                        "business";
                                                  },
                                                )
                                                .toList()[i]
                                                .groupImage ??
                                            "",
                                      ),
                                  ],
                                )
                              : const SizedBox(
                                  width: double.infinity,
                                  child: Center(
                                    child: Text(
                                      "No Chats available",
                                      style: normalText,
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      ClippedContainer(
                        cornorButtonName: "Personal Contact",
                        ontapAdd: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const AddGroupOrContact(isBusiness: false),
                            ),
                          );
                        },
                        child: Obx(
                          () => (ChatProvider.allchatModel.value.userInfo!
                                      .where(
                                    (e) {
                                      return e.chatType == "personal";
                                    },
                                  ).isNotEmpty ||
                                  ContactsProvider.contactListModel.value.data!
                                      .where(
                                    (e) {
                                      return e.chatType == "personal";
                                    },
                                  ).isNotEmpty)
                              ? ListView(
                                  children: [
                                    //Personal 1 to 1 Chat
                                    for (int i = 0;
                                        i <
                                            ContactsProvider
                                                .contactListModel.value.data!
                                                .where(
                                              (e) {
                                                return e.chatType == "personal";
                                              },
                                            ).length;
                                        i++)
                                      ChatTile(
                                        isRead: i % 2 == 0 ? true : false,
                                        ontap: () {
                                          nextPageRoute(
                                            context,
                                            ChatPage(
                                              userProfile: ContactsProvider
                                                  .contactListModel.value.data!
                                                  .where(
                                                (e) {
                                                  return e.chatType ==
                                                      "personal";
                                                },
                                              ).toList()[i],
                                              isGroup: false,
                                              isBusiness: true,
                                            ),
                                          );
                                        },
                                        name: ContactsProvider
                                            .contactListModel.value.data!
                                            .where(
                                              (e) {
                                                return e.chatType == "personal";
                                              },
                                            )
                                            .toList()[i]
                                            .firstName!,
                                        profilePic: ContactsProvider
                                            .contactListModel.value.data!
                                            .where(
                                              (e) {
                                                return e.chatType == "personal";
                                              },
                                            )
                                            .toList()[i]
                                            .profileImage!,
                                      ),

                                    // Personal Group Chat
                                    for (int i = 0;
                                        i <
                                            ChatProvider
                                                .allchatModel.value.groupInfo!
                                                .where((e) {
                                              return e.chatType == "personal";
                                            }).length;
                                        i++)
                                      ChatTile(
                                        isRead: i % 2 == 0 ? true : false,
                                        ontap: () {},
                                        name: ChatProvider
                                            .allchatModel.value.groupInfo!
                                            .where(
                                              (e) {
                                                return e.chatType == "personal";
                                              },
                                            )
                                            .toList()[i]
                                            .groupName!,
                                        profilePic: ChatProvider
                                                .allchatModel.value.groupInfo!
                                                .where(
                                                  (e) {
                                                    return e.chatType ==
                                                        "personal";
                                                  },
                                                )
                                                .toList()[i]
                                                .groupImage ??
                                            "",
                                      ),
                                  ],
                                )
                              : const SizedBox(
                                  width: double.infinity,
                                  child: Center(
                                    child: Text(
                                      "No Chats available",
                                      style: normalText,
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ],
                  )
                : const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
