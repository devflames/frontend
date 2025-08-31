// import 'dart:developer';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// AndroidNotificationChannel channel = const AndroidNotificationChannel(
//   'Notificatio1', // id
//   'Notificatio1', // title
//   importance: Importance.max,
//   enableLights: true,
//   playSound: true,
// );

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// class FirebaseMessageApi {
//   /// Initialization
//   static Future<void> initialize() async {
//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);

//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//     log('True');
//   }

//   /// Handle received messages
//   static void handleMessage([BuildContext? context]) {
//     // static void handleMessage() {

//     FirebaseMessaging.instance
//         .getInitialMessage()
//         .then((RemoteMessage? message) async {
//       if (message?.data != null) {
//         // String token = message!.data['agora_token'].toString();
//         // String channelId = message.data['channel_id'].toString();
//         // String callerId = message.data['caller_id'].toString();
//         // customPrint("onMessageOpenedApp Payload :: $payload");
//         log("data :: ${message!.data}");
//         // log("onMessageOpenedApp channelid :: $channelId");
//         // await receiveCall(channelId, callerId);
//       }
//     });

//     FirebaseMessaging.onMessage.listen(
//       (RemoteMessage message) async {
//         RemoteNotification? notification = message.notification;
//         AndroidNotification? android = message.notification?.android;

//         if (notification != null &&
//             android != null &&
//             message.data["channel_id"] != null) {
//           // String payload = message.data['payload'] ?? "";
//           // String token = message.data['agora_token'] ?? "";
//           // String channelId = message.data['channel_id'] ?? "";
//           // String callerId = message.data['caller_id'].toString();
//           // log("Notification Payload onMessage :: $payload");
//           // await receiveCall(channelId, callerId,
//           //     notification.title.toString().toLowerCase().contains("random"));

//           flutterLocalNotificationsPlugin.show(
//             notification.hashCode,
//             notification.title,
//             notification.body,
//             NotificationDetails(
//               android: AndroidNotificationDetails(
//                 channel.id,
//                 channel.name,
//                 importance: Importance.max,
//                 enableLights: true,
//                 playSound: true,
//                 icon: '@mipmap/ic_launcher',
//               ),
//             ),
//             payload:
//                 'custom_route', // Set a payload to identify the notification action
//           );
//         }
//       },
//     );

//     FirebaseMessaging.onMessageOpenedApp.listen(
//       (RemoteMessage message) async {
//         RemoteNotification? notification = message.notification;
//         AndroidNotification? android = message.notification?.android;
//         if (notification != null && android != null) {
//           log("data :: ${message.data}");
//           // String channelId = message.data['channel_id'].toString();
//           // String callerId = message.data['caller_id'].toString();
//           // customPrint("onMessageOpenedApp Payload :: $payload");
//           // customPrint("onMessageOpenedApp token :: $token");
//           // customPrint("onMessageOpenedApp channelid :: $channelId");
//           // customPrint("onMessageOpenedApp callerId :: $callerId");
//           // showSnackbar(
//           //     context,
//           //     "onMessageOpenedApp token :: $token || onMessageOpenedApp channelid :: $channelId",
//           //     colorSuccess);
//           // token = AgoraApi().getToken(channelId, 10);
//           // await receiveCall(channelId, callerId,
//           //     notification.title.toString().toLowerCase().contains("random"));

//           flutterLocalNotificationsPlugin.show(
//             notification.hashCode,
//             notification.title,
//             notification.body,
//             NotificationDetails(
//               android: AndroidNotificationDetails(
//                 channel.id,
//                 channel.name,
//                 importance: Importance.max,
//                 enableLights: true,
//                 playSound: true,
//                 icon: '@mipmap/ic_launcher',
//               ),
//             ),
//           );
//         }
//       },
//     );
//     log('True 2');
//   }

// // import 'dart:developer';

// // import 'package:firebase_messaging/firebase_messaging.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// // import 'package:get/get.dart';
// // import 'package:nexus/Api/incoming_call.dart';

// // import '../globalVariable.dart';

// // AndroidNotificationChannel channel = const AndroidNotificationChannel(
// //   'Notification5', // id
// //   'Notification5', // title
// //   importance: Importance.max,
// //   enableLights: true,
// //   playSound: true,
// // );

// // final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
// //     FlutterLocalNotificationsPlugin();

// // class FirebaseMessageApi {
// //   /// Initialization
// //   static Future<void> initialize() async {
// //     await flutterLocalNotificationsPlugin
// //         .resolvePlatformSpecificImplementation<
// //             AndroidFlutterLocalNotificationsPlugin>()
// //         ?.createNotificationChannel(channel);

// //     await FirebaseMessaging.instance
// //         .setForegroundNotificationPresentationOptions(
// //       alert: true,
// //       badge: true,
// //       sound: true,
// //     );
// //     log('True');
// //   }

// //   /// Handle received messages
// //   static void handleMessage([BuildContext? context]) {
// //     // static void handleMessage() {

// //     FirebaseMessaging.instance
// //         .getInitialMessage()
// //         .then((RemoteMessage? message) {
// //       if (message?.data != null) {
// //         String token = message!.data['agora_token'].toString();
// //         String channelId = message.data['channel_id'].toString();
// //         // customPrint("onMessageOpenedApp Payload :: $payload");
// //         customPrint("onMessageOpenedApp token :: $token");
// //         customPrint("onMessageOpenedApp channelid :: $channelId");
// //         if (token.isNotEmpty && channelId.isNotEmpty) {
// //           Get.to(
// //               IncomingCallPage(
// //                 agoraToken: token,
// //                 channelId: channelId,
// //                 callerId: '',
// //               ),
// //               transition: Transition.rightToLeft);
// //         }
// //       }
// //     });

// //     FirebaseMessaging.onMessage.listen(
// //       (
// //         RemoteMessage message,
// //       ) async {
// //         RemoteNotification? notification = message.notification;
// //         AndroidNotification? android = message.notification?.android;

// //         if (notification != null && android != null) {
// //           // String payload = message.data['payload'] ?? "";
// //           String token = message.data['agora_token'] ?? "";
// //           String channelId = message.data['channel_id'] ?? "";
// //           // log("Notification Payload onMessage :: $payload");
// //           customPrint("Notification token :: $token");
// //           customPrint("Notification channelid :: $channelId");

// //           if (token.isNotEmpty && channelId.isNotEmpty) {
// //             Get.to(
// //                 IncomingCallPage(
// //                   agoraToken: token,
// //                   channelId: channelId,
// //                   callerId: '',
// //                 ),
// //                 transition: Transition.rightToLeft);
// //           }

// //           flutterLocalNotificationsPlugin.show(
// //             notification.hashCode,
// //             notification.title,
// //             notification.body,
// //             NotificationDetails(
// //               android: AndroidNotificationDetails(
// //                 channel.id,
// //                 channel.name,
// //                 importance: Importance.max,
// //                 enableLights: true,
// //                 playSound: true,
// //                 icon: '@mipmap/ic_launcher',
// //               ),
// //             ),
// //             payload:
// //                 'custom_route', // Set a payload to identify the notification action
// //           );
// //         }
// //       },
// //     );

// //     FirebaseMessaging.onMessageOpenedApp.listen(
// //       (RemoteMessage message) {
// //         RemoteNotification? notification = message.notification;
// //         AndroidNotification? android = message.notification?.android;
// //         if (notification != null && android != null) {
// //           // String payload = message.data['payload'];
// //           String token = message.data['agora_token'].toString();
// //           String channelId = message.data['channel_id'].toString();
// //           // customPrint("onMessageOpenedApp Payload :: $payload");
// //           customPrint("onMessageOpenedApp token :: $token");
// //           customPrint("onMessageOpenedApp channelid :: $channelId");

// //           if (token.isNotEmpty && channelId.isNotEmpty) {
// //             Get.to(
// //                 IncomingCallPage(
// //                   agoraToken: token,
// //                   channelId: channelId,
// //                   callerId: '',
// //                 ),
// //                 transition: Transition.rightToLeft);
// //           }

// //           flutterLocalNotificationsPlugin.show(
// //             notification.hashCode,
// //             notification.title,
// //             notification.body,
// //             NotificationDetails(
// //               android: AndroidNotificationDetails(
// //                 channel.id,
// //                 channel.name,
// //                 importance: Importance.max,
// //                 enableLights: true,
// //                 playSound: true,
// //                 icon: '@mipmap/ic_launcher',
// //               ),
// //             ),
// //           );
// //         }
// //       },
// //       onDone: () {},
// //     );
// //     log('True 2');
// //   }
// }
