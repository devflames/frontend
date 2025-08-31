import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';

///
/// Created by Auro on 11/07/24
///

class BankDetailsPage extends StatefulWidget {
  static const routeName = "/bank-details";

  const BankDetailsPage({super.key});

  @override
  State<BankDetailsPage> createState() => _BankDetailsPageState();
}

class _BankDetailsPageState extends State<BankDetailsPage> {
  final GlobalKey<AppPrimaryButtonState> buttonKey =
      GlobalKey<AppPrimaryButtonState>();
  Rx<bool> loading = false.obs;
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController accountHolderController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController accountTypeController = TextEditingController();
  final TextEditingController branchController = TextEditingController();
  final TextEditingController homeAddressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController postcodeController = TextEditingController();
  final TextEditingController swiftCodeController = TextEditingController();
  final TextEditingController countryController = TextEditingController();

  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      loading(true);
      await UserProvider.getBankDetails(context: context).then((value) {
        if (value) {
          if (UserProvider.bankDetailsModel.value.data!.isNotEmpty) {
            final bankData = UserProvider.bankDetailsModel.value.data![0];
            log("value :: $value");
            bankNameController.text = bankData.bankName!;
            accountHolderController.text = bankData.accountHolderName!;
            accountNumberController.text = bankData.accountNumber!;
            swiftCodeController.text = bankData.swiftCode!;
            accountTypeController.text = bankData.accountType!;
            branchController.text = bankData.branch!;
            homeAddressController.text = bankData.homeAddress!;
            cityController.text = bankData.city!;
            postcodeController.text = bankData.zipCode!;
            countryController.text = bankData.country!;
          }
          loading(false);
        } else {
          loading(false);
          snakBar("Unable to fetch data", context);
        }
      });
    });
    super.initState();
  }

  handleSubmit() async {
    final body = {
      "bankName": bankNameController.text,
      "accountNumber": accountNumberController.text,
      "accountHolderName": accountHolderController.text,
      "accountType": accountTypeController.text,
      "homeAddress": homeAddressController.text,
      "branch": branchController.text,
      "city": cityController.text,
      "zipCode": postcodeController.text,
      "swiftCode": swiftCodeController.text,
      "country": countryController.text
    };
    try {
      buttonKey.currentState?.showLoader();
      await UserProvider.addBankDetails(context: context, body: body)
          .then((value) {
        buttonKey.currentState?.hideLoader();
        if (value) {
          snakBar("Bank details updated Successfully", context);
        } else {
          snakBar("Something went wrong", context);
        }
      });
      Get.back();
    } catch (err) {
      buttonKey.currentState?.hideLoader();
      snakBar("$err", context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurryScaffold(
        child: Obx(
          () => !loading.value
              ? Column(
                  children: [
                    AppBar(
                      backgroundColor: appbarColor,
                      centerTitle: true,
                      title: const Text(
                        "Bank Details",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          const TFTitle("Bank Name"),
                          TextFormField(
                            controller: bankNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your Bank Name"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Account Number"),
                          TextFormField(
                            controller: accountNumberController,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter the account number"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Account Holder Name"),
                          TextFormField(
                            controller: accountHolderController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context).copyWith(
                                hintText: "Enter name of the account holder"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Account Type"),
                          TextFormField(
                            controller: accountTypeController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context).copyWith(
                                hintText: "Enter type of the account"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Branch"),
                          TextFormField(
                            controller: branchController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter name of the branch"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Home Address"),
                          TextFormField(
                            controller: homeAddressController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter the address"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("City"),
                          TextFormField(
                            controller: cityController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter the city name"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Postcode Code"),
                          TextFormField(
                            controller: postcodeController,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter the postal code"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Swift Code/Ban"),
                          TextFormField(
                            controller: swiftCodeController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter the Swift Code/Ban"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Country"),
                          TextFormField(
                            controller: countryController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter the country name"),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: AppPrimaryButton(
                        key: buttonKey,
                        onPressed: handleSubmit,
                        child: const Text("Save"),
                      ),
                    ),
                  ],
                )
              : const Center(
                  child: CircularProgressIndicator(),
                ),
        ),
      ),
    );
  }
}
