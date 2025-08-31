import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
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

class EditBusinessProfilePage extends StatefulWidget {
  static const routeName = "/edit-business-profile";

  const EditBusinessProfilePage({super.key});

  @override
  State<EditBusinessProfilePage> createState() =>
      _EditBusinessProfilePageState();
}

class _EditBusinessProfilePageState extends State<EditBusinessProfilePage> {
  Rx<bool> loading = false.obs;
  final GlobalKey<AppPrimaryButtonState> buttonKey =
      GlobalKey<AppPrimaryButtonState>();
  TextEditingController countryCodeController = TextEditingController();
  TextEditingController businessNameController = TextEditingController();
  TextEditingController businessNumberController = TextEditingController();
  TextEditingController businessEmailController = TextEditingController();
  TextEditingController businessWebsiteController = TextEditingController();
  TextEditingController businessAddressController = TextEditingController();
  TextEditingController unitController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController postcodeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  final RxString state = "".obs;
  final RxBool stateloading = false.obs;
  final RxString country = "".obs;
  final RxString countryCode = "".obs;
  late final StreamSubscription subscription;
  File? croppedImg;

  initializeData() {
    Future.delayed(Duration.zero, () async {
      try {
        loading(true);
        final businessDetails =
            UserProvider.userModel.value.userInfo!.businessProfile;
        businessNameController.text = businessDetails?.businessName ?? "";
        businessAddressController.text = businessDetails!.streetAddress ?? "";
        businessEmailController.text = businessDetails.email ?? "";
        businessNumberController.text = businessDetails.phone ?? "";
        businessWebsiteController.text = businessDetails.website ?? "";
        unitController.text = businessDetails.unit ?? "";
        cityController.text = businessDetails.city ?? "";
        postcodeController.text = businessDetails.postalCode ?? "";
        countryController.text = businessDetails.country ?? "";
        stateController.text = businessDetails.state ?? "";
        state(businessDetails.state ?? "");
        country(businessDetails.country ?? "");
        countryCode(businessDetails.countrycode ?? "");
        loading(false);
      } catch (err) {
        loading(false);
        log("::$err");
      }
    });
    subscription = country.stream.listen((event) async {
      log("Listener called");
      stateloading(true);
      if (country.value != "") {
        await HelperProvider.getStateList(context, country.value);
      }
      stateloading(false);
    });
  }

  @override
  void initState() {
    super.initState();
    initializeData();
  }

  @override
  void dispose() {
    state.close();
    stateloading.close();
    country.close();
    countryCode.close();
    loading.close();
    subscription.cancel();
    businessNumberController.dispose();
    super.dispose();
  }

  handleSubmit() async {
    try {
      buttonKey.currentState?.showLoader();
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
      await UserProvider.updateBusinessDetails(context: context, body: body)
          .then((value) {
        if (value) {
          buttonKey.currentState?.hideLoader();
          snakBar("Updated Successfully", context);
          Get.back();
          final userProvider =
              Provider.of<UserProvider>(context, listen: false);
          userProvider.fetchUser(context);
        } else {
          buttonKey.currentState?.hideLoader();
          snakBar("", context);
        }
      });
    } catch (err) {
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
                        "Edit Business Profile",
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
                          const TFTitle("Country Code"),
                          SearchDropDown(
                            title: "Country Code",
                            rxValue: countryCode,
                            items: HelperProvider.dialCodeList,
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Business Name"),
                          TextFormField(
                            controller: businessNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your business name"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Business phone No."),
                          TextFormField(
                            controller: businessNumberController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context).copyWith(
                                hintText: "Enter your business phone no."),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Business Email ID"),
                          TextFormField(
                            controller: businessEmailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your email id"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Business Website"),
                          TextFormField(
                            controller: businessWebsiteController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your website"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Business Address"),
                          TextFormField(
                            controller: businessAddressController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context).copyWith(
                                hintText: "Enter your business address"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("City/Town"),
                          TextFormField(
                            controller: cityController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your city name"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Postcode"),
                          TextFormField(
                            controller: postcodeController,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            decoration: textFieldDecoration(context)
                                .copyWith(hintText: "Enter your postal code"),
                          ),
                          const SizedBox(height: 20),
                          const TFTitle("Country"),
                          SearchDropDown(
                              title: "Country",
                              rxValue: country,
                              items: HelperProvider.countryList),
                          const SizedBox(height: 20),
                          const TFTitle("State"),
                          stateloading.isFalse
                              ? SearchDropDown(
                                  title: "State",
                                  rxValue: state,
                                  items: HelperProvider.stateList)
                              : Transform.scale(
                                  scale: 0.5,
                                  child: const CircularProgressIndicator()),
                          const SizedBox(height: 20),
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
                                        color: cardBG,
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
                                            final pickedfile =
                                                await ImagePicker().pickImage(
                                              source: ImageSource.gallery,
                                              imageQuality: 20,
                                            );
                                            if (pickedfile != null) {
                                              croppedImg = await imageCropper(
                                                  pickedfile);
                                            }
                                            setState(() {});
                                          },
                                          child: getImage(
                                              name: "ic_chat_menu_camera",
                                              type: "2",
                                              scale: 2)),
                                    )
                                  ],
                                ),
                              ],
                            ),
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
