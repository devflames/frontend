import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 04/07/24
///

class BlurryScaffold extends StatelessWidget {
  final Widget? child;

  const BlurryScaffold({
    super.key,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              color: scaffoldBgColor,
            ),
          ),
        ),
        const Positioned(
          top: 100,
          right: -80,
          child: BlurryDots(
            color: Color(0xff8B33FE),
          ),
        ),
        const Positioned(
          top: 400,
          left: -160,
          child: BlurryDots(
            color: Color(0xff8B33FE),
          ),
        ),
        // Blurred effect
        BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 16,
            sigmaY: 16,
          ),
          // blendMode: BlendMode.overlay,
          child: Container(
            color: Colors.black.withOpacity(0.5),
          ),
        ),
        Positioned.fill(child: child ?? const SizedBox()),
      ],
    );
  }
}

class BlurryDots extends StatelessWidget {
  final Color color;

  const BlurryDots({Key? key, this.color = Colors.white}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: 400,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.5),
        gradient: RadialGradient(
          center: Alignment.center,
          colors: [color, color.withOpacity(0.4), Colors.transparent],
          // focalRadius: -100
        ),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.0),
          ),
        ),
      ),
    );
  }
}
