import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/constants/color_const.dart';

///
/// Created by Auro on 07/07/24
///

class ProfileTile extends StatelessWidget {
  final String? title;
  final String? asset;
  final String? errorMessage;
  final VoidCallback? onTap;

  const ProfileTile({
    super.key,
    this.title,
    this.onTap,
    this.asset,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: const Color(0xFF1B1A26),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 10, 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  "$title",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (errorMessage != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    "$errorMessage",
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ),
              asset != null
                  ? Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: SvgPicture.asset(
                        asset!,
                        height: 28,
                      ),
                    )
                  : const Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileExpandableTile extends StatelessWidget {
  final Widget collapsedWidget;
  final Widget? expandedWidget;
  final Widget? headingWidget;
  final bool? tapBodyToExpand;

  const ProfileExpandableTile(
      {super.key,
      this.expandedWidget,
      this.collapsedWidget = const SizedBox(),
      this.headingWidget,
      this.tapBodyToExpand = false});

  @override
  Widget build(BuildContext context) {
    return ExpandableNotifier(
      child: Card(
        margin: EdgeInsets.zero,
        color: const Color(0xFF1B1A26),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: <Widget>[
            ScrollOnExpand(
              scrollOnExpand: true,
              scrollOnCollapse: false,
              child: ExpandablePanel(
                theme: ExpandableThemeData(
                  alignment: Alignment.center,
                  iconColor: whiteColor,
                  iconSize: 30,
                  tapBodyToExpand: tapBodyToExpand,
                  headerAlignment: ExpandablePanelHeaderAlignment.center,
                  tapBodyToCollapse: tapBodyToExpand,
                  hasIcon: true,
                ),
                header: headingWidget,
                collapsed: collapsedWidget,
                expanded: Column(
                  children: [
                    collapsedWidget,
                    // 1.h10,
                    if (expandedWidget != null) expandedWidget!,
                  ],
                ),
                builder: (_, collapsed, expanded) {
                  return Expandable(
                    collapsed: collapsed,
                    expanded: expanded,
                    theme: ExpandableThemeData(
                      crossFadePoint: 0,
                      tapBodyToCollapse: tapBodyToExpand,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
