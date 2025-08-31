import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:ui';

import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pinksurfing/screens/Navigation/business_details/widgets/business_flip_card.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_swap_widget.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:share_plus/share_plus.dart';

import '../../../utils/helpers/snackbar_helper.dart';

///
/// Created by Auro on 14/07/24
///

class BusinessCardPage extends StatefulWidget {
  static const routeName = "/business-card-page";

  const BusinessCardPage({super.key});

  @override
  State<BusinessCardPage> createState() => _BusinessCardPageState();
}

class _BusinessCardPageState extends State<BusinessCardPage> {
  final FlipCardController controller = FlipCardController();
  GlobalKey qrKey = GlobalKey();

  Future<void> _downloadQRCode() async {
    try {
      // RenderRepaintBoundary boundary =
      //     qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      // ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      // ByteData? byteData =
      //     await image.toByteData(format: ui.ImageByteFormat.png);
      // final Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final String path = '${directory.path}/qr_code.png';
      File imgFile = File(path);
      // await imgFile.writeAsBytes(pngBytes);

      // Save the image to the gallery
      // final result = await ImageGallerySaver.saveFile(path);
      // if (result['isSuccess'] == true) {
      //   SnackBarHelper.show('QR Code saved to gallery!');
      // } else {
      //   SnackBarHelper.show('Failed to save the QR Code!');
      // }
    } catch (e) {
      SnackBarHelper.show('Failed to save QR Code: $e');
    }
  }

  Future<void> shareQrCode() async {
    try {
      // RenderRepaintBoundary boundary =
      //     qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      // var image = await boundary.toImage(pixelRatio: 3.0);
      // var byteData = await image.toByteData(format: ImageByteFormat.png);
      // var pngBytes = byteData!.buffer.asUint8List();

      // await Share.shareXFiles(
      //   [XFile.fromData(pngBytes, mimeType: 'image/png', name: 'qr_code.png')],
      //   // text: 'Wallet Address: $walletData',
      // );
    } catch (e) {
      print("Error sharing QR code: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurryScaffold(
        child: Column(
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              titleSpacing: 0,
              actions: [
                IconButton(
                  onPressed: () {
                    shareQrCode();
                  },
                  icon: const Icon(
                    Icons.share,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
              ],
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      BusinessFlipCard(
                        controller: controller,
                        qrKey: qrKey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: SwapButton(
                          onTap: () {
                            controller.toggleCard();
                          },
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: AppPrimaryButton(
                      child: const Text("Download"),
                      onPressed: () {
                        _downloadQRCode();
                      },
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
