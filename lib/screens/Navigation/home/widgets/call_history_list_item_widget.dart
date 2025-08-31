import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import 'package:pinksurfing/models/call_history_model.dart';
import 'package:pinksurfing/provider/call_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';

class CallHistoryListItemWidget extends StatefulWidget {
  final CallHistoryModel callHistory;
  final bool isReceiver;
  const CallHistoryListItemWidget(
      {super.key, required this.callHistory, required this.isReceiver});

  @override
  State<CallHistoryListItemWidget> createState() =>
      _CallHistoryListItemWidgetState();
}

class _CallHistoryListItemWidgetState extends State<CallHistoryListItemWidget> {
  String formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (dateTime.isAfter(today)) {
      return "Today, ${DateFormat.jm().format(dateTime)}";
    } else if (dateTime.isAfter(yesterday)) {
      return "Yesterday, ${DateFormat.jm().format(dateTime)}";
    } else {
      return "${DateFormat('MMM d').format(dateTime)}, ${DateFormat.jm().format(dateTime)}";
    }
  }

  String imageUrl = '';
  bool isMissedCall = false;

  @override
  Widget build(BuildContext context) {
    imageUrl = widget.isReceiver
        ? widget.callHistory.makerImage.toString()
        : widget.callHistory.receiverImage.toString();
    if (widget.callHistory.callAcceptTime == null ||
        widget.callHistory.duration == 0) {
      setState(() {
        isMissedCall = true;
      });
    }
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      margin: EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              imageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: imageUrl,
                      placeholder: (context, url) => const Center(
                        child:
                            CircularProgressIndicator(), // Loader while the image is loading
                      ),
                      errorWidget: (context, url, error) => const Center(
                        child: Icon(
                          Icons.error, // Placeholder or error icon
                          color: Colors.red,
                        ),
                      ),
                      fit: BoxFit.cover, // Adjust the image fit as necessary
                    )
                  : Center(
                      child: Container(
                        width: 50, // Adjust size as necessary
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blueGrey.withOpacity(
                              0.2), // Color for the circle when image is not available
                        ),
                      ),
                    ),
              const SizedBox(
                width: 12,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      widget.isReceiver
                          ? HugeIcon(
                              icon: HugeIcons.strokeRoundedCallIncoming04,
                              color: isMissedCall ? Colors.red : Colors.green)
                          : HugeIcon(
                              icon: HugeIcons.strokeRoundedCallOutgoing04,
                              color: isMissedCall ? Colors.red : Colors.green),
                      const SizedBox(
                        width: 8,
                      ),
                      Text(
                        widget.isReceiver
                            ? widget.callHistory.makerName.toString()
                            : widget.callHistory.receiverName.toString(),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatDateTime(DateTime.parse(isMissedCall
                            ? widget.callHistory.callMakeTime.toString()
                            : widget.callHistory.callAcceptTime.toString())),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Text(
                        widget.callHistory.duration.toString() + ' mins',
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          InkWell(
            onTap: () {
              CallProvider.callInitiate(
                context: context,
                from: UserProvider.userModel.value.userInfo!.id.toString(),
                to: widget.isReceiver
                    ? widget.callHistory.from.toString()
                    : widget.callHistory.to.toString(),
                message:
                    "Incoming ${widget.callHistory.callMode.toString()} call",
                isPersonal:
                    widget.callHistory.chatType.toString().toLowerCase() ==
                        'personal',
                callType: widget.callHistory.callMode.toString(),
                displayName: widget.isReceiver
                    ? widget.callHistory.makerName.toString()
                    : widget.callHistory.receiverName.toString(),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: HugeIcon(
                icon: widget.callHistory.callMode.toString() == 'voice'
                    ? HugeIcons.strokeRoundedCall02
                    : HugeIcons.strokeRoundedVideo02,
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}
