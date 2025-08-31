import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';
import '../../../../../utils/constants/color_const.dart';

///
/// Created by Auro on 14/07/24
///

class InvoiceTotal extends StatelessWidget {
  const InvoiceTotal({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          flex: 2,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: Text("Discount")),
                  Text("0"),
                ],
              ),
              Divider(),
              Row(
                children: [
                  Expanded(child: Text("Shipping Handle")),
                  Text("0"),
                ],
              ),
              Divider(),
              Row(
                children: [
                  Expanded(child: Text("Text")),
                  Text("0"),
                ],
              ),
              Divider(),
            ],
          ),
        ),
        Expanded(
          child: Column(
            children: [
              TFTitle("Total"),
              DollarCard(),
              SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }
}

class DollarCard extends StatelessWidget {
  const DollarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: const GradientBoxBorder(
          gradient: borderGradient,
          width: 1,
        ),
      ),
      child: const Text(r"$0"),
    );
  }
}
