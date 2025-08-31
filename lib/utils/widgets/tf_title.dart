import 'package:flutter/material.dart';

///
/// Created by Auro on 04/07/24
///

class TFTitle extends StatelessWidget {
  final String text;

  const TFTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
        ),
      ),
    );
  }
}
