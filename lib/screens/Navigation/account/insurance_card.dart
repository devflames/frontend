import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';

class InsuranceCard extends StatefulWidget {
  const InsuranceCard({super.key});

  @override
  State<InsuranceCard> createState() => _InsuranceCardState();
}

class _InsuranceCardState extends State<InsuranceCard> {
  File? front;
  File? rear;
  RxString expirationDate = "Not Selected".obs;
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
              Center(
                child: Text(
                  "Insurance Card",
                  style: appbarHeading.copyWith(fontSize: 18),
                ),
              ),
              1.h10,
              1.h10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Expiration Date",
                    style: TextStyle(color: whiteColor),
                  ),
                  0.5.h10,
                  Container(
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
                            expirationDate.value,
                            style: const TextStyle(color: Colors.black),
                          ),
                        ),
                        IconButton(
                          onPressed: () async {
                            final selected = await selectDate(context);
                            setState(() {
                              expirationDate.value = selected;
                            });
                          },
                          icon: const Icon(
                            Icons.calendar_today_outlined,
                            color: Colors.lightBlue,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              1.h10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Front",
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
                    "Rear",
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
