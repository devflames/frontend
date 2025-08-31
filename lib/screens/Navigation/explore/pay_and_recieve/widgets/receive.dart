import 'dart:ui'; // For image creation from widget

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/dropdown_custom.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

class Receive extends StatefulWidget {
  const Receive({super.key});

  @override
  State<Receive> createState() => _ReceiveState();
}

class _ReceiveState extends State<Receive> {
  String defaultCoinValue = "BTC";
  List<String> currencyList = ["BTC", "ETH", "USDT", "MYBIZ"];

  String getWalletData() {
    if (defaultCoinValue == "BTC") {
      return UserProvider.userModel.value.userInfo!.wallets!.btc.toString();
    } else if (defaultCoinValue == "ETH") {
      return UserProvider.userModel.value.userInfo!.wallets!.eth.toString();
    } else if (defaultCoinValue == "USDT") {
      return UserProvider.userModel.value.userInfo!.wallets!.usdt.toString();
    } else if (defaultCoinValue == "MYBIZ") {
      return UserProvider.userModel.value.userInfo!.wallets!.mybiz.toString();
    } else {
      throw Exception('Invalid currency: $defaultCoinValue');
    }
  }

  Future<void> shareQrCodeAndText(String walletData) async {
    try {
      RenderRepaintBoundary boundary =
          qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 3.0);
      var byteData = await image.toByteData(format: ImageByteFormat.png);
      var pngBytes = byteData!.buffer.asUint8List();

      await Share.shareXFiles(
        [XFile.fromData(pngBytes, mimeType: 'image/png', name: 'qr_code.png')],
        text: 'Wallet Address: $walletData',
      );
    } catch (e) {
      print("Error sharing QR code: $e");
    }
  }

  final GlobalKey qrKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    String walletData = getWalletData();
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: Colors.purple),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RepaintBoundary(
                key: qrKey,
                child: Container(
                  color: whiteColor,
                  height: ht * 0.32,
                  width: wd * 0.68,
                  child: Padding(
                    padding: const EdgeInsets.all(28.0),
                    child: QrImageView(
                      data: walletData,
                      version: QrVersions.auto,
                      size: 200.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                walletData,
                style: const TextStyle(color: Colors.white),
              ),
              2.h10,
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        splashColor: Colors.grey,
                        splashRadius: 20,
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: walletData));
                          snakBar('Copied to clipboard!', context);
                        },
                        icon: const Icon(
                          Icons.copy,
                          color: whiteColor,
                          size: 30,
                        ),
                      ),
                      0.5.h10,
                      const Text(
                        "Copy",
                        style: TextStyle(color: whiteColor),
                      ),
                    ],
                  ),
                  2.w10,
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        splashColor: Colors.grey,
                        splashRadius: 20,
                        onPressed: () {
                          shareQrCodeAndText(walletData);
                        },
                        icon: const Icon(
                          Icons.share,
                          color: whiteColor,
                          size: 30,
                        ),
                      ),
                      0.5.h10,
                      const Text(
                        "Share",
                        style: TextStyle(color: whiteColor),
                      ),
                    ],
                  ),
                ],
              ),
              2.h10,
              MyDropDown(
                textColor: whiteColor,
                fillColor: blackColor,
                onChange: (val) {
                  setState(() {
                    defaultCoinValue = val!;
                  });
                },
                array: currencyList,
                defaultValue: defaultCoinValue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
