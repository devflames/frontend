import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/models/all_chat_model.dart';
import 'package:pinksurfing/models/contact_list_model.dart';
import 'package:pinksurfing/provider/chat_provider.dart';
import 'package:pinksurfing/provider/contacts_provider.dart';
import 'package:pinksurfing/screens/Navigation/chat/add_group_chat.dart';
import 'package:pinksurfing/screens/Navigation/home/widgets/custom_tab_bar.dart';
import 'package:pinksurfing/screens/Navigation/home/widgets/home_action_bar.dart';
import 'package:pinksurfing/screens/Navigation/home/widgets/home_chats_list.dart';
import 'package:pinksurfing/screens/Navigation/home/widgets/home_contacts_list.dart';

import '../../../utils/widgets/buttons/app_ourtlined_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageController _pageController;
  int chatType = 1; // 1- business, 2 - personal
  final TextEditingController searchController = TextEditingController();
  Rx<bool> loading = false.obs;
  int coins = 2000;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    Future.delayed(Duration.zero, () async {
      loading.value = true;
      try {
        await ContactsProvider.getContactList(context);
        await ChatProvider.getallChats(context);
      } catch (err) {
        log("Error: $err");
      } finally {
        loading.value = false;
      }
    });
  }

  List<GroupInfo> get businessChats =>
      (ChatProvider.allchatModel.value.groupInfo ?? [])
          .where((e) => e.chatType == "business")
          .toList();

  List<Datum> get businessContacts =>
      (ContactsProvider.contactListModel.value.data ?? [])
          .where((e) => e.chatType == "business")
          .toList();

  List<GroupInfo> get personalChats =>
      (ChatProvider.allchatModel.value.groupInfo ?? [])
          .where((e) => e.chatType == "personal")
          .toList();

  List<Datum> get personalContacts =>
      (ContactsProvider.contactListModel.value.data ?? [])
          .where((e) => e.chatType == "personal")
          .toList();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          HomeActionBar(textEditingController: searchController),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: CustomTabBar(
                    title: "Business Chat",
                    isSelected: chatType == 1,
                    onTap: () {
                      setState(() {
                        chatType = 1;
                        _pageController.jumpToPage(0);
                      });
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomTabBar(
                    title: "Personal Chat",
                    isSelected: chatType == 2,
                    onTap: () {
                      setState(() {
                        chatType = 2;
                        _pageController.jumpToPage(1);
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                loading.isFalse
                    ? Container(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white.withOpacity(0.05),
                        ),
                        child: PageView(
                          controller: _pageController,
                          onPageChanged: (index) {
                            setState(() {
                              chatType = index + 1;
                            });
                          },
                          children: [
                            businessChats.isEmpty && businessContacts.isEmpty
                                ? const Center(child: Text("No Chats available"))
                                : ListView(
                                    padding: const EdgeInsets.symmetric(vertical: 0),
                                    children: [
                                      if (businessChats.isNotEmpty)
                                        HomeChatsList(
                                          chats: businessChats,
                                          isBusiness: true,
                                        ),
                                      HomeContactsList(
                                        chats: businessContacts,
                                        isBusiness: true,
                                      ),
                                    ],
                                  ),
                            personalChats.isEmpty && personalContacts.isEmpty
                                ? const Center(child: Text("No Chats available"))
                                : SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        HomeChatsList(
                                          chats: personalChats,
                                          isBusiness: false,
                                        ),
                                        HomeContactsList(
                                          chats: personalContacts,
                                          isBusiness: false,
                                        ),
                                      ],
                                    ),
                                  ),
                          ],
                        ),
                      )
                    : const Center(child: CircularProgressIndicator()),
                Positioned(
                  right: 32,
                  bottom: 32,
                  width: 240,
                  child: AppOutlinedButton(
                    asset: "assets/icons/add.svg",
                    title: "Add ${chatType == 1 ? "Business" : "Personal"} Chat",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddGroupOrContact(isBusiness: chatType == 1),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
