import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

///
/// Created by Auro on 14/07/24
///

class InvoiceQrScan extends StatelessWidget {
  const InvoiceQrScan({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          height: 100,
          width: 100,
          child: QrImageView(
            // data: UserProvider.userModel.value.userInfo!.wallets!.eth
            //     .toString(),
            data: "F weewewewewu",
            version: QrVersions.auto,
            size: 200.0,
          ),
        ),
        const SizedBox(height: 30),
        //C_ELE 6
        Image.asset(
          'assets/images/banner_placeholder.png',
        ), // Add this line
      ],
    );
  }
}
