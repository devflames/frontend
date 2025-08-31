import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/models/all_chat_model.dart';
import 'package:pinksurfing/models/one_to_ont_message.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/helpers/requests.dart';
import 'package:provider/provider.dart';

class ChatProvider {
  static Rx<AllChatModel> allchatModel = AllChatModel().obs;
  static Rx<OneToOneMessageModel> oneToOneModel = OneToOneMessageModel().obs;

  static Future<bool> getallChats(BuildContext context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(
      url: DatabaseApi.getAllChats,
      isPost: false,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    log("Chat Result: >>> $response");

    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      allchatModel(allChatModelFromJson(response));
      log("all Chat Model ${allchatModel.value.groupInfo}");
      return true;
    }

    if (jsonData["message"] == "invalid_token_logout" ||
        jsonData["message"] == "invalid_token") {
      pushReplacementRoute(context, "/login");
      return false;
    }
    return false;
  }

  static Future<bool> deleteGroup(BuildContext context,
      {required String groupId}) async {
    final authProvider = Provider.of<AuthProvider>(context);
    final response = await apiRequest(
      url: DatabaseApi.deleteGroup,
      isPost: true,
      body: {
        "group_id": groupId,
      },
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> removeFromGroup(BuildContext context,
      {required String groupId, required String userId}) async {
    final authProvider = Provider.of<AuthProvider>(context);
    final response = await apiRequest(
      url: DatabaseApi.removeFromGroup,
      isPost: true,
      body: {"group_id": groupId, "userId": userId},
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> exitFromGroup(BuildContext context,
      {required String groupId}) async {
    final authProvider = Provider.of<AuthProvider>(context);
    final response = await apiRequest(
      url: DatabaseApi.exitFromGroup,
      isPost: true,
      body: {
        "group_id": groupId,
      },
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> updateGroupName(BuildContext context,
      {required String groupId, required String groupName}) async {
    final authProvider = Provider.of<AuthProvider>(context);
    final response = await apiRequest(
      url: DatabaseApi.updateGroupname,
      isPost: true,
      body: {
        "group_id": groupId,
        "group_name": groupName,
      },
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> createGroup(BuildContext context,
      {required String groupName,
      required bool isBusiness,
      required List groupMembers}) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final groupMembersString = groupMembers.join(",");
    final response = await apiRequest(
      url: DatabaseApi.createGroup,
      isPost: true,
      body: {
        "group_name": groupName,
        "group_members": groupMembersString,
        "group_image": "",
        "chatType": isBusiness ? "business" : "personal"
      },
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> sendMessage(
    BuildContext context, {
    required String to,
    required String message,
    required String chatType,
    String groupId = "0",
  }) async {
    final body = {
      "from": UserProvider.userModel.value.userInfo!.id,
      "to": to,
      "chatType": chatType,
      "group": groupId,
      "message": message,
      "timestamp": DateTime.now().toString(),
    };
    print(body);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(
      url: DatabaseApi.sendMessage,
      isPost: true,
      body: body,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);

    if (jsonData["status"] == "success") {
      return true;
    } else {
      snakBar(jsonData['message'], context);
    }
    return false;
  }

  static Future<bool> getOneToOneBulk(
      BuildContext context, String to, bool isBusiness, String chatType) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(
      url: DatabaseApi.getOnetoOneMessageBulk,
      body: {
        "from": UserProvider.userModel.value.userInfo!.id,
        "to": to,
        "chatType": chatType,
        "last_sync": "1990-01-01 12:00:00"
      },
      isPost: true,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      oneToOneModel(oneToOneMessageModelFromJson(response));
      return true;
    }
    return false;
  }
}
