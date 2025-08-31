///
/// Created by Auro on 04/07/24
///

import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

class AppPrimaryButton extends StatefulWidget {
  const AppPrimaryButton({
    required this.child,
    Key? key,
    this.onPressed,
    this.height,
    this.width,
    this.color,
    this.shape,
    this.padding,
    this.radius,
    this.gradient = true,
    this.textStyle,
    this.isIconNeeded = true,
  }) : super(key: key);

  final ShapeBorder? shape;
  final Widget child;
  final VoidCallback? onPressed;
  final double? height, width, radius;
  final Color? color;
  final EdgeInsets? padding;
  final TextStyle? textStyle;
  final bool gradient;
  final bool isIconNeeded;

  @override
  AppPrimaryButtonState createState() => AppPrimaryButtonState();
}

class AppPrimaryButtonState extends State<AppPrimaryButton> {
  bool _isLoading = false;

  void showLoader() {
    setState(() {
      _isLoading = true;
    });
  }

  void hideLoader() {
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final double width = widget.width ??
        (MediaQuery.of(context).size.width > 400
            ? 400
            : MediaQuery.of(context).size.width);
    return _isLoading
        ? const Center(child: CircularProgressIndicator(color: primaryColor))
        : Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: widget.color ?? primaryColor,
              borderRadius: BorderRadius.circular(widget.radius ?? 14),
              gradient: buttonGradient,
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: Size(width, 55),
                foregroundColor: Colors.white,
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: widget.padding ??
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 48),
                textStyle: widget.textStyle ??
                    const TextStyle(
                      fontSize: 18,
                      fontFamily: 'Metropolis',
                      letterSpacing: 1.4,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      shadows: [],
                    ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(widget.radius ?? 10),
                ),
              ),
              onPressed: widget.onPressed,
              child: widget.child,
            ),
          );
  }
}
