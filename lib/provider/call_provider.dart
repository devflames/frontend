import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/main.dart';
import 'package:provider/provider.dart';
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/models/call_history_model.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/provider/call_repo.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/helpers/requests.dart';

class CallProvider extends ChangeNotifier {
  static RxString videoCallChannelName = "".obs;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<CallHistoryModel> _callHistory = [];
  List<CallHistoryModel> get callHistory => _callHistory;

  Future<void> getCallHistory({required BuildContext context}) async {
    _isLoading = true;
    notifyListeners();

    _callHistory = await CallRepo.fetchCallHistory(context);

    _isLoading = false;
    notifyListeners();
  }

  static Future<bool> callInitiate({
    required BuildContext context,
    required String from,
    required String to,
    required String message,
    required bool isPersonal,
    required String callType, 
    String? displayName,
  }) async {
    if (videoCallChannelName.value.isNotEmpty) {
      snakBar("Can't initiate multiple calls", context);
      return false;
    }

    final response = await _apiCallRequest(
      context: context,
      endpoint: DatabaseApi.callInitiate,
      body: {
        "from": from,
        "to": to,
        "notification_type": callType == "video" ? 5 : 4,
        "message": "$callType call initiated",
        "type": callType,
        "chatType": isPersonal ? "personal" : "business",
      },
    );

    if (response != null && response["status"] == true) {
      String channelName = response['data']['channel'];
      Navigator.pushNamed(
        context,
        callType == "video" ? '/video_call' : '/voice_call',
        arguments: {"channelName": channelName, "displayName": displayName},
      );
      return true;
    }

    return false;
  }

  static Future<bool> callAccept({
    required BuildContext context,
    required String channelName,
    required String callType,
    required String displayName,
  }) async {
    final response = await _apiCallRequest(
      context: context,
      endpoint: DatabaseApi.callAccept,
      body: {"channel": channelName},
    );

    if (response != null && response["status"] == true) {
      navigatorKey.currentState?.pushNamed(
        (callType == "5" || callType == "6") ? '/video_call' : '/voice_call',
        arguments: {"channelName": channelName, "displayName": displayName},
      );

      if (videoCallChannelName.value.isEmpty) {
        videoCallChannelName(response["data"]["channel"]);
      } else {
        snakBar("Can't join multiple calls", context);
      }
      return true;
    }

    return false;
  }

  static Future<bool> callEnd({
    required BuildContext context,
    required String channelName,
  }) async {
    final response = await _apiCallRequest(
      context: context,
      endpoint: DatabaseApi.callEnd,
      body: {"channel": channelName},
    );

    if (response != null && response["status"] == "success") {
      videoCallChannelName("");
      return true;
    }

    return false;
  }

  /// Helper function to avoid repetitive API request logic
  static Future<Map<String, dynamic>?> _apiCallRequest({
    required BuildContext context,
    required String endpoint,
    required Map<String, dynamic> body,
  }) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;

    final response = await apiRequest(
      url: endpoint,
      isPost: true,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: body,
    );

    return response.isNotEmpty ? json.decode(response) : null;
  }
}
