// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/models/login_user_model.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/helpers/requests.dart';
import 'package:provider/provider.dart';

class AuthProvider extends ChangeNotifier {
  static Rx<LoginUserModel> loggedinUser = LoginUserModel().obs;

  bool _isSignedIn = false;
  String _token = "";

  bool get isSignedIn {
    return _isSignedIn;
  }

  String get token {
    return _token;
  }

  bool get isFirstTime {
    return prefs.getBool('is_first_time') ?? true;
  }

  Future setSignIn() async {
    await prefs.setBool('is_signedin', true);
    _isSignedIn = true;
    notifyListeners();
  }

  Future setSignOf() async {
    await prefs.setBool('is_signedin', false);
    _isSignedIn = false;
    notifyListeners();
  }

  void checkSignIn() async {
    _isSignedIn = prefs.getBool('is_signedin') ?? false;
    notifyListeners();
  }

  void setFirstTimeVisit() async {
    await prefs.setBool('is_first_time', false);
  }

  Future<void> saveTokenLocal(String token) async {
    await prefs.setString("token", token);
    _token = token;
    notifyListeners();
  }

  Future<void> removeTokenLocal() async {
    await prefs.remove("token");
    notifyListeners();
  }

  Future<void> getTokenLocal() async {
    _token = prefs.getString("token") ?? "";
    notifyListeners();
  }

  Future<bool> loginUser(
      {required BuildContext context,
      required String email,
      required String password}) async {
    final response = await http.post(
      Uri.parse("https://auth.pinksurfing.com/api/token/"),
      body: jsonEncode({"email": email, "password": password}),
      headers: {"content-type": "application/json"},
    );

    print(response.body + response.statusCode.toString());

    if (response.statusCode == 200 &&
        jsonDecode(response.body)['message'] != "User does not exits") {
      await saveTokenLocal(jsonDecode(response.body)['access']);
      final responseLogin = await apiRequest(
        url: 'https://mobileapi.pinksurfing.com/users/create-customer-from-sso',
        isPost: true,
        headers: {
          "content-type": "application/json",
          "Authorization": "Bearer ${jsonDecode(response.body)['access']}"
        },
      );

      final jsonData = json.decode(responseLogin);
      if (jsonData["status"] == "success") {
        final userProvider = Provider.of<UserProvider>(context, listen: false);
        loggedinUser(loginUserModelFromJson(responseLogin));

        await setSignIn();
        await userProvider.fetchUser(context).then((value) {
          if (value) {
            return true;
          }
        });
        return true;
      } else {
        setSignOf();
        return false;
      }
    } else {
      snakBar(jsonDecode(response.body)['message'], context);
      return false;
    }
  }

  Future<bool> sendOtp(
      String email, bool isRegister, BuildContext context) async {
    final response = await apiRequest(
      headers: {"content-type": "application/json"},
      url: "${DatabaseApi.baseUrl}/users/send-otp/",
      isPost: true,
      body: {
        "email": email,
        "new_register": isRegister ? "yes" : null,
      },
    );
    final jsonData = json.decode(response);
    print('jsonData: $jsonData');
    if (jsonData["status"] == "success") {
      return true;
    } else {
      snakBar(jsonData['message'], context);
    }
    return false;
  }

  Future<bool> register({
    required BuildContext context,
    required String email,
    required String phone,
    required String otp,
    required String password,
    required String lastName,
    required String firstName,
  }) async {
    final response = await apiRequest(
      url: "https://mobileapi.pinksurfing.com/users/register",
      headers: {"content-type": "application/json"},
      isPost: true,
      body: {
        "email": email,
        "phone_number": phone,
        "password": password,
        "firstName": firstName,
        "lastName": lastName,
        "entered_otp": otp,
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["message"] == "Invalid OTP") {
      snakBar("Invalid OTP", context);
      return false;
    } else if (jsonData["status"] == "success") {
      snakBar(
          "User register successfully.\nNow Log in to your account", context);
      pushRoute(context, "/login");
      return true;
    } else if (jsonData['status'] == 'fail') {
      snakBar(jsonData['message'], context);
    } else {
      snakBar(jsonData['message'], context);
    }
    return false;
  }

  Future<bool> logoutUser(String token, BuildContext context) async {
    final response = await apiRequest(
      url: "https://mobileapi.pinksurfing.com/settings/logout",
      headers: {"content-type": "application/json"},
      isPost: true,
      body: {"fcmToken": token},
    );
    final jsonData = json.decode(response);
    print(jsonData);
    if (jsonData["status"] != "success") {
      snakBar("Something went wrong!", context);
      return false;
    } else if (jsonData["status"] == "success") {
      snakBar(
        "Logged out successfully!",
        context,
      );
      return true;
    } else if (jsonData['status'] == 'fail') {
      // snakBar(jsonData['message'], context);
    } else {
      // snakBar(jsonData['message'], context);
    }
    return false;
  }
}
