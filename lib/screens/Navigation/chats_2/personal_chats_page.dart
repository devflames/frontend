import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pinksurfing/models/contact_list_model.dart';
import 'package:pinksurfing/models/one_to_ont_message.dart';
import 'package:pinksurfing/provider/call_provider.dart';
import 'package:pinksurfing/provider/chat_provider.dart';
import 'package:pinksurfing/provider/paychat_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/business_details/business_user_details_page.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/user_details_page.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/widgets/chat_tile.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/widgets/send_message_field.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_ourtlined_button.dart';
import 'package:pinksurfing/utils/widgets/cached_image.dart';

///
/// Created by Auro on 14/07/24
///

class PersonalChatsPage extends StatefulWidget {
  static const routeName = "/personal-chats";

  final Datum? userProfile;
  final bool isBusiness;
  final DateTime? lastSeen;
  final bool isPaychat;
  final String? chatType;
  bool isGroup;
  final String? dialAskAmount;

  PersonalChatsPage({
    super.key,
    this.userProfile,
    this.isBusiness = false,
    this.lastSeen,
    this.isPaychat = false,
    this.chatType,
    this.isGroup = false,
    this.dialAskAmount,
  });

  @override
  State<PersonalChatsPage> createState() => _PersonalChatsPageState();
}

class _PersonalChatsPageState extends State<PersonalChatsPage> {
  TextEditingController messageController = TextEditingController();
  RxBool loading = false.obs;
  RxBool btnLoading = false.obs;
  ScrollController scrollController = ScrollController();

  String lastSeenFormatDateTime(DateTime dateTime) {
    // DateTime dateTime = DateTime.parse(dateTimeString);
    DateTime now = DateTime.now();
    DateTime yesterday = DateTime(now.year, now.month, now.day - 1);

    if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day) {
      // It's today
      return 'Today ${DateFormat('h:mm a').format(dateTime)}';
    } else if (dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day) {
      // It's yesterday
      return 'Yesterday ${DateFormat('h:mm a').format(dateTime)}';
    } else {
      // It's neither today nor yesterday
      return DateFormat('dd MMM, h:mm a').format(dateTime);
    }
  }

  Widget getDateDifferenceText(DateTime dateToCheck) {
    DateTime now = DateTime.now();
    DateTime yesterday = now.subtract(const Duration(days: 1));
    DateTime today = DateTime(now.year, now.month, now.day);

    // Formats for time and date
    String formattedTime =
        DateFormat('h:mm a').format(dateToCheck); // e.g. 10:00 PM
    String formattedDate = DateFormat('d MMM, h:mm a')
        .format(dateToCheck); // e.g. 4 July, 10:00 PM

    if (dateToCheck.year == today.year &&
        dateToCheck.month == today.month &&
        dateToCheck.day == today.day) {
      // If the date is today, show the time only
      return Text(
        formattedTime,
        style: normalText.copyWith(fontSize: 10),
      );
    } else if (dateToCheck.year == yesterday.year &&
        dateToCheck.month == yesterday.month &&
        dateToCheck.day == yesterday.day) {
      // If the date is yesterday, show 'Yesterday' + time
      return Text(
        'Yesterday, $formattedTime',
        style: normalText.copyWith(fontSize: 10),
      );
    } else {
      // For any other date, show the full date and time
      return Text(
        formattedDate,
        style: normalText.copyWith(fontSize: 10),
      );
    }
  }

  /// Fix and extract the "message" key from JSON
  String _getMessage(String? message) {
    if (message == null) {
      return 'Tap here to start chat';
    }

    try {
      // Attempt to decode the message
      Map<String, dynamic> decoded = jsonDecode(message);
      return decoded['message'] ?? 'No message available';
    } catch (e) {
      // Try to fix common JSON issues
      String fixedMessage = message.trim();

      // Add missing closing brace if it's the likely issue
      if (!fixedMessage.endsWith('}')) {
        fixedMessage = '$fixedMessage}';
      }

      try {
        // Retry decoding after attempting to fix
        Map<String, dynamic> decoded = jsonDecode(fixedMessage);
        return decoded['message'] ?? 'No message available';
      } catch (e) {
        // Fallback if the JSON is still invalid
        return 'Error reading message';
      }
    }
  }

  List<Account> get accounts => ChatProvider.oneToOneModel.value.accounts!;
  Account? get account => accounts
      .firstWhereOrNull((account) => account.chatType == widget.chatType);
  String? get dialAskAmount =>
      ChatProvider.oneToOneModel.value.dialAskAmount.toString();

  // final ScrollController _controller = ScrollController();

  @override
  void initState() {
    print('chat type -------> ${widget.chatType}');

    loading(true);

    ChatProvider.getOneToOneBulk(
      context,
      widget.userProfile?.userId ?? "", // Handle null userId
      widget.isBusiness ?? false,
      widget.chatType ?? "", // Handle null chatType
    ).then((value) {
      // loading(false);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollController.jumpTo(scrollController.position.maxScrollExtent);
        if (scrollController.hasClients) {}
      });
      loading(false);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = UserProvider.userModel.value.userInfo;

    // loading(isReloadRequired);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarColor,
        centerTitle: true,
        titleSpacing: 0,
        title: widget.isGroup
            ? null
            : GestureDetector(
                onTap: () {
                  pushRoute(context, BusinessUserDetailsPage.routeName);
                },
                behavior: HitTestBehavior.translucent,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: CircleAvatar(
                        radius: 23,
                        child: MyImage(
                          widget.userProfile?.profileImage ??
                              "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userProfile?.firstName ?? "User",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Last Seen ${lastSeenFormatDateTime(widget.lastSeen!)}",
                            // : "Last Seen",
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
        actions: [
          IconButton(
            onPressed: () {
              CallProvider.callInitiate(
                callType: 'voice',
                context: context,
                from: currentUser!.id!,
                to: widget.userProfile!.userId!,
                message: "Voice call initiation",
                isPersonal: !widget.isBusiness,
                displayName:
                    "${widget.userProfile!.firstName} ${widget.userProfile!.lastName}",
              );
            },
            icon: SvgPicture.asset(
              AppAssets.call,
              height: 28,
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: () {
              CallProvider.callInitiate(
                callType: 'video',
                context: context,
                from: currentUser!.id!,
                to: widget.userProfile!.userId!,
                message: "Video call initiation",
                isPersonal: !widget.isBusiness,
                displayName:
                    "${widget.userProfile!.firstName} ${widget.userProfile!.lastName}",
              );
            },
            icon: const Icon(
              Icons.videocam,
              size: 35,
              color: primaryColor,
            ),
          ),
          // IconButton(
          //   onPressed: () {},
          //   icon: const Icon(
          //     Icons.more_vert_outlined,
          //     size: 35,
          //     color: primaryColor,
          //   ),
          // ),
          const SizedBox(width: 2),
          PopupMenuButton<String>(
            child: const Icon(
              Icons.more_vert_outlined,
              size: 35,
              color: primaryColor,
            ),
            itemBuilder: (BuildContext context) {
              return <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'view_profile',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('View Profile'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'media',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Media'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'search',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Search'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'mute_notifications',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Mute Notifications'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'report',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Report'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'block',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Block'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'clear_chat',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Clear chat'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'export_chat',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Export chat'),
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'add_shortcut',
                  height: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text('Add Shortcut'),
                  ),
                ),
              ];
            },
            onSelected: (String value) {
              // Handle the selected option
              switch (value) {
                case 'view_profile':
                  // Navigate to View Profile
                  pushRoute(context, ChatUserDetailsPage.routeName);
                  break;
                case 'media':
                  // Handle media-related functionality
                  print("Media selected");
                  break;
                case 'search':
                  // Trigger search function
                  print("Search selected");
                  break;
                case 'mute_notifications':
                  // Mute notifications for the chat
                  print("Mute Notifications selected");
                  break;
                case 'report':
                  // Report the user or chat
                  print("Report selected");
                  break;
                case 'block':
                  // Block the user
                  print("Block selected");
                  break;
                case 'clear_chat':
                  // Clear chat history
                  print("Clear chat selected");
                  break;
                case 'export_chat':
                  // Export the chat
                  print("Export chat selected");
                  break;
                case 'add_shortcut':
                  // Add a shortcut to the chat
                  print("Add Shortcut selected");
                  break;
                default:
                  print("Unknown option selected");
              }
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: BlurryScaffold(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Obx(
                () => loading.isFalse
                    ? Container(
                        margin: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: cardBG,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: accounts.isEmpty || account == null
                            ? const SizedBox()
                            : ListView.separated(
                                controller: scrollController,
                                itemCount: account!.messages!.length,
                                reverse: false,
                                itemBuilder: (c, index) {
                                  final chatData = account!;
                                  bool isMe = chatData.messages![index].from ==
                                      currentUser!.id;
                                  return ChatTile(
                                    isMe: isMe,
                                    formattedTime: getDateDifferenceText(
                                      chatData.messages![index].timestamp!,
                                    ),
                                    message: chatData
                                                .messages![index].message ==
                                            null
                                        ? ""
                                        : _getMessage(
                                            chatData.messages![index].message!),
                                    avatar:
                                        isMe ? currentUser.profileImage : null,
                                    isSeen:
                                        chatData.messages![index].seen ?? false,
                                    isDelivered:
                                        chatData.messages![index].delivered ??
                                            false,
                                  );
                                },
                                separatorBuilder: (c, i) =>
                                    const SizedBox(height: 16),
                                padding: const EdgeInsets.all(16),
                              ),
                      )
                    : const Center(child: CircularProgressIndicator()),
              ),
            ),
            Obx(() => SendMessageField(
                  loading: btnLoading.isTrue,
                  controller: messageController,
                  onSend: () async {
                    if (messageController.text.isNotEmpty) {
                      // btnLoading(true);
                      if (widget.isPaychat) {
                        btnLoading(false);
                        showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          builder: (context) {
                            return Container(
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height * 0.25,
                              child: Column(
                                children: [
                                  Text(
                                    'Confirmation',
                                    style: TextStyle(
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.022,
                                      fontWeight: FontWeight.w600,
                                      // color: Colors.redAccent,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    'You are sending \$$dialAskAmount to ${widget.userProfile?.firstName}',
                                    style: TextStyle(
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.020,
                                      fontWeight: FontWeight.normal,
                                      // color: Colors.redAccent,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 40,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.4,
                                        child: AppOutlinedButton(
                                          title: "Cancel",
                                          isCancel: true,
                                          onTap: () {
                                            Get.back();
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.4,
                                        child: AppOutlinedButton(
                                          onTap: () async {
                                            Get.back();
                                            btnLoading(true);

                                            await PaychatProvider()
                                                .createPaymentLink(
                                              context,
                                              widget.userProfile!.userId!,
                                              dialAskAmount!,
                                            )
                                                .then((value) {
                                              messageController.clear();
                                              btnLoading(false);
                                            });
                                          },
                                          title: "Proceed",
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );
                          },
                        );
                      } else {
                        // Immediately add the message to the chat UI for instant feedback
                        if (messageController.text.isNotEmpty) {
                          // Immediately add the message locally for a smooth UI experience
                          if (account != null) {
                            setState(() {
                              account!.messages!.add(
                                Message(
                                  message: jsonEncode({
                                    "message": messageController.text.toString()
                                  }),
                                  from: UserProvider
                                      .userModel.value.userInfo!.id!,
                                  to: widget.userProfile!.userId!,
                                  timestamp: DateTime.now(),
                                ),
                              );
                            });
                            // Clear the text input after adding the message to the chat
                            messageController.clear();
                            // Scroll to the bottom of the chat immediately after adding the message
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (scrollController.hasClients) {
                                scrollController.jumpTo(
                                    scrollController.position.maxScrollExtent);
                              }
                            });
                            String message = '';
                            // if (!account!.messages!.last.message
                            //     .toString()
                            //     .endsWith("}")) {
                            //   message =
                            //       account!.messages!.last.message.toString() +
                            //           '}';
                            // } else {
                            message =
                                account!.messages!.last.message.toString();
                            // }
                            // Send the message to the server
                            await ChatProvider.sendMessage(
                              context,
                              to: widget.userProfile!.userId!,
                              message: message, // Use the added message
                              chatType:
                                  widget.isBusiness ? 'business' : 'personal',
                            ).then((value) async {
                              // Once the message is sent, fetch updated chat messages
                              await ChatProvider.getOneToOneBulk(
                                context,
                                widget.userProfile!.userId!,
                                widget.isBusiness ?? false,
                                widget.chatType!,
                              );

                              // Ensure the chat scrolls to the most recent message after updating
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                if (scrollController.hasClients) {
                                  scrollController.jumpTo(scrollController
                                      .position.maxScrollExtent);
                                }
                              });
                            }).catchError((error) {
                              // Optionally handle errors (e.g., removing the message or showing an error state)
                              print("Failed to send message: $error");
                            });
                          } else {
                            btnLoading(true);
                            // Clear the text input after adding the message to the chat

                            // Scroll to the bottom of the chat immediately after adding the message
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (scrollController.hasClients) {
                                scrollController.jumpTo(
                                    scrollController.position.maxScrollExtent);
                              }
                            });

                            // Send the message to the server
                            await ChatProvider.sendMessage(
                              context,
                              to: widget.userProfile!.userId!,
                              message:
                                  "{\"message\":\"${messageController.text}\"", // Use the added message
                              chatType:
                                  widget.isBusiness ? 'business' : 'personal',
                            ).then((value) async {
                              btnLoading(false);
                              messageController.clear();

                              // Once the message is sent, fetch updated chat messages
                              await ChatProvider.getOneToOneBulk(
                                context,
                                widget.userProfile!.userId!,
                                widget.isBusiness ?? false,
                                widget.chatType!,
                              );

                              // Ensure the chat scrolls to the most recent message after updating
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                if (scrollController.hasClients) {
                                  scrollController.jumpTo(scrollController
                                      .position.maxScrollExtent);
                                }
                              });
                            }).catchError((error) {
                              // Optionally handle errors (e.g., removing the message or showing an error state)
                              print("Failed to send message: $error");
                            });
                          }
                        }
                      }
                    }
                  },
                )),
          ],
        ),
      ),
    );
  }
}
