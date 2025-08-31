import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/widgets/tf_title.dart';

///
/// Created by Auro on 14/07/24
///

class BusinessConnections extends StatelessWidget {
  final String title;

  const BusinessConnections({
    super.key,
    this.title = "",
  });

  @override
  Widget build(BuildContext context) {
    const names = [
      "Ace",
      "Spade",
      "Cherry",
      "Blad",
      "Demon",
      "Devil",
      "Ace",
      "Spade",
      "Cherry",
      "Blad"
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TFTitle(title),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          decoration: BoxDecoration(
            color: cardBG,
            borderRadius: BorderRadius.circular(12),
          ),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: names.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 1.1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (c, i) => Column(
              children: [
                Expanded(
                  child: Image.network(
                    "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                const SizedBox(height: 4),
                Text(names[i]),
              ],
            ),
          ),
        )
      ],
    );
  }
}
