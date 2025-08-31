import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_chat_bubble/chat_bubble.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pinksurfing/models/contact_list_model.dart';
import 'package:pinksurfing/provider/call_provider.dart';
import 'package:pinksurfing/provider/chat_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_userdetails.dart';
import 'package:pinksurfing/screens/Navigation/chat/video_call.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class ChatPage extends StatefulWidget {
  final Datum userProfile;
  final bool isGroup;
  final bool isBusiness;
  const ChatPage(
      {super.key,
      required this.userProfile,
      required this.isGroup,
      required this.isBusiness});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

enum Action { create, join }

String _getMessage(String message) {
  try {
    final Map<String, dynamic> decodedMessage = jsonDecode(message);
    return decodedMessage["message"];
  } catch (e) {
    // If there's an error, the message is a regular string.
    return message;
  }
}

void showChannelDialog(BuildContext context) {
  Action selectedAction = Action.create;
  String channelName = '';

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return AlertDialog(
            title: const Text('Create or Join a Channel'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                TextField(
                  onChanged: (value) {
                    channelName = value;
                  },
                  decoration: InputDecoration(
                    hintText: 'Enter channel name',
                    errorText: channelName.isEmpty
                        ? 'Channel name cannot be empty'
                        : null,
                  ),
                ),
                RadioListTile<Action>(
                  title: const Text('Create'),
                  value: Action.create,
                  groupValue: selectedAction,
                  onChanged: (Action? value) {
                    setState(() {
                      selectedAction = value!;
                    });
                  },
                ),
                RadioListTile<Action>(
                  title: const Text('Join'),
                  value: Action.join,
                  groupValue: selectedAction,
                  onChanged: (Action? value) {
                    setState(() {
                      selectedAction = value!;
                    });
                  },
                ),
              ],
            ),
            actions: <Widget>[
              ElevatedButton(
                onPressed: channelName.isEmpty
                    ? null
                    : () {
                        Navigator.of(context).pop();
                        // pushRoute(context, "/notification");
                        Navigator.pushNamed(
                          context,
                          VideoCall.routeName,
                          arguments: <String, dynamic>{
                            'channelName': channelName,
                            'action': selectedAction == Action.create
                                ? 'create'
                                : 'join',
                          },
                        );
                      },
                child: const Text('Submit'),
              ),
            ],
          );
        },
      );
    },
  );
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController messageController = TextEditingController();
  RxBool loading = false.obs;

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

    String formattedDate = DateFormat('d MMMM').format(dateToCheck);

    if (dateToCheck == today) {
      return Container(
        decoration: BoxDecoration(
            color: blackColor, borderRadius: BorderRadius.circular(7)),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: Text(
          'Today',
          style: normalText.copyWith(fontSize: 15),
        ),
      );
    } else if (dateToCheck == yesterday) {
      return Container(
        decoration: BoxDecoration(
            color: blackColor, borderRadius: BorderRadius.circular(7)),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: Text(
          'Yesterday',
          style: normalText.copyWith(fontSize: 15),
        ),
      );
    } else {
      return Container(
        decoration: BoxDecoration(
            color: blackColor, borderRadius: BorderRadius.circular(7)),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: Text(
          formattedDate,
          style: normalText.copyWith(fontSize: 15),
        ),
      );
    }
  }

  // final ScrollController _controller = ScrollController();

  @override
  void initState() {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _controller.animateTo(
    //     _controller.position.minScrollExtent,
    //     duration: const Duration(milliseconds: 500),
    //     curve: Curves.ease,
    //   );
    // });
    Future.delayed(Duration.zero, () async {
      loading(true);
      await ChatProvider.getOneToOneBulk(
              context, widget.userProfile.userId!, true, '')
          .then((value) => loading(false));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = UserProvider.userModel.value.userInfo;
    return BgScaffold(
      assetName: "assets/images/chat_background.webp",
      appBar: AppBar(
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.phone,
              color: Colors.pink,
              size: 25,
            ),
            onPressed: () {
              // Your code for audio call goes here
              // pushRoute(context, "/voice_call");
              // pushRoute(context, "/notification");
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.videocam,
              color: Colors.pink,
              size: 25,
            ),
            onPressed: () {
              // pushRoute(context, "/video_call");
              // showChannelDialog(context);
              // pushRoute(context, "/notification");
              CallProvider.callInitiate(
                  context: context,
                  from: currentUser!.id!,
                  to: widget.userProfile.userId!,
                  message: "Test call initiation",
                  isPersonal: false,
                  callType: 'video');
            },
          ),
        ],
        leading: InkWell(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: getImage(name: "img_chat_room_back", type: "2", scale: 4)),
        backgroundColor: appbarColor,
        title: GestureDetector(
          onTap: () {
            nextPageRoute(context, const ChatUserDetails());
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  // getImage(name: "img_message_send_back", type: "2", scale: 4),
                  widget.userProfile.profileImage != ""
                      ? CircleAvatar(
                          child: ClipOval(
                            child: Image.network(
                              widget.userProfile.profileImage!,
                              scale: 2,
                              height: 42,
                            ),
                          ),
                        )
                      : getImage(
                          name: "ic_dummy_user",
                          type: "2",
                          height: 35,
                        ),
                ],
              ),
              0.7.w10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.userProfile.firstName ?? "User",
                      style: appbarHeading.copyWith(fontSize: 14)),
                  // 0.5.h10,
                  Text(
                    "Last Seen ${lastSeenFormatDateTime(widget.userProfile.lastSeen!)}",
                    style: normalText.copyWith(fontSize: 10),
                  )
                ],
              ),
            ],
          ),
        ),
        // actions:[getImage(name: "name", type: "2")],
      ),
      body: Obx(
        () => loading.isFalse
            ? Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount:
                          ChatProvider.oneToOneModel.value.accounts!.isNotEmpty
                              ? ChatProvider.oneToOneModel.value.accounts![0]
                                  .messages!.length
                              : 0,
                      // reverse: true,
                      itemBuilder: (_, index) {
                        final chatData =
                            ChatProvider.oneToOneModel.value.accounts![0];
                        return Row(
                          mainAxisAlignment:
                              chatData.messages![index].from == currentUser!.id
                                  ? MainAxisAlignment.end
                                  : MainAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment:
                                  chatData.messages![index].from ==
                                          currentUser.id
                                      ? CrossAxisAlignment.end
                                      : CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (index >= 1 &&
                                    chatData.messages![index].timestamp!.day !=
                                        chatData
                                            .messages![index].timestamp!.day)
                                  Container(
                                      alignment: Alignment.center,
                                      width: wd,
                                      child: getDateDifferenceText(chatData
                                          .messages![index].timestamp!)),
                                if (chatData.messages![index].message != null)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: ChatBubble(
                                      clipper: ChatBubbleClipper5(
                                        secondRadius: 1,
                                        radius: 5,
                                        type: chatData.messages![index].from ==
                                                currentUser.id
                                            ? BubbleType.sendBubble
                                            : BubbleType.receiverBubble,
                                      ),
                                      backGroundColor:
                                          chatData.messages![index].from ==
                                                  currentUser.id
                                              ? const Color(0xFF45494c)
                                                  .withOpacity(0.8)
                                              : const Color(0xFF0f0e13),
                                      margin: const EdgeInsets.only(
                                          top: 10, bottom: 10, right: 10),
                                      child: Container(
                                        constraints: BoxConstraints(
                                          maxWidth: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.7,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              // message["message"],
                                              // chatData.messages![index].message!,
                                              jsonDecode(chatData
                                                  .messages![index]
                                                  .message!)['message'],
                                              style: const TextStyle(
                                                  color: whiteColor),
                                            ),
                                            0.5.h10,
                                            Text(
                                              DateFormat("hh:mm a").format(
                                                  chatData.messages![index]
                                                      .timestamp!),
                                              style: normalText.copyWith(
                                                  fontSize: 10),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  1.h10,
                  messageBar(onSend: () async {
                    if (messageController.text.isNotEmpty) {
                      await ChatProvider.sendMessage(context,
                              to: widget.userProfile.userId!,
                              message: messageController.text,
                              chatType:
                                  widget.isBusiness ? 'business' : 'personal')
                          .then((value) async {
                        // ChatProvider.oneToOneModel.value.accounts!.add(Account(
                        //   from: currentUser.id,
                        //   to: widget.userProfile.id,
                        //   messages: [Message(message: messageController.text)],
                        //   createdAt: DateTime.now(),
                        // ));
                        await ChatProvider.getOneToOneBulk(
                            context, widget.userProfile.userId!, true, '');
                      });
                      messageController.clear();
                    }
                  }),
                  1.h10,
                ],
              )
            : const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget messageBar({Function()? onSend}) {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: Row(
        children: [
          Flexible(
            child: Container(
              margin: const EdgeInsets.all(3),
              padding: EdgeInsets.only(
                  right: (messageController.text.isEmpty) ? 15 : 5),
              decoration: BoxDecoration(
                color: const Color(0xFF202229),
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: TextField(
                      style: const TextStyle(color: whiteColor),
                      onChanged: (value) {
                        setState(() {});
                      },
                      controller: messageController,
                      maxLines: null,
                      decoration: InputDecoration(
                        prefixIcon: Container(
                          height: 25,
                          width: 25,
                          alignment: Alignment.center,
                          child: const Text(
                            "🙂",
                            style: TextStyle(fontSize: 20),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        border: InputBorder.none,
                        hintText: "Enter message",
                        hintStyle: const TextStyle(
                            color: whiteColor, fontWeight: FontWeight.w300),
                      ),
                    ),
                  ),
                  if (messageController.text.isEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(20),
                          splashColor: Colors.blue,
                          child: getImage(
                            name: "ic_chat_menu_camera",
                            type: "2",
                            scale: 3,
                          ),
                        ),
                        1.w10,
                        InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(20),
                          child: getImage(
                            name: "ic_chat_menu_attachment",
                            type: "2",
                            scale: 2.3,
                          ),
                        ),
                      ],
                    ),
                  if (messageController.text.isNotEmpty)
                    IconButton(
                      onPressed: onSend,
                      icon: const Icon(
                        Icons.send,
                        color: Color(0xFFEB0CF4),
                      ),
                    ),
                ],
              ),
            ),
          ),
          0.5.w10,
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(20),
            child: getImage(name: "ic_chat_menu_mic", type: "2", scale: 3),
          ),
        ],
      ),
    );
  }
}
