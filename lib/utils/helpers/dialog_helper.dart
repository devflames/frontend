///
/// Created by Auro on 11/07/24
///

import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_small_button.dart';

showAppDialog(
    {String title = '',
    String? description,
    String positiveText = 'Yes',
    String negativeText = 'Cancel',
    VoidCallback? positiveCallback,
    Color? buttonColor,
    VoidCallback? negativeCallBack}) {
  double width = Get.width;
  double height = Get.height;
  return Get.dialog(
    Center(
      child: SizedBox(
        height: 300,
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Card(
            color: Colors.white,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                          color: Colors.black.withOpacity(
                            0.5,
                          ),
                        ),
                        onPressed: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSmallFilledButton(
                      color: buttonColor ?? primaryColor,
                      title: "Yes",
                      onTap: positiveCallback ?? () {},
                    ),
                    const SizedBox(width: 30),
                    AppSmallFilledButton(
                      color: buttonColor ?? primaryColor,
                      title: "No",
                      onTap: negativeCallBack ??
                          () {
                            Get.back();
                          },
                    ),
                  ],
                ),
                const Spacer(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  if (Platform.isAndroid) {
    Get.dialog(CupertinoAlertDialog(
      title: Text(title),
      content: description != null ? Text(description) : null,
      actions: [
        CupertinoDialogAction(
          child: const Text('No'),
          onPressed: negativeCallBack ??
              () {
                Get.back();
              },
        ),
        CupertinoDialogAction(
          child: const Text('Yes'),
          onPressed: positiveCallback ?? () {},
        ),
      ],
    ));
  } else {
    Get.dialog(CupertinoAlertDialog(
      title: Text(title),
      content: description != null ? Text(description) : null,
      actions: [
        CupertinoDialogAction(
          child: const Text('No'),
          onPressed: negativeCallBack ??
              () {
                Get.back();
              },
        ),
        CupertinoDialogAction(
          child: const Text('Yes'),
          onPressed: positiveCallback ?? () {},
        ),
      ],
    ));
  }
}
