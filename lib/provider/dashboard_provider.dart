// import 'dart:developer';
//
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:pinksurfing/provider/chat_provider.dart';
// import 'package:pinksurfing/provider/contacts_provider.dart';
//
// class DashboardProvider extends GetxController {
//   Future<void> fetchData(BuildContext context) async {
//     await ContactsProvider.getContactList(context).then((value) async {
//       log("Contacts fetched: ${ContactsProvider.contactListModel.value.data}");
//       await ChatProvider.getallChats(context);
//     }).catchError((err) {
//       log("Error fetching contacts: $err");
//     });
//   }
// }
