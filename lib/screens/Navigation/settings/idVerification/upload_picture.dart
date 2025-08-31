import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';

class UploadPicture extends StatefulWidget {
  final String type;
  const UploadPicture({super.key, required this.type});

  @override
  State<UploadPicture> createState() => _UploadPictureState();
}

class _UploadPictureState extends State<UploadPicture> {
  File? frontImg;
  File? backImg;
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(width: 2, color: borderColor)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              "Upload Pictures",
              style: appbarHeading.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              1.h10,
              Align(
                alignment: Alignment.center,
                child: Text(
                  widget.type,
                  style: const TextStyle(
                    color: whiteColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              3.h10,
              const Text(
                "Front",
                style: TextStyle(color: whiteColor, fontSize: 16),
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
                    height: 220,
                    width: double.infinity,
                    child: frontImg != null
                        ? Image.file(
                            frontImg!,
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
                            frontImg = await imageCropper(pickedfile);
                          }
                          setState(() {});
                        },
                        child: getImage(name: "ic_chat_menu_camera", type: "2", scale: 2)),
                  )
                ],
              ),
              3.h10,
              const Text(
                "Rear",
                style: TextStyle(color: whiteColor, fontSize: 16),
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
                    height: 220,
                    width: double.infinity,
                    child: backImg != null
                        ? Image.file(
                            backImg!,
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
                            backImg = await imageCropper(pickedfile);
                          }
                          setState(() {});
                        },
                        child: getImage(name: "ic_chat_menu_camera", type: "2", scale: 2)),
                  )
                ],
              ),
              2.h10,
              MyButton(
                borderRadius: 10,
                width: double.infinity,
                shadow: false,
                ontap: () {},
                text: "SAVE",
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
