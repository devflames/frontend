// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/helpers/requests.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class PaychatProvider extends ChangeNotifier {
  bool isLoading = false;

  Future<bool> createPaymentLink(
      BuildContext context, String to, String dialAskAmount) async {
    try {
      isLoading = true;
      notifyListeners();

      String currentUserId =
          UserProvider.userModel.value.userInfo?.id.toString() ?? '';
      if (currentUserId.isEmpty) {
        snakBar('User ID not found', context);
        return false;
      }

      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      String token = authProvider.token;

      final response = await apiRequest(
        url: DatabaseApi.getPaymentLink,
        isPost: true,
        body: {
          "from": currentUserId,
          "to": to,
          "dialAskAmount": dialAskAmount,
        },
        headers: {
          "content-type": "application/json",
          "Authorization": "Bearer $token"
        },
      );

      final jsonData = json.decode(response);
      if (jsonData['status'] == "success") {
        final paymentLink = jsonData['data']['paymentLink']['url'];
        debugPrint("Payment Link: >>> $paymentLink");

        final uri = Uri.parse(paymentLink);
        if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          snakBar('Could not redirect!', context);
          return false;
        }

        return true;
      } else {
        snakBar(jsonData['message'], context);
        return false;
      }
    } catch (e) {
      debugPrint("Error creating payment link: $e");
      snakBar("Something went wrong. Please try again.", context);
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
