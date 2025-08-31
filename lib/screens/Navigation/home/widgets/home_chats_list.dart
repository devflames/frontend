import 'package:flutter/material.dart';
import 'package:pinksurfing/models/all_chat_model.dart';
import 'package:pinksurfing/screens/Navigation/chat/widgets/conversation_tile.dart';

///
/// Created by Auro on 18/07/24
///

class HomeChatsList extends StatelessWidget {
  final List<GroupInfo> chats;
  final bool isBusiness;

  const HomeChatsList(
      {super.key, required this.chats, this.isBusiness = false});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      separatorBuilder: (c, i) => const SizedBox(height: 16),
      itemBuilder: (c, i) => ConversationTile(
        lastMessage: 'Tap here to view group',
        // contact: ,
        onTap: () {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (_) => GroupChatPage(
          //       isBusiness: isBusiness,
          //       chatType: isBusiness ? 'business' : 'personal',
          //       isGroup: true,
          //     ),
          //   ),
          // );
        },
        name: "${chats[i].groupName}",
        avatar: "${chats[i].groupImage}",
      ),
      itemCount: chats.length,
    );
  }
}
