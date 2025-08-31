import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pinksurfing/utils/widgets/cached_image.dart';

///
/// Created by Auro on 14/07/24
///

class ChatTile extends StatelessWidget {
  final bool isMe;
  final String? message;
  final String? avatar;
  final Widget? formattedTime;
  final bool isSeen;
  final bool isDelivered;

  const ChatTile({
    super.key,
    this.isMe = false,
    this.avatar,
    this.message,
    this.formattedTime,
    this.isSeen = false,
    this.isDelivered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isMe) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: CircleAvatar(
              radius: 23,
              child: MyImage(
                avatar ??
                    "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: isMe ? Colors.white.withOpacity(0.6) : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(8),
                    topRight: const Radius.circular(8),
                    bottomRight: isMe
                        ? const Radius.circular(0)
                        : const Radius.circular(8),
                    bottomLeft: isMe
                        ? const Radius.circular(8)
                        : const Radius.circular(0),
                  ),
                  // border: Border.all(color: const Color(0xffFF7931)),
                ),
                child: Text(
                  message ?? "Hello",
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              isMe
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        formattedTime ??
                            const Text(
                              "10:30 pm",
                              style: TextStyle(
                                fontSize: 10,
                              ),
                            ),
                        const SizedBox(
                          width: 4,
                        ),
                        HugeIcon(
                          icon: isDelivered || isSeen
                              ? HugeIcons.strokeRoundedTickDouble01
                              : HugeIcons.strokeRoundedTick01,
                          color: isSeen ? Color(0xff00B8FF) : Colors.grey,
                          size: 18,
                        ),
                      ],
                    )
                  : formattedTime ??
                      const Text(
                        "10:30 pm",
                        style: TextStyle(
                          fontSize: 10,
                        ),
                      ),
            ],
          ),
        ),
        if (isMe) ...[
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: CircleAvatar(
              radius: 23,
              child: MyImage(
                avatar ??
                    "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
