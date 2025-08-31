import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/models/call_history_model.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class CallRepo {
  static Future<List<CallHistoryModel>> fetchCallHistory(BuildContext context) async {
    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final token = authProvider.token;

      final response = await http.get(
        Uri.parse(DatabaseApi.callHistory),
        headers: {
          "content-type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData['data'] != null) {
          return (jsonData['data'] as List)
              .map((call) => CallHistoryModel.fromJson(call))
              .toList();
        }
      }

      return []; 
    } catch (err) {
      debugPrint("Error fetching call history: $err");
      return []; 
    }
  }
}
