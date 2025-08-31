import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

class MyButton extends StatefulWidget {
  final void Function()? ontap;
  final bool shadow;
  final double borderRadius;
  final String text;
  final Color color;
  final double height;
  final double width;
  final double fontSize;
  const MyButton({
    super.key,
    required this.ontap,
    required this.text,
    this.color = primaryColor,
    this.height = 60,
    this.width = 200,
    this.shadow = true,
    this.borderRadius = 10,
    this.fontSize = 20,
  });

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        color: widget.color,
        boxShadow: !widget.shadow
            ? []
            : [
                BoxShadow(
                  // color: Color(0xff5b5b5b),
                  color: whiteColor.withOpacity(0.8),
                  offset: const Offset(-2, -2),
                  blurRadius: 2,
                  spreadRadius: 0.0,
                ),
                const BoxShadow(
                  color: Color(0xff0b0b0b),
                  offset: Offset(1, 1),
                  blurRadius: 2,
                  spreadRadius: 0.0,
                ),
              ],
      ),
      child: ElevatedButton(
        onPressed: widget.ontap,
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(widget.color),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
            ),
          ),
        ),
        child: Text(
          widget.text,
          style: TextStyle(
            fontFamily: 'Metropolis',
            fontSize: widget.fontSize,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
