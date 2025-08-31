import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/upload_document_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/widgets/id_tile.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

import '../../../utils/constants/color_const.dart';

///
/// Created by Auro on 10/07/24
///

class DocumentVerificationPage extends StatefulWidget {
  static const routeName = "/document-verification";

  const DocumentVerificationPage({super.key});

  @override
  State<DocumentVerificationPage> createState() =>
      _DocumentVerificationPageState();
}

class _DocumentVerificationPageState extends State<DocumentVerificationPage> {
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
                "Document Verification",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    const Text(
                      "Select ID Type",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: IDCard(
                            title: "Passport",
                            onTap: () {
                              pushRoute(context, UploadDocumentPage.routeName);
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: IDCard(
                            title: "Aadhar",
                            onTap: () {
                              pushRoute(context, UploadDocumentPage.routeName);
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: IDCard(
                            title: "PAN Card",
                            onTap: () {
                              pushRoute(context, UploadDocumentPage.routeName);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Your photo ID and actions captured during the ID verification process may constitute data. Please see our Privacy Policy for more information about how we store and use your biometric data.",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    const Center(
                      child: Text(
                        "Select ID type to proceed",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
