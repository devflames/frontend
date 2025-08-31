import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/explore/create_invoice/create_invoice_page.dart';
import 'package:pinksurfing/screens/Navigation/explore/pay_and_recieve/pay_and_receive_page.dart';
import 'package:pinksurfing/screens/Navigation/explore/widgets/FeatureTile.dart';
import 'package:pinksurfing/utils/global.dart';

///
/// Created by Auro on 07/07/24
///

class ExploreFragment extends StatelessWidget {
  const ExploreFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      children: [
        Row(
          children: [
            Expanded(
              child: FeatureTile(
                title: "Pay and Receive",
                onTap: () {
                  pushRoute(context, PayAndReceivePage.routeName);
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: FeatureTile(
                title: "Create Invoice",
                onTap: () {
                  pushRoute(context, CreateInvoicePage.routeName);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Deposit and Withdraw",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Shopping Mall and Marketplace",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Sell Item / Create your shop",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Trade Arena",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Healthcare",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Video",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Game: V Juris Forces",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Gigs/Freelance",
          onTap: () {},
        ),
        const SizedBox(height: 25),
        FeatureTile(
          title: "Job Posting",
          onTap: () {},
        ),
      ],
    );
  }
}
