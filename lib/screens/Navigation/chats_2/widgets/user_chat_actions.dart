import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

///
/// Created by Auro on 14/07/24
///

class UserChatActions extends StatelessWidget {
  const UserChatActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ChatActionIcon(type: 1),
        SizedBox(width: 12),
        ChatActionIcon(type: 2),
        SizedBox(width: 12),
        ChatActionIcon(type: 3),
        SizedBox(width: 12),
        ChatActionIcon(type: 4),
      ],
    );
  }
}

class ChatActionIcon extends StatelessWidget {
  final int type;

  const ChatActionIcon({super.key, this.type = 1});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: const GradientBoxBorder(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF933FFF),
                  Color(0xFFB882FF),
                ],
                stops: [0.555, 1.0],
              ),
              width: 1,
            ),
          ),
          child: Icon(
            type == 1 ? Icons.call : Icons.videocam,
          ),
        ),
        SizedBox(height: 12),
        Text(
          type == 1
              ? "Audio"
              : type == 2
                  ? "Video"
                  : type == 3
                      ? "Pay"
                      : "Search",
        )
      ],
    );
  }
}
