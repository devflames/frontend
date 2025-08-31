import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/models/contact_list_model.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/helpers/requests.dart';
import 'package:provider/provider.dart';

class ContactsProvider {
  static Rx<ContactListModel> contactListModel = ContactListModel().obs;

  static Future<bool> getContactList(BuildContext context) async {
    return _fetchAndHandleResponse(
      context,
      url: DatabaseApi.getallContact,
      isPost: false,
      onSuccess: (response) {
        contactListModel(contactListModelFromJson(response));
      },
    );
  }

  static Future<bool> addContact({
    required BuildContext context,
    required bool isBusiness,
    required String contactEmail,
    bool isPaychat = false,
  }) async {
    final url =
        isPaychat ? DatabaseApi.addContactPaychat : DatabaseApi.addContact;
    final body = isPaychat
        ? {"pspay_id": contactEmail}
        : {"email": contactEmail, "type": isBusiness ? "business" : "personal"};

    return _fetchAndHandleResponse(
      context,
      url: url,
      isPost: true,
      requestBody: body,
      onSuccess: (_) {
        snakBar(
            "${isBusiness ? "Business" : "Personal"} contact added", context);
      },
      showSnackbarOnFailure: true,
    );
  }

  static Future<bool> getFriendList({
    required BuildContext context,
    required bool isBusiness,
  }) async {
    return _fetchAndHandleResponse(
      context,
      url: DatabaseApi.addContact,
      isPost: true,
      requestBody: {"type": isBusiness ? "business" : "personal"},
    );
  }

  static Future<bool> getOtherUser({
    required BuildContext context,
    required String id,
  }) async {
    return _fetchAndHandleResponse(
      context,
      url: "${DatabaseApi.getOtherUserInfo}?id=$id",
      isPost: false,
    );
  }

  static Future<bool> _fetchAndHandleResponse(
    BuildContext context, {
    required String url,
    required bool isPost,
    Map<String, dynamic>? requestBody,
    Function(String response)? onSuccess,
    bool showSnackbarOnFailure = false,
  }) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(
      url: url,
      isPost: isPost,
      body: requestBody,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );

    log("API Response: $response");
    final jsonData = json.decode(response);

    if (jsonData["status"] == "success") {
      if (onSuccess != null) {
        onSuccess(response);
      }
      return true;
    }

    if (jsonData["message"] == "invalid_token_logout" ||
        jsonData["message"] == "invalid_token") {
      pushReplacementRoute(context, "/login");
      snakBar("Session expired. Please login again.", context);
    }

    if (showSnackbarOnFailure) {
      snakBar(jsonData['message'], context);
    }

    return false;
  }
}
