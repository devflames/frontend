import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/widgets/image_picer_area.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import '../../../utils/constants/color_const.dart';
import '../../../utils/widgets/blurry_scaffold.dart';

///
/// Created by Auro on 11/07/24
///

class UploadDocumentPage extends StatefulWidget {
  static const routeName = "/upload-documents";

  const UploadDocumentPage({super.key});

  @override
  State<UploadDocumentPage> createState() => _UploadDocumentPageState();
}

class _UploadDocumentPageState extends State<UploadDocumentPage> {
  File? frontImage;
  File? backImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurryScaffold(
        child: Column(
          children: [
            AppBar(
              backgroundColor: appbarColor,
              centerTitle: true,
              title: const Text(
                "Upload Photo",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Front",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ImagePickerArea(
                      selectedImage: frontImage,
                      onImageChanged: (c) {
                        setState(() {
                          frontImage = c;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Rear",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ImagePickerArea(
                      selectedImage: backImage,
                      onImageChanged: (c) {
                        setState(() {
                          backImage = c;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: AppPrimaryButton(
                      child: const Text("Save"),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
