import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/widgets/user_chat_actions.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 14/07/24
///

class ChatUserSliverAppBar extends SliverPersistentHeaderDelegate {
  final double? expandedHeight;

  ChatUserSliverAppBar({this.expandedHeight = 200});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    double width = MediaQuery.sizeOf(context).width;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          left: 0,
          top: 0,
          right: 0,
          height: 100,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.black,
              gradient: LinearGradient(
                colors: [
                  Colors.black,
                  Colors.black,
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        Positioned(
          left: 20,
          top: 53,
          right: 20,
          bottom: 0,
          child: Opacity(
            opacity: (1 - shrinkOffset / expandedHeight!),
            child: Container(
              decoration: BoxDecoration(
                  color: cardBG, borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        // Positioned(
        //   // height: 53,
        //   left: 0,
        //   right: 0,
        //   child: AnimatedOpacity(
        //     duration: const Duration(milliseconds: 100),
        //     opacity: shrinkOffset / expandedHeight!,
        //     child: AppBar(
        //       backgroundColor: primaryColor,
        //       centerTitle: true,
        //       title: const Text(
        //         "Profile",
        //         style: TextStyle(
        //           fontSize: 22,
        //           fontWeight: FontWeight.w500,
        //         ),
        //       ),
        //       actions: [
        //         IconButton(
        //           onPressed: () {},
        //           icon: SvgPicture.asset(
        //             AppAssets.edit,
        //             height: 26,
        //           ),
        //         ),
        //         const SizedBox(width: 12),
        //       ],
        //     ),
        //   ),
        // ),
        Positioned(
          // height: 53,
          left: 20,
          right: 20,
          top: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: ClipRRect(
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(12),
                child: AppBar(
                  backgroundColor: shrinkOffset / expandedHeight! > 0.6
                      ? primaryColor
                      : Colors.transparent,
                  centerTitle: true,
                  toolbarHeight: 55,
                  actions: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.more_vert,
                        size: 26,
                        color: shrinkOffset / expandedHeight! > 0.6
                            ? Colors.white
                            : primaryColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: shrinkOffset + expandedHeight! * 0.25,
          left: 0,
          right: 0,
          child: Opacity(
            opacity: (1 - shrinkOffset / expandedHeight!),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: CircleAvatar(
                    radius: 60,
                    child: Image.network(
                      "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Shailesh Dash",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                const Text("9827645367"),
                const SizedBox(height: 2),
                const Text("Shailesh Dash"),
                const SizedBox(height: 30),
                const UserChatActions(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  double get maxExtent => expandedHeight ?? 200;

  @override
  double get minExtent => 120;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}
