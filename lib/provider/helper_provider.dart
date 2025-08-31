import 'dart:convert';

import 'package:get/get.dart';
import 'package:pinksurfing/database/endpoints.dart';
import 'package:pinksurfing/models/country_model.dart';
import 'package:pinksurfing/models/cryto_market_model.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/utils/helpers/requests.dart';
import 'package:provider/provider.dart';

class HelperProvider {
  static Rx<CountryModel> countryModel = CountryModel().obs;
  static RxList moodList = [].obs;
  static RxList industryList = [].obs;
  static RxList statusList = [].obs;
  static RxList countryList = [].obs;
  static RxList stateList = [].obs;
  static RxList countryCodeList = [].obs;
  static RxList dialCodeList = [].obs;
  static Rx<CryptoMarketModel> cryptoData = CryptoMarketModel().obs;

  static Future<void> getMoodList(context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(url: DatabaseApi.getMoodList, isPost: false, headers: {
      "content-type": "application/json",
      "Authorization": "Bearer ${authProvider.token}",
    });
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      moodList(jsonData["message"]);
    }
  }

  static Future<void> getIndustryList(context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(url: DatabaseApi.getIndustries, isPost: false, headers: {
      "content-type": "application/json",
      "Authorization": "Bearer ${authProvider.token}",
    });
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      industryList(jsonData["industries"]);
    }
  }

  static Future<void> getStatusList(context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(url: DatabaseApi.getStatusList, isPost: false, headers: {
      "content-type": "application/json",
      "Authorization": "Bearer ${authProvider.token}",
    });
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      statusList(jsonData["message"]);
    }
  }

  static Future<void> getCountryList(context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(url: DatabaseApi.getCountryDetails, isPost: false, headers: {
      "content-type": "application/json",
      "Authorization": "Bearer ${authProvider.token}",
    });
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      countryModel(countryModelFromJson(response));
      for (var i = 0; i < countryModel.value.result!.length; i++) {
        final data = countryModel.value.result![i];
        countryList.add(data.name);
        countryCodeList.add(data.code!.toUpperCase());
        dialCodeList.add(data.dialCode);
      }
    }
  }

  static Future<void> getStateList(context, String country) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(url: DatabaseApi.getStates, isPost: true, headers: {
      "content-type": "application/json",
      "Authorization": "Bearer ${authProvider.token}",
    }, body: {
      "country": country
    });
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      final data = jsonData["states"] as List<dynamic>;
      for (var i = 0; i < data.length; i++) {
        stateList.add(data[i]["value"]);
      }
    }
  }

  static Future<void> geCryptoMarketData(context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final response = await apiRequest(
      url: DatabaseApi.getCryptoMarketData,
      isPost: true,
      headers: {
        "content-type": "application/json",
        "Authorization": "Bearer ${authProvider.token}",
      },
    );
    final jsonData = json.decode(response);
    if (jsonData["status"] == "success") {
      cryptoData(cryptoMarketModelFromJson(response));
    }
  }
}
