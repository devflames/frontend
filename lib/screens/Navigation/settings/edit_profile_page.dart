import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/helper_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/search_dropdown.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  Rx<bool> loading = false.obs;
  RxString industry = "".obs;
  RxString mood = "".obs;
  RxString countryCode = "".obs;
  Rx<String> status = "".obs;

  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController emailAddressController;
  late final TextEditingController phoneNumberController;
  late final TextEditingController positionController;
  // late final TextEditingController firstNameController;

  @override
  void initState() {
    loading(true);
    final userData = UserProvider.userModel.value.userInfo;
    firstNameController = TextEditingController(text: userData!.firstName);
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
      log("mood list :: ${HelperProvider.moodList}");
      log("industry list :: ${HelperProvider.industryList}");
      log("status list :: ${HelperProvider.statusList}");
      loading(false);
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
              "Profile Details",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Obx(
        () {
          return loading.isFalse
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
                                "First Name",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: firstNameController,
                              onChanged: (v) {},
                              hint: "First Name",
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
                                "Last Name",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: lastNameController,
                              onChanged: (v) {},
                              hint: "Last Name",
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
                                "Email Address",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: emailAddressController,
                              onChanged: (v) {},
                              hint: "Email Address",
                              fillcolor: whiteColor,
                              borderRadius: 10,
                            ),
                          ],
                        ),
                        1.h10,
                        SearchDropDown(
                          title: "Country Code",
                          rxValue: countryCode,
                          items: HelperProvider.countryCodeList.toList(),
                        ),
                        1.h10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(left: 10),
                              child: Text(
                                "Phone Number",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: phoneNumberController,
                              onChanged: (v) {},
                              hint: "Phone Number",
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
                                "Position",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: positionController,
                              onChanged: (v) {},
                              hint: "Position",
                              fillcolor: whiteColor,
                              borderRadius: 10,
                            ),
                          ],
                        ),
                        1.h10,
                        SearchDropDown(
                          title: "Industry",
                          rxValue: industry,
                          items: HelperProvider.industryList.toList(),
                        ),
                        1.h10,
                        SearchDropDown(
                          title: "Mood",
                          rxValue: mood,
                          items: HelperProvider.moodList.toList(),
                        ),
                        2.h10,
                        MyButton(
                          borderRadius: 10,
                          width: double.infinity,
                          shadow: false,
                          ontap: () async {
                            loading(true);
                            final body = {
                              "countrycode": countryCode.value,
                              "phone": phoneNumberController.text,
                              "name": "${firstNameController.text} ${lastNameController.text}",
                              "industry": industry.value,
                              "location": "",
                              "status": status.value,
                              "mood": mood.value,
                              "position": positionController.text,
                            };
                            await UserProvider.updateProfileDetails(context: context, body: body).then((value) {
                              if (value) {
                                loading(false);
                                snakBar("Updated Successfully", context);
                              } else {
                                loading(false);
                                snakBar("", context);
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
              : const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
