import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/models/contact_list_model.dart';
import 'package:pinksurfing/provider/chat_provider.dart';
import 'package:pinksurfing/provider/contacts_provider.dart';
import 'package:pinksurfing/screens/Navigation/chat/add_contact.dart';
import 'package:pinksurfing/screens/Navigation/chat/widgets/conversation_tile.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/personal_chats_page.dart';
import 'package:pinksurfing/screens/Navigation/home/widgets/custom_tab_bar.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/widgets/pay_chat_action_bar.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_ourtlined_button.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import SharedPreferences

import '../../../models/all_chat_model.dart';

///
/// Created by Auro on 07/07/24
///

class PayChatFragment extends StatefulWidget {
  const PayChatFragment({super.key});

  @override
  State<PayChatFragment> createState() => _PayChatFragmentState();
}

class _PayChatFragmentState extends State<PayChatFragment> {
  int chatType = 1; // 1- pay me , 2 - pay out
  final TextEditingController searchController = TextEditingController();
  Rx<bool> loading = false.obs;

  // Flag to track if data has already been fetched
  bool isPaychatDataFetched = false;

  @override
  void initState() {
    super.initState();
    _checkDataFetchedFlag(); // Check if data has already been fetched
  }

  // Check if the data fetched flag is set in SharedPreferences
  Future<void> _checkDataFetchedFlag() async {
    final prefs = await SharedPreferences.getInstance();
    isPaychatDataFetched = prefs.getBool('isPaychatDataFetched') ??
        false; // Default to false if not set

    if (!isPaychatDataFetched) {
      _fetchPaychatContacts(); // Only fetch data if it hasn't been fetched already
    } else {
      log("Data has already been fetched.");
    }
  }

  // Fetch paychat contacts and all chats
  Future<void> _fetchPaychatContacts() async {
    setState(() {
      loading.value = true; // Set loading state to true
    });

    try {
      await ContactsProvider.getContactList(context);
      log("Paychat Contacts fetched: ${ContactsProvider.contactListModel.value.data}");

      await ChatProvider.getallChats(context);
      log("Chats fetched: ${ChatProvider.allchatModel.value.groupInfo}");

      setState(() {
        loading.value =
            false; // Set loading state to false after data is fetched
      });

      // Set the flag in SharedPreferences to mark that data has been fetched
      final prefs = await SharedPreferences.getInstance();
      prefs.setBool('isPaychatDataFetched', true); // Set the flag
      log("Data fetched and flag set.");
    } catch (e) {
      setState(() {
        loading.value =
            false; // Ensure loading state is false in case of an error
      });
      log("Error fetching data: $e");
    }
  }

  // Get the list of paychat chats
  List<GroupInfo> get paychatChats {
    final groupInfoList = ChatProvider.allchatModel.value.groupInfo;

    if (groupInfoList == null) {
      return [];
    }

    return groupInfoList.where((e) {
      return e.chatType == "paychat";
    }).toList();
  }

  // Get the list of paychat contacts
  List<Datum> get paychatContacts {
    final contactData = ContactsProvider.contactListModel.value.data;

    if (contactData == null) {
      return [];
    }

    return contactData.where((e) {
      return e.chatType == "paychat";
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PayChatActionBar(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: CustomTabBar(
                  title: "Pay Me",
                  isSelected: chatType == 1,
                  onTap: () {
                    setState(() {
                      chatType = 1;
                    });
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomTabBar(
                  title: "Pay Out",
                  isSelected: chatType == 2,
                  onTap: () {
                    setState(() {
                      chatType = 2;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        loading.isFalse
            ? Expanded(
                child: Stack(
                  children: [
                    paychatChats.isEmpty && paychatContacts.isEmpty
                        ? const Center(
                            child: Text("No Chats available"),
                          )
                        : Container(
                            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white.withOpacity(0.05),
                            ),
                            child: ListView.separated(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 16, 16, 75),
                              separatorBuilder: (c, i) =>
                                  const SizedBox(height: 16),
                              itemBuilder: (c, i) => ConversationTile(
                                name: paychatContacts[i].firstName,
                                lastMessage:
                                    paychatContacts[i].lastMessage != null
                                        ? jsonDecode(paychatContacts[i]
                                            .lastMessage!)['message']
                                        : 'Hello world',
                                avatar: paychatContacts[i].profileImage,
                                onTap: () {
                                  nextPageRoute(
                                    context,
                                    PersonalChatsPage(
                                      userProfile: paychatContacts[i],
                                      chatType: 'paychat',
                                      isBusiness: false,
                                      lastSeen: paychatContacts[i].lastSeen,
                                      isPaychat: true,
                                    ),
                                  );
                                },
                              ),
                              itemCount: paychatContacts.length,
                            ),
                          ),
                    Positioned(
                      right: 32,
                      bottom: 32,
                      width: 150,
                      child: AppOutlinedButton(
                        asset: "assets/icons/add.svg",
                        title: "Create",
                        onTap: () {
                          nextPageRoute(
                            context,
                            AddContact(
                              isBusiness: false,
                              isPaychat: true,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              )
            : const Expanded(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
      ],
    );
  }
}
