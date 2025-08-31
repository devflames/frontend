import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/photo_chooser.dart';

///
/// Created by Auro on 11/07/24
///

class ImagePickerArea extends StatelessWidget {
  final dynamic selectedImage;
  final Function(dynamic c)? onImageChanged;

  const ImagePickerArea({
    super.key,
    this.onImageChanged,
    this.selectedImage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: () async {
          final result = await Get.bottomSheet(
            const PhotoChooser(),
            backgroundColor: appbarColor,
          );
          if (result != null) {
            onImageChanged?.call(result);
          }
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: cardBG,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: selectedImage != null
                    ? Image.file(selectedImage)
                    : const Center(
                        child: Text("Click to choose"),
                      ),
              ),
            ),
            const Positioned(
              bottom: 16,
              right: 16,
              child: Icon(Icons.camera_alt_rounded),
            )
          ],
        ),
      ),
    );
  }
}
