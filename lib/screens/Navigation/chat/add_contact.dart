import 'dart:io';

import 'package:flutter/material.dart';
// import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pinksurfing/provider/contacts_provider.dart';
import 'package:pinksurfing/screens/Navigation/dashboard/dashboard_page.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:pinksurfing/utils/widgets/dropdown_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';

import '../../../utils/constants/textstyles.dart';

class AddContact extends StatefulWidget {
  final bool isBusiness;
  bool isPaychat;
  AddContact({super.key, required this.isBusiness, this.isPaychat = false});

  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {
  String contactType = "Email";
  final TextEditingController dataController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        autoImplyLeading: true,
        title: 'Add Contact',
      ),
      body: BlurryScaffold(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                1.h10,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Select Type",
                      style: normalText.copyWith(fontWeight: FontWeight.w400),
                    ),
                    1.h10,
                    widget.isPaychat
                        ? Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Ps Pay Id',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.5),
                                  ),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 30,
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ],
                            ),
                          )
                        : MyDropDown(
                            fillColor: Colors.white.withOpacity(0.05),
                            textColor: Colors.white.withOpacity(0.5),
                            defaultValue: contactType,
                            onChange: (v) {
                              setState(() {
                                contactType = v!;
                              });
                            },
                            array: const ["Email", "Mobile Number"],
                          ),
                  ],
                ),
                3.h10, // Space between dropdown and next section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.isPaychat
                          ? 'Ps Pay id'
                          : contactType == "Email"
                              ? "Email"
                              : "Mobile Number",
                      style: normalText.copyWith(fontWeight: FontWeight.w400),
                    ),
                    1.h10,
                    CustomTextfield(
                      padding: const EdgeInsets.all(0),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 5),
                      style: textFieldStyle.copyWith(color: Colors.white),
                      borderRadius: 10,
                      border: false,
                      shadow: false,
                      fillcolor: Colors.white.withOpacity(0.05),
                      height: 50,
                      controller: dataController,
                      onChanged: (v) {},
                      hint: widget.isPaychat
                          ? 'Enter pspay id'
                          : contactType == "Email"
                              ? "Email"
                              : "Mobile Number",
                    ),
                  ],
                ),
                20.h10, // Spacer alternative
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppPrimaryButton(
                      onPressed: () async {
                        await ContactsProvider.addContact(
                          context: context,
                          isBusiness: widget.isBusiness,
                          contactEmail: dataController.text,
                          isPaychat: widget.isPaychat,
                        ).then((value) {
                          if (value) {
                            pushReplacementRoute(context, DashboardPage.routeName);
                          }
                        });
                      },
                      child: const Text("Add to Contact"),
                    ),
                    5.h10, // Space between buttons
                    Align(
                      alignment: Alignment.center,
                      child: Text("-OR-",
                          style: appbarHeading.copyWith(
                              fontSize: 20, fontStyle: FontStyle.italic)),
                    ),
                    5.h10, // Space between "-OR-" and the next button
                    AppPrimaryButton(
                      onPressed: () async {
                        Navigator.push(context,
                                MaterialPageRoute(builder: (_) => QRScanner()))
                            .then((result) {
                          if (result != null) {
                            dataController.text =
                                result; // Update the text field with scanned data
                          }
                        });
                        // await ContactsProvider.addContact(
                        //   context: context,
                        //   isBusiness: widget.isBusiness,
                        //   contactEmail: dataController.text,
                        //   isPaychat: widget.isPaychat,
                        // ).then((value) {
                        //   if (value) {
                        //     pushReplacementRoute(context, "/navigation");
                        //   }
                        // });
                      },
                      child: const Text("Scan a QR"),
                    ),
                    2.h10, // Space between buttons
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class QRScanner extends StatefulWidget {
  @override
  _QRScannerState createState() => _QRScannerState();
}

class _QRScannerState extends State<QRScanner> {
  // QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  @override
  void dispose() {
    // controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR Code")),
      body: Stack(
        children: [
          // QRView(
          //   key: qrKey,
          //   onQRViewCreated: _onQRViewCreated,
          // ),
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: primaryColor, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Align QR code here',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FloatingActionButton(
                  onPressed: () async {
                    final pickedFile = await ImagePicker().pickImage(
                      source: ImageSource.gallery,
                    );

                    if (pickedFile != null) {
                      final File file = File(pickedFile.path);
                      // await scanQRFromFile(file, context);
                    }
                  },
                  child: const Icon(Icons.photo),
                ),
                FloatingActionButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.close),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // void _onQRViewCreated(QRViewController controller) {
  //   setState(() {
  //     this.controller = controller;
  //   });
  //   controller.scannedDataStream.listen((scanData) {
  //     Navigator.pop(context, scanData.code);
  //   });
  // }

  // Future<void> scanQRFromFile(File file, BuildContext context) async {
  //   final inputImage = InputImage.fromFile(file);
  //   final barcodeScanner = GoogleMlKit.vision.barcodeScanner();
  //   final barcodes = await barcodeScanner.processImage(inputImage);

  //   if (barcodes.isNotEmpty) {
  //     Navigator.pop(context, barcodes[0].displayValue);
  //   }
  // }
}
