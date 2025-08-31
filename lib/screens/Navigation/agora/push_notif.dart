// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:pinksurfing/provider/notif_helper.dart';

// class Notif extends StatefulWidget {
//   const Notif({super.key});

//   @override
//   State<Notif> createState() => _NotifState();
// }

// class _NotifState extends State<Notif> {
//   @override
//   void initState() {
//     AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
//       if (!isAllowed) {
//         AwesomeNotifications().requestPermissionToSendNotifications();
//       }
//     });
//     FirebaseMessaging.onMessage.listen(
//       (RemoteMessage message) {
//         String? title = message.notification?.title;
//         String? body = message.notification?.body;
//         AwesomeNotifications().createNotification(
//           content: NotificationContent(
//             id: 10,
//             channelKey: 'vc_channel',
//             title: title,
//             body: body,
//             category: NotificationCategory.Call,
//             wakeUpScreen: true,
//             fullScreenIntent: true,
//             autoDismissible: false,
//             displayOnForeground: true,
//             // criticalAlert: true,
//           ),
//           actionButtons: [
//             // Add action buttons
//             NotificationActionButton(
//               color: Colors.green,
//               key: 'ACCEPT',
//               label: 'ACCEPT',
//             ),
//             NotificationActionButton(
//               color: Colors.red,
//               key: 'DECLINE',
//               label: 'DECLINE',
//             )
//           ],
//         );
//       },
//     );
//     super.initState();
//     AwesomeNotifications().setListeners(
//         onActionReceivedMethod: (ReceivedAction receivedAction) {
//       NotificationController.onActionReceivedMethod(receivedAction);
//       return Future<void>.value();
//     }, onNotificationCreatedMethod:
//             (ReceivedNotification receivedNotification) {
//       NotificationController.onNotificationCreatedMethod(receivedNotification);
//       return Future<void>.value();
//     }, onNotificationDisplayedMethod:
//             (ReceivedNotification receivedNotification) {
//       NotificationController.onNotificationDisplayedMethod(
//           receivedNotification);
//       return Future<void>.value();
//     }, onDismissActionReceivedMethod: (ReceivedAction receivedAction) {
//       NotificationController.onDismissActionReceivedMethod(receivedAction);
//       return Future<void>.value();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.black,
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               TextButton(
//                   onPressed: () async {
//                     String? token = await FirebaseMessaging.instance.getToken();
//                     print(token);
//                   },
//                   child: const Text('Get Token')),
//               TextButton(
//                   onPressed: () {}, child: const Text('Send Notification'))
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// //   // Future<void> sendPushNotification() async {
// //   //   try {
// //   //     http.Response response = await http.post(
// //   //       Uri.parse('https;//fcm.googleapis.com/fcm/send'),
// //   //       headers: <String, String>{
// //   //         'Content-Type': 'application/json; charset=UTF-8',
// //   //         'Authorization': 'key=$messageKey',
// //   //       },
// //   //       body: jsonEncode(
// //   //         <String, dynamic>{
// //   //           'notification': <String, dynamic>{
// //   //             'body': serviceName,
// //   //             'title': 'Nueva Solicitud',
// //   //           },
// //   //           'priority': 'high',
// //   //           'data': <String, dynamic>{
// //   //             'click_action': 'FLUTTER_NOTIFICATION_CLICK',
// //   //             'id': '1',
// //   //             'status': 'done'
// //   //           },
// //   //           'to': authorizedSupplierTokenId,
// //   //           'token': authorizedSupplierTokenId
// //   //         },
// //   //       ),
// //   //     );
// //   //     response;
// //   //   } catch (e) {
// //   //     e;
// //   //   }
// //   // }
// // }
