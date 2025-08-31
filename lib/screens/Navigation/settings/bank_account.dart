import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class BankAccount extends StatefulWidget {
  const BankAccount({super.key});

  @override
  State<BankAccount> createState() => _BankAccountState();
}

class _BankAccountState extends State<BankAccount> {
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

  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              "Bank Details",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Obx(
        () => !loading.value
            ? Padding(
                padding: const EdgeInsets.all(15),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  child: Column(
                    children: [
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Bank Name",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: bankNameController,
                            onChanged: (v) {},
                            hint: "Bank Name",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Account Holder Name",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: accountHolderController,
                            onChanged: (v) {},
                            hint: "Account Holder Name",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Account Number",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: accountNumberController,
                            onChanged: (v) {},
                            hint: "Account Number ",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Account Type",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: accountTypeController,
                            onChanged: (v) {},
                            hint: "Account Type",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Branch",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: branchController,
                            onChanged: (v) {},
                            hint: "Branch",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Home Address",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            shadow: false,
                            style: const TextStyle(color: Colors.black),
                            controller: homeAddressController,
                            onChanged: (v) {},
                            hint: "Home Address",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "City",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            shadow: false,
                            controller: cityController,
                            onChanged: (v) {},
                            style: const TextStyle(color: Colors.black),
                            hint: "City",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Postcode Code",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            shadow: false,
                            controller: postcodeController,
                            onChanged: (v) {},
                            style: const TextStyle(color: Colors.black),
                            hint: "Postcode Code",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Swift Code/Ban",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            shadow: false,
                            controller: swiftCodeController,
                            onChanged: (v) {},
                            style: const TextStyle(color: Colors.black),
                            hint: "Swift Code/Ban",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Country",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            shadow: false,
                            controller: countryController,
                            onChanged: (v) {},
                            style: const TextStyle(color: Colors.black),
                            hint: "Country",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      2.h10,
                      MyButton(
                        borderRadius: 10,
                        width: double.infinity,
                        shadow: false,
                        ontap: () async {
                          loading(true);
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
                          await UserProvider.addBankDetails(context: context, body: body).then((value) {
                            loading(false);
                            if (value) {
                              snakBar("Bank details updated Successfully", context);
                            } else {
                              snakBar("Something went wrong", context);
                            }
                          });
                        },
                        text: "SAVE",
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              )
            : const Center(
                child: CircularProgressIndicator(),
              ),
      ),
    );
  }
}
