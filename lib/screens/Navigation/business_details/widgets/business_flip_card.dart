import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/flipcard_custom.dart';
import 'package:qr_flutter/qr_flutter.dart';

///
/// Created by Auro on 14/07/24
///

class BusinessFlipCard extends StatefulWidget {
  final FlipCardController? controller;
  final GlobalKey qrKey;

  const BusinessFlipCard({
    super.key,
    this.controller,
    required this.qrKey,
  });

  @override
  State<BusinessFlipCard> createState() => _BusinessFlipCardState();
}

class _BusinessFlipCardState extends State<BusinessFlipCard> {
  // Global key to capture the widget

  // Future<void> _downloadQRCode() async {
  //   try {
  //     RenderRepaintBoundary boundary =
  //         qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
  //     ui.Image image = await boundary.toImage(pixelRatio: 3.0);
  //     ByteData? byteData =
  //         await image.toByteData(format: ui.ImageByteFormat.png);
  //     final Uint8List pngBytes = byteData!.buffer.asUint8List();
  //
  //     final directory = await getTemporaryDirectory();
  //     final String path = '${directory.path}/qr_code.png';
  //     File imgFile = File(path);
  //     await imgFile.writeAsBytes(pngBytes);
  //
  //     // Save the image to the gallery
  //     final result = await ImageGallerySaver.saveFile(path);
  //     if (result['isSuccess'] == true) {
  //       SnackBarHelper.show('QR Code saved to gallery!');
  //     } else {
  //       SnackBarHelper.show('Failed to save the QR Code!');
  //     }
  //   } catch (e) {
  //     SnackBarHelper.show('Failed to save QR Code: $e');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return CustomFlipCard(
      controller: widget.controller,
      front: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.all(20),
        // height: 250,
        decoration: BoxDecoration(
          color: cardBG,
          border: const GradientBoxBorder(gradient: borderGradient, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: CircleAvatar(
                      radius: 35,
                      child: Image.network(
                        "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${UserProvider.userModel.value.userInfo!.firstName} ${UserProvider.userModel.value.userInfo!.lastName}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  RepaintBoundary(
                    // Wrap the QR code with RepaintBoundary
                    key: widget.qrKey, // Assign a key to capture the widget
                    child: Container(
                      color: primaryColor,
                      height: 80,
                      width: 80,
                      child: QrImageView(
                        data: UserProvider.userModel.value.userInfo!.email
                            .toString(),
                        version: QrVersions.auto,
                        padding: const EdgeInsets.all(6),
                        size: 200.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              flex: 4,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconText(
                    icon: Icons.location_on_outlined,
                    value:
                        UserProvider.userModel.value.userInfo!.streetAddress ??
                            "800 west EL California, mountain, California, ",
                  ),
                  const SizedBox(height: 16),
                  IconText(
                    icon: Icons.call,
                    value: UserProvider.userModel.value.userInfo!.phone
                            .toString()
                            .isEmpty
                        ? "+10 987654323 "
                        : UserProvider.userModel.value.userInfo!.phone
                            .toString(),
                  ),
                  const SizedBox(height: 16),
                  IconText(
                    icon: Icons.email_outlined,
                    value: UserProvider.userModel.value.userInfo!.email ??
                        "xyz@gmail.com",
                  ),
                  const SizedBox(height: 16),
                  const IconText(
                    icon: Icons.web,
                    value: "www.xyz.com",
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

class IconText extends StatelessWidget {
  final String? value;
  final dynamic icon;

  const IconText({
    super.key,
    this.icon,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon ?? Icons.add,
          color: Colors.grey,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            "$value",
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
