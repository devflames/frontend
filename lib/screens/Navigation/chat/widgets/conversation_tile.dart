import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/personal_chats_page.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/cached_image.dart';

///
/// Created by Auro on 06/07/24
///

class ConversationTile extends StatelessWidget {
  final String? name;
  final String? avatar;
  final String? lastMessage;
  final VoidCallback? onTap;
  // final bool isRead;

  const ConversationTile({
    super.key,
    this.avatar,
    this.name,
    this.onTap,
    this.lastMessage,
    // this.isRead = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ??
          () {
            pushRoute(
              context,
              PersonalChatsPage.routeName,
            );
          },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xff69696A),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CircleAvatar(
              child: MyImage(avatar ??
                  "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name ?? "Shailesh Dash",
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  Row(
                    children: [
                      lastMessage != 'Tap here to start chat' &&
                              lastMessage != 'Tap here to view group'
                          ? Row(
                              children: [
                                HugeIcon(
                                  icon: HugeIcons.strokeRoundedTickDouble01,
                                  color: Color(0xff00B8FF),
                                ),
                                const SizedBox(width: 6),
                              ],
                            )
                          : SizedBox(),
                      Expanded(
                        child: Text(
                          lastMessage ?? "Hello world",
                          style: const TextStyle(
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            lastMessage != 'Tap here to start chat' &&
                    lastMessage != 'Tap here to view group'
                ? const Text(
                    "1.12 AM",
                    style: TextStyle(
                      color: Color(0xff00B8FF),
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : SizedBox()
          ],
        ),
      ),
    );
  }
}
