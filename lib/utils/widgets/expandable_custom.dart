import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';

const loremIpsum =
    "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.";

class CustomExpandable extends StatefulWidget {
  final Widget collapedWidget;
  final Widget expandedWidget;
  final Widget? headingWidget;
  final bool? tapBodyToExpand;

  const CustomExpandable(
      {super.key,
      required this.expandedWidget,
      required this.collapedWidget,
      this.headingWidget,
      this.tapBodyToExpand = false});

  @override
  State<CustomExpandable> createState() => _CustomExpandableState();
}

class _CustomExpandableState extends State<CustomExpandable> {
  @override
  Widget build(BuildContext context) {
    return ExpandableNotifier(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Card(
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
                    tapBodyToExpand: widget.tapBodyToExpand,
                    headerAlignment: ExpandablePanelHeaderAlignment.center,
                    tapBodyToCollapse: widget.tapBodyToExpand,
                    hasIcon: true,
                  ),
                  header: widget.headingWidget,
                  collapsed: widget.collapedWidget,
                  expanded: Column(
                    children: [widget.collapedWidget, 1.h10, widget.expandedWidget],
                  ),
                  builder: (_, collapsed, expanded) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                      child: Expandable(
                        collapsed: collapsed,
                        expanded: expanded,
                        theme: ExpandableThemeData(crossFadePoint: 0, tapBodyToCollapse: widget.tapBodyToExpand),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
