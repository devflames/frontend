import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/helper_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:pinksurfing/utils/widgets/search_dropdown.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';
import 'package:provider/provider.dart';

///
/// Created by Auro on 29/07/24
///

class EditProfilePage extends StatefulWidget {
  static const routeName = "/edit-profile";

  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  Rx<bool> loading = false.obs;
  final GlobalKey<AppPrimaryButtonState> buttonKey =
      GlobalKey<AppPrimaryButtonState>();
  RxString industry = "".obs;
  RxString mood = "".obs;
  RxString countryCode = "".obs;
  Rx<String> status = "".obs;

  late final TextEditingController userNameController;
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController emailAddressController;
  late final TextEditingController phoneNumberController;
  late final TextEditingController positionController;

  @override
  void initState() {
    loading(true);
    final userData = UserProvider.userModel.value.userInfo;
    userNameController = TextEditingController(text: userData!.firstName);
    firstNameController = TextEditingController(text: userData.firstName);
    lastNameController = TextEditingController(text: userData.lastName);
    emailAddressController = TextEditingController(text: userData.email);
    phoneNumberController = TextEditingController(text: userData.phone);
    positionController = TextEditingController(text: userData.position);
    mood(userData.mood ?? "Not Provided");
    industry(userData.industry ?? "Not Provided");
    status(userData.status ?? "Not Provided");
    countryCode(userData.countrycode ?? "Not Provided");
    Future.delayed(Duration.zero, () async {
      await HelperProvider.getMoodList(context);
      await HelperProvider.getIndustryList(context);
      await HelperProvider.getStatusList(context);
      // log("mood list :: ${HelperProvider.moodList}");
      // log("industry list :: ${HelperProvider.industryList}");
      // log("status list :: ${HelperProvider.statusList}");
      loading(false);
    });
    super.initState();
  }

  handleSubmit() async {
    buttonKey.currentState?.showLoader();
    final body = {
      "firstName": firstNameController.text,
      "lastName": lastNameController.text,
      "countrycode": countryCode.value,
      "phone": phoneNumberController.text,
      "name": "${firstNameController.text} ${lastNameController.text}",
      "industry": industry.value,
      "location": "",
      "status": status.value,
      "mood": mood.value,
      "position": positionController.text,
    };
    await UserProvider.updateProfileDetails(context: context, body: body)
        .then((value) {
      if (value) {
        buttonKey.currentState?.hideLoader();
        snakBar("Updated Successfully", context);
        Get.back();
        final userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.fetchUser(context);
      } else {
        buttonKey.currentState?.hideLoader();
        snakBar("", context);
      }
    });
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
                        "Edit Profile",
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
                          const TFTitle("Username"),
                          TextFormField(
                            controller: userNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your user name"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Firstname"),
                          TextFormField(
                            controller: firstNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your first name"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Lastname"),
                          TextFormField(
                            controller: lastNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your last name"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Email"),
                          TextFormField(
                            controller: emailAddressController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your email id"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Country Code"),
                          SearchDropDown(
                            title: "Country Code",
                            rxValue: countryCode,
                            items: HelperProvider.countryCodeList.toList(),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Phone number"),
                          TextFormField(
                            controller: phoneNumberController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                              // Limits input to 10 characters
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your phone number"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Position"),
                          TextFormField(
                            controller: positionController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your position"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Industry"),
                          SearchDropDown(
                            title: "Industry",
                            rxValue: industry,
                            items: HelperProvider.industryList.toList(),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Mood"),
                          SearchDropDown(
                            title: "Mood",
                            rxValue: mood,
                            items: HelperProvider.moodList.toList(),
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
