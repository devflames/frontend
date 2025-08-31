import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pinksurfing/provider/helper_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/helpers/search_dialog.dart';

class HealthPassport extends StatefulWidget {
  const HealthPassport({super.key});

  @override
  State<HealthPassport> createState() => _HealthPassportState();
}

class _HealthPassportState extends State<HealthPassport> {
  File? front;
  File? rear;
  RxString state = "".obs;

  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      await HelperProvider.getCountryList(context);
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
          preferredSize: const Size.fromHeight(60),
          child: Container(
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              "Upload Pictures",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                // height: 150,
                decoration: BoxDecoration(
                  color: const Color(0xFF1B1A26),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Covid",
                      style: normalText.copyWith(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    1.h10,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Select State",
                          style: TextStyle(color: whiteColor),
                        ),
                        0.5.h10,
                        Obx(
                          () => InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return CustomDialog(
                                    rxValue: state,
                                    items: HelperProvider.countryList.toList(),
                                  );
                                },
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: whiteColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              height: 50,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(state.value),
                                  const Icon(Icons.keyboard_arrow_down_rounded),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    1.h10,
                    Container(
                      alignment: Alignment.centerRight,
                      height: 30,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: const MaterialStatePropertyAll(indicatorColor),
                          shape:
                              MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          "Go",
                          style: normalText.copyWith(fontSize: 12),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "1st - Dose",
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
                        child: front != null
                            ? Image.file(
                                front!,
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
                                front = await imageCropper(pickedfile);
                              }
                              setState(() {});
                            },
                            child: getImage(name: "ic_chat_menu_camera", type: "2", scale: 2)),
                      )
                    ],
                  ),
                ],
              ),
              1.h10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "2nd - Dose",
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
                        child: rear != null
                            ? Image.file(
                                rear!,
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
                                rear = await imageCropper(pickedfile);
                              }
                              setState(() {});
                            },
                            child: getImage(name: "ic_chat_menu_camera", type: "2", scale: 2)),
                      )
                    ],
                  ),
                ],
              ),
              2.h10,
              MyButton(
                borderRadius: 10,
                width: double.infinity,
                shadow: false,
                ontap: () async {},
                text: "UPLOAD",
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
