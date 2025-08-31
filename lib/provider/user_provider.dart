import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/models/bank_details_model.dart';
import 'package:pinksurfing/models/user_model.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/utils/helpers/requests.dart';
import 'package:pinksurfing/utils/helpers/snackbar_helper.dart';
import 'package:provider/provider.dart';

class UserProvider extends ChangeNotifier {
  static Rx<UserModel> userModel = UserModel().obs;
  static Rx<BankDetailsModel> bankDetailsModel = BankDetailsModel().obs;

  String _fcmToken = '';
  String get fcmToken => _fcmToken;

  Future<bool> fetchUser(context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await apiRequest(
      url: DatabaseApi.getUserDetails,
      isPost: false,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token"
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "fail") {
      return false;
    }
    userModel(userModelFromJson(response));
    log("name :: ${userModel.value.userInfo!.firstName}");
    return true;
  }

  static Future<bool> getBankDetails({required BuildContext context}) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await apiRequest(
      url: DatabaseApi.getBankDetails,
      isPost: true,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token"
      },
    );

    log(response);
    final jsonData = json.decode(response);
    if (jsonData["data"] != []) {
      bankDetailsModel(bankDetailsModelFromJson(response));
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> addBankDetails(
      {required BuildContext context, required body}) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await apiRequest(
      url: DatabaseApi.addBankDetails,
      isPost: true,
      body: body,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> updatePersonalDetails(
      {required BuildContext context, required body}) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await apiRequest(
      url: DatabaseApi.updatePersonalDetails,
      isPost: true,
      body: body,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> updateBusinessDetails(
      {required BuildContext context, required body}) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await apiRequest(
      url: DatabaseApi.updateBusinessDetails,
      isPost: true,
      body: body,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> updateFCMToken(
      {required BuildContext context, required body}) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await apiRequest(
      url: DatabaseApi.updateFCMToken,
      isPost: true,
      body: body,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> updateProfileDetails(
      {required BuildContext context, required body}) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await apiRequest(
      url: DatabaseApi.updateprofile,
      isPost: true,
      body: body,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      return true;
    }
    return false;
  }

  static Future<bool> updateUserAskAmount(
      String askAmount, BuildContext context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final token = authProvider.token;
    final response = await http.put(
      Uri.parse(DatabaseApi.updateAskAmount),
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer $token"
      },
      body: json.encode({"ask_amount": askAmount}),
    );
    print(response.body);
    final jsonData = json.decode(response.body);
    if (response.statusCode == 200 && jsonData["status"] == "Success") {
      SnackBarHelper.show('Ask amount updated successfully');
      return true;
    } else {
      SnackBarHelper.show('Failed to update ask amount');
      return false;
    }
  }
}
