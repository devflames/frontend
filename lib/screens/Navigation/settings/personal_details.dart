import 'dart:async';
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

class PersonalDetails extends StatefulWidget {
  const PersonalDetails({super.key});

  @override
  State<PersonalDetails> createState() => _PersonalDetailsState();
}

class _PersonalDetailsState extends State<PersonalDetails> {
  Rx<bool> loading = false.obs;
  late final TextEditingController firstnameController;
  late final TextEditingController lastnameController;
  Rx<String> dateOfBirth = "Not Selected".obs;
  final RxString state = "".obs;
  final RxBool stateloading = false.obs;
  final RxString country = "".obs;
  late final TextEditingController streetAddressController;
  late final TextEditingController unitController;
  late final TextEditingController cityController;
  late final TextEditingController postcodeController;
  late final TextEditingController personalNumberController;
  late final StreamSubscription subscription;

  @override
  void initState() {
    final userdata = UserProvider.userModel.value.userInfo;
    firstnameController = TextEditingController(text: userdata!.firstName);
    lastnameController = TextEditingController(text: userdata.lastName);
    streetAddressController = TextEditingController(text: userdata.streetAddress);
    unitController = TextEditingController(text: userdata.unit);
    cityController = TextEditingController(text: userdata.city);
    postcodeController = TextEditingController(text: userdata.postalCode.toString());
    state(userdata.state);
    country(userdata.country);
    personalNumberController = TextEditingController(text: userdata.phone);
    dateOfBirth.value = userdata.dateOfBirth != "" ? userdata.dateOfBirth! : "Not Selected";
    log("dob :: ${userdata.dateOfBirth}");
    subscription = country.stream.listen((event) async {
      log("Listener called");
      stateloading(true);
      HelperProvider.stateList.clear();
      await HelperProvider.getStateList(context, country.value);
      stateloading(false);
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
              "Personal Details",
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Full Name",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: firstnameController,
                            onChanged: (v) {},
                            hint: "full Name",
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
                            controller: lastnameController,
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
                              "Date of Birth",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          0.5.h10,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: whiteColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              height: 50,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      dateOfBirth.value,
                                      style: const TextStyle(color: Colors.black),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () async {
                                      final selected = await selectDate(context);
                                      setState(() {
                                        dateOfBirth.value = selected;
                                      });
                                    },
                                    icon: const Icon(
                                      Icons.calendar_today_outlined,
                                      color: Colors.lightBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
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
                              "Street Address",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: streetAddressController,
                            onChanged: (v) {},
                            hint: "Street Address",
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
                              "Unit #",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: unitController,
                            onChanged: (v) {},
                            hint: "Unit #",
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
                              "City/Town",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: cityController,
                            onChanged: (v) {},
                            hint: "City/Town",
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
                              "Postcode",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: postcodeController,
                            onChanged: (v) {},
                            hint: "Postcode",
                            fillcolor: whiteColor,
                            borderRadius: 10,
                          ),
                        ],
                      ),
                      1.h10,
                      SearchDropDown(title: "Country", rxValue: country, items: HelperProvider.countryList),
                      1.h10,
                      stateloading.isFalse
                          ? SearchDropDown(title: "State", rxValue: state, items: HelperProvider.stateList)
                          : Transform.scale(scale: 0.5, child: const CircularProgressIndicator()),
                      1.h10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Personal phone number",
                              style: TextStyle(color: whiteColor),
                            ),
                          ),
                          CustomTextfield(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            style: const TextStyle(color: Colors.black),
                            shadow: false,
                            controller: personalNumberController,
                            onChanged: (v) {},
                            hint: "Phone Number",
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
                            "dob": dateOfBirth.value,
                            "streetAddress": streetAddressController.text,
                            "unit": unitController.text,
                            "city": cityController.text,
                            "state": state.value,
                            "postalCode": postcodeController.text,
                            "country": country.value
                          };
                          await UserProvider.updatePersonalDetails(context: context, body: body).then((value) {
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
