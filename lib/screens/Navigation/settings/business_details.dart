import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pinksurfing/provider/helper_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/search_dropdown.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class BusinessDetails extends StatefulWidget {
  const BusinessDetails({super.key});

  @override
  State<BusinessDetails> createState() => _BusinessDetailsState();
}

class _BusinessDetailsState extends State<BusinessDetails> {
  Rx<bool> loading = false.obs;
  late final TextEditingController countryCodeController;
  late final TextEditingController businessNameController;
  late final TextEditingController businessNumberController;
  late final TextEditingController businessEmailController;
  late final TextEditingController businessWebsiteController;
  late final TextEditingController businessAddressController;
  late final TextEditingController unitController;
  late final TextEditingController cityController;
  late final TextEditingController postcodeController;
  late final TextEditingController countryController;
  late final TextEditingController stateController;
  final RxString state = "".obs;
  final RxBool stateloading = false.obs;
  final RxString country = "".obs;
  final RxString countryCode = "".obs;
  late final StreamSubscription subscription;
  File? croppedImg;

  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      loading(true);
      final businessDetails = UserProvider.userModel.value.userInfo!.businessProfile;
      businessAddressController = TextEditingController(text: businessDetails!.streetAddress ?? "");
      businessEmailController = TextEditingController(text: businessDetails.email ?? "");
      businessNameController = TextEditingController(text: businessDetails.businessName ?? "");
      businessNumberController = TextEditingController(text: businessDetails.phone ?? "");
      businessWebsiteController = TextEditingController(text: businessDetails.website ?? "");
      unitController = TextEditingController(text: businessDetails.unit ?? "");
      cityController = TextEditingController(text: businessDetails.city ?? "");
      postcodeController = TextEditingController(text: businessDetails.postalCode ?? "");
      countryController = TextEditingController(text: businessDetails.country ?? "");
      stateController = TextEditingController(text: businessDetails.state ?? "");
      state(businessDetails.state ?? "");
      country(businessDetails.country ?? "");
      countryCode(businessDetails.countrycode ?? "");
      loading(false);
    });
    subscription = country.stream.listen((event) async {
      log("Listener called");
      stateloading(true);
      if (country.value != "") {
        await HelperProvider.getStateList(context, country.value);
      }
      stateloading(false);
    });
    // country.addListener(
    //   GetStream(
    //     onListen: () async {
    //       log("Listen called");
    //       await HelperProvider.getStateList(context, country.value);
    //     },
    //     onResume: () async {
    //       log("resume called");
    //       await HelperProvider.getStateList(context, country.value);
    //     },
    //   ),
    // );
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
              "Business Details",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Obx(
        () {
          return !loading.value
              ? Padding(
                  padding: const EdgeInsets.all(15),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    child: Column(
                      children: [
                        1.h10,
                        SearchDropDown(title: "Country Code", rxValue: countryCode, items: HelperProvider.dialCodeList),
                        1.h10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(left: 10),
                              child: Text(
                                "Business Name",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: businessNameController,
                              onChanged: (v) {},
                              hint: "Business Name",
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
                                "Business phone No.",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: businessNumberController,
                              onChanged: (v) {},
                              hint: "Business phone No.",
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
                                "Business Email ID",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: businessEmailController,
                              onChanged: (v) {},
                              hint: "Business Email ID",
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
                                "Business Website",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: businessWebsiteController,
                              onChanged: (v) {},
                              hint: "Business Website",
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
                                "Business Address",
                                style: TextStyle(color: whiteColor),
                              ),
                            ),
                            CustomTextfield(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              style: const TextStyle(color: Colors.black),
                              shadow: false,
                              controller: businessAddressController,
                              onChanged: (v) {},
                              hint: "Business Address",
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
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Business Logo",
                                style: TextStyle(color: whiteColor),
                              ),
                              0.5.h10,
                              Stack(
                                alignment: Alignment.bottomRight,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: whiteColor,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    height: 200,
                                    width: double.infinity,
                                    child: croppedImg != null
                                        ? Image.file(
                                            croppedImg!,
                                            height: 190,
                                          )
                                        : const SizedBox(),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: InkWell(
                                        onTap: () async {
                                          final pickedfile = await ImagePicker().pickImage(
                                            source: ImageSource.gallery,
                                            imageQuality: 20,
                                          );
                                          if (pickedfile != null) {
                                            croppedImg = await imageCropper(pickedfile);
                                          }
                                          setState(() {});
                                        },
                                        child: getImage(name: "ic_chat_menu_camera", type: "2", scale: 2)),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                        2.h10,
                        MyButton(
                          borderRadius: 10,
                          width: double.infinity,
                          shadow: false,
                          ontap: () async {
                            loading(true);
                            final body = {
                              "countrycode": countryCodeController.text,
                              "phone": businessNumberController.text,
                              "website": businessWebsiteController.text,
                              "unit": businessAddressController.text,
                              "streetAddress": businessAddressController.text,
                              "city": cityController.text,
                              "email": businessEmailController.text,
                              "country": countryController.text,
                              "postalCode": postcodeController.text,
                              "state": stateController.text,
                              "businessName": businessNameController.text
                            };
                            await UserProvider.updateBusinessDetails(context: context, body: body).then((value) {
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
