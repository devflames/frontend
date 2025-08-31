import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/settings/idVerification/upload_picture.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class IdentityVerification extends StatefulWidget {
  const IdentityVerification({super.key});

  @override
  State<IdentityVerification> createState() => _IdentityVerificationState();
}

class _IdentityVerificationState extends State<IdentityVerification> {
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              "Document Verification",
              style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            1.h10,
            Text(
              "Select ID type",
              style: normalText.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            1.h10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UploadPicture(
                          type: "Passport",
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(defaultPadding),
                    ),
                    height: 170,
                    width: wd * 0.3,
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(
                          Icons.file_present_rounded,
                          size: 120,
                          color: Colors.purple,
                        ),
                        Text("Passport"),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UploadPicture(
                          type: "Driving Licence",
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(defaultPadding),
                    ),
                    height: 170,
                    width: wd * 0.3,
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(
                          Icons.file_present_rounded,
                          size: 120,
                          color: Colors.purple,
                        ),
                        Text("Driver Licence"),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UploadPicture(
                          type: "National ID Card",
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(defaultPadding),
                    ),
                    height: 170,
                    width: wd * 0.3,
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(
                          Icons.file_present_rounded,
                          size: 120,
                          color: Colors.purple,
                        ),
                        Text(
                          "National ID Card",
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            2.h10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "Your photo ID and actions captured during the ID verifiction process may constitute data. Please see our Privacy Policy for more information about how we store and use your biometric data.",
                style: normalText.copyWith(fontSize: 14, fontWeight: FontWeight.w300),
                textAlign: TextAlign.center,
              ),
            ),
            3.h10,
            Text(
              "Select ID type to proceed",
              style: normalText.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
