// import 'dart:developer';

// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:flutter/material.dart';
// import 'package:pinksurfing/provider/call_provider.dart';
// import 'package:pinksurfing/screens/Navigation/agora/incoming_call_screen.dart';

// import '../main.dart';

// class NotificationController {
//   /// Use this method to detect when a new notification or a schedule is created
//   @pragma("vm:entry-point")
//   static Future<void> onNotificationCreatedMethod(
//       ReceivedNotification receivedNotification) async {
//     // Your code goes here
//   }

//   /// Use this method to detect every time that a new notification is displayed
//   @pragma("vm:entry-point")
//   static Future<void> onNotificationDisplayedMethod(
//       ReceivedNotification receivedNotification) async {
//     final data = receivedNotification.body.toString();
//     log("data :: $data");
//     // Your code goes here
//   }

//   /// Use this method to detect if the user dismissed a notification
//   @pragma("vm:entry-point")
//   static Future<void> onDismissActionReceivedMethod(
//       ReceivedAction receivedAction) async {
//     // Your code goes here
//   }

//   /// Use this method to detect when the user taps on a notification or action button
//   @pragma("vm:entry-point")
//   static Future<void> onActionReceivedMethod(
//       ReceivedAction receivedAction) async {
//     Map<String, String?>? payload = receivedAction.payload;
//     print("payloadddddD: $payload");
//     String? channelName = payload?['channel'];
//     String? callType = payload?['notification_type'].toString();
//     String? displayName = payload?['title'].toString();
//     if (receivedAction.buttonKeyPressed == 'ACCEPT') {
//       print('Notification Accepted');

//       if (channelName != null) {
//         CallProvider.videoCallAccept(
//             context: navigatorKey.currentContext!,
//             channelName: channelName,
//             callType: callType!,
//             displayName: displayName!);
//       }
//     } else if (receivedAction.buttonKeyPressed == 'DECLINE') {
//       print('Notification Declined');
//     } else if (receivedAction.payload!['message']!.contains('call')) {
//       print('recieved action: ${receivedAction.payload!['message']}');
//       showDialog(
//           context: navigatorKey.currentContext!,
//           builder: (context) => IncomingCallScreen(
//                 payload: payload!,
//               ));
//     } else {
//       print('clicked on notif');
//     }
//   }
// }
