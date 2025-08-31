import 'package:flutter/material.dart';
import 'package:get/get.dart';

///
/// Created by Auro on 17/01/23 at 2:17 PM
///

class ChatUserSliverDelegate extends SliverPersistentHeaderDelegate {
  final double expandedHeight;
  final bool hideTitleWhenExpanded;

  ChatUserSliverDelegate({
    required this.expandedHeight,
    this.hideTitleWhenExpanded = true,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final appBarSize = expandedHeight - shrinkOffset;
    final cardTopPosition = expandedHeight / 3 - shrinkOffset;
    final proportion = 2 - (expandedHeight / appBarSize);
    final percent = proportion < 0 || proportion > 1 ? 0.0 : proportion;
    final theme = Theme.of(context);

    return InkWell(
      // onTap: () => Get.to(() => ViewPhotoPage(user.avatar)),
      child: Hero(
        tag: 'photo',
        child: Container(
          height: expandedHeight,
          color: theme.primaryColor,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: CircleAvatar(
                  radius: 23,
                  child: Image.network(
                    "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  )),
                  child: Opacity(
                    opacity: percent,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Sailesh Dash",
                          maxLines: 1,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w600),
                        ),
                        Text(
                          "Online",
                          maxLines: 1,
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                child: SafeArea(
                  child: Material(
                    color: Colors.transparent,
                    child: BackButton(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 54,
                left: 54,
                top: 8,
                child: Opacity(
                  opacity: 1 - percent,
                  child: SafeArea(
                    child: Text(
                      "Sailesh Dash",
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: SafeArea(
                  child: Material(
                    color: Colors.transparent,
                    child: PopupMenuButton(
                      icon: Icon(Icons.more_vert, color: Colors.white),
                      offset: Offset(-22, 40),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(12),
                        topRight: Radius.circular(0),
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      )),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          child: Text('Report'),
                          value: 0,
                        ),
                        PopupMenuItem(
                          textStyle: TextStyle(
                            fontSize: 16,
                            color: Colors.red,
                          ),
                          child: Text('Block'),
                          value: 1,
                        ),
                      ],
                      onSelected: (i) {
                        if (i == 1) {
                        } else if (i == 0) {}
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  double get maxExtent => expandedHeight;

  @override
  double get minExtent => kToolbarHeight + Get.mediaQuery.viewPadding.top;

  @override
  bool shouldRebuild(ChatUserSliverDelegate oldDelegate) => true;
}
