import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/screens/Navigation/explore/create_invoice/widgets/invoice_qr_scan.dart';
import 'package:pinksurfing/screens/Navigation/explore/create_invoice/widgets/invoice_top_card.dart';
import 'package:pinksurfing/screens/Navigation/explore/create_invoice/widgets/invoice_total.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';

///
/// Created by Auro on 14/07/24
///

class CreateInvoicePage extends StatefulWidget {
  static const routeName = "/create-invoice";

  const CreateInvoicePage({super.key});

  @override
  State<CreateInvoicePage> createState() => _CreateInvoicePageState();
}

class _CreateInvoicePageState extends State<CreateInvoicePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarColor,
        centerTitle: true,
        title: const Text(
          "Create Invoice",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: BlurryScaffold(
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            const InvoiceTopCard(),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              decoration: BoxDecoration(
                color: cardBG,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TFTitle("To"),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration:
                              textFieldDecoration(context, alwaysBorder: true)
                                  .copyWith(
                            fillColor: Colors.black,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      const DollarCard(),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const TFTitle("Quantity"),
                      TextField(
                        decoration: textFieldDecoration(
                          context,
                          alwaysBorder: true,
                        ).copyWith(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      const TFTitle("Details"),
                      TextField(
                        decoration: textFieldDecoration(
                          context,
                          alwaysBorder: true,
                        ).copyWith(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      const TFTitle("Price/Unit"),
                      TextField(
                        decoration: textFieldDecoration(
                          context,
                          alwaysBorder: true,
                        ).copyWith(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Container(
                  padding: const EdgeInsets.all(10.0),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    border: GradientBoxBorder(
                      gradient: borderGradient,
                      width: 1,
                    ),
                  ),
                  child: const Icon(Icons.add),
                )
              ],
            ),
            const SizedBox(height: 20),
            const TFTitle("Description"),
            TextField(
              minLines: 2,
              maxLines: 4,
              decoration:
                  textFieldDecoration(context, alwaysBorder: true).copyWith(
                fillColor: Colors.black,
              ),
            ),
            const SizedBox(height: 30),
            const InvoiceTotal(),
            const SizedBox(height: 20),
            const InvoiceQrScan(),
          ],
        ),
      ),
    );
  }
}
