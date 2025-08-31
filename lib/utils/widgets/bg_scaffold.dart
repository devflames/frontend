import 'package:flutter/material.dart';

class BgScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final String assetName;
  const BgScaffold(
      {super.key,
      this.appBar,
      this.body,
      this.assetName = "assets/images/bg.webp"});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Image.asset(
          assetName,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: Colors.transparent,
          appBar: appBar,
          body: body,
        )
      ],
    );
  }
}
