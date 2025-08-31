import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:pinksurfing/models/contact_list_model.dart';
import 'package:pinksurfing/screens/Navigation/chat/widgets/conversation_tile.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/personal_chats_page.dart';
import 'package:pinksurfing/utils/global.dart';

///
/// Created by Auro on 18/07/24
///

class HomeContactsList extends StatelessWidget {
  final List<Datum> chats;
  final bool isBusiness;

  const HomeContactsList({
    super.key,
    required this.chats,
    this.isBusiness = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 75),
      separatorBuilder: (c, i) => const SizedBox(height: 16),
      itemBuilder: (c, i) => ConversationTile(
        name: "${chats[i].firstName} ${chats[i].lastName}",
        avatar: "${chats[i].profileImage}",
        lastMessage: _getLastMessage(chats[i].lastMessage),
        onTap: () {
          nextPageRoute(
            context,
            PersonalChatsPage(
              userProfile: chats[i],
              chatType: isBusiness ? 'business' : 'personal',
              isBusiness: isBusiness,
              lastSeen: chats[i].lastSeen,
            ),
          );
        },
      ),
      itemCount: chats.length,
    );
  }

  /// Fix and extract the "message" key from JSON
  String _getLastMessage(String? lastMessage) {
    if (lastMessage == null) {
      return 'Tap here to start chat';
    }

    try {
      // Attempt to decode the message
      Map<String, dynamic> decoded = jsonDecode(lastMessage);
      return decoded['message'] ?? 'No message available';
    } catch (e) {
      // Try to fix common JSON issues
      String fixedMessage = lastMessage.trim();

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
}
