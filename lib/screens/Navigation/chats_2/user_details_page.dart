import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/widgets/chat_user_sliver.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/widgets/profile_create_group_tile.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

///
/// Created by Auro on 14/07/24
///

class ChatUserDetailsPage extends StatefulWidget {
  static const routeName = "/chat-user-details";

  const ChatUserDetailsPage({super.key});

  @override
  State<ChatUserDetailsPage> createState() => _ChatUserDetailsPageState();
}

class _ChatUserDetailsPageState extends State<ChatUserDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurryScaffold(
        child: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              delegate: ChatUserSliverAppBar(expandedHeight: 480),
              pinned: true,
            ),
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  const SizedBox(height: 20),
                  Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    clipBehavior: Clip.antiAlias,
                    color: cardBG,
                    child: Column(
                      children: [
                        ListTile(
                          onTap: () {},
                          leading: const Icon(
                            Icons.photo_size_select_actual_outlined,
                            color: Colors.grey,
                          ),
                          title: const Text(
                            "Media",
                            style: TextStyle(),
                          ),
                        ),
                        ListTile(
                          onTap: () {},
                          leading: const Icon(
                            Icons.notifications_none_outlined,
                            color: Colors.grey,
                          ),
                          title: const Text(
                            "Notifications",
                            style: TextStyle(),
                          ),
                        ),
                        ListTile(
                          onTap: () {},
                          leading: const Icon(
                            Icons.visibility_outlined,
                            color: Colors.grey,
                          ),
                          title: const Text(
                            "Media visibility",
                            style: TextStyle(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const ProfileCreateGroupTile(),
                  const SizedBox(height: 20),
                  Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    clipBehavior: Clip.antiAlias,
                    color: cardBG,
                    child: ListTile(
                      onTap: () {},
                      leading: const Icon(
                        Icons.block_flipped,
                        color: Color(0xffFF0000),
                      ),
                      title: const Text(
                        "Block Sailesh Dash",
                        style: TextStyle(
                          color: Color(0xffFF0000),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
