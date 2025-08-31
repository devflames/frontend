import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

class CustomTextfield extends StatefulWidget {
  final bool shadow;
  final TextEditingController controller;
  final Function(String) onChanged;
  final String hint;
  final TextInputType? inputType;
  final EdgeInsetsGeometry? padding;
  final List<TextInputFormatter>? inputFormatters;
  final bool? isObsecure;
  final Widget? suffix;
  final Widget? prefix;
  final double height;
  final Color fillcolor;
  final double borderRadius;
  final FocusNode? focusNode;
  final TextStyle style;
  final EdgeInsetsGeometry? margin;
  // final EdgeInsetsGeometry? margin;
  final bool border;
  final EdgeInsetsGeometry? contentPadding;

  const CustomTextfield(
      {super.key,
      required this.controller,
      required this.onChanged,
      required this.hint,
      this.inputType,
      this.padding,
      this.contentPadding,
      this.inputFormatters,
      this.isObsecure,
      this.suffix,
      this.height = 50,
      this.fillcolor = textfieldFillColor,
      this.borderRadius = 30,
      this.focusNode,
      this.prefix,
      this.shadow = true,
      this.border = true,
      this.margin,
      this.style = const TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 17,
        fontFamily: 'Metropolis',
        color: whiteColor,
      )});

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding ?? const EdgeInsets.only(left: 30, right: 10),
      child: Container(
        decoration: BoxDecoration(
          color: widget.fillcolor,
          border: widget.border
              ? Border.all(color: borderColor)
              : Border.all(width: 0),
          borderRadius: BorderRadius.circular(widget.borderRadius),
          boxShadow: widget.shadow
              ? [
                  BoxShadow(
                    color: whiteColor.withOpacity(0.8),
                    offset: const Offset(-2, -2),
                    blurRadius: 1,
                    spreadRadius: 0,
                  ),
                  const BoxShadow(
                    color: blackColor,
                    offset: Offset(2, 2),
                    blurRadius: 1,
                    spreadRadius: 0,
                  ),
                ]
              : [],
        ),
        padding:
            widget.contentPadding ?? const EdgeInsets.fromLTRB(10, 0, 5, 10),
        height: widget.height,
        child: Align(
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextFormField(
                  cursorHeight: 25,
                  textAlignVertical: TextAlignVertical.center,
                  // textAlign: TextAlign.center,
                  focusNode: widget.focusNode,
                  obscureText: widget.isObsecure ?? false,
                  onChanged: widget.onChanged,
                  controller: widget.controller,
                  inputFormatters: widget.inputFormatters ?? [],
                  style: widget.style,
                  keyboardType: widget.inputType ?? TextInputType.text,
                  decoration: InputDecoration(
                      constraints: const BoxConstraints(minHeight: 45),
                      contentPadding: const EdgeInsets.symmetric(vertical: 2),
                      prefixIcon: widget.prefix,
                      alignLabelWithHint: true,
                      hintStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                      isDense: true,
                      fillColor: textfieldFillColor,
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: widget.suffix,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius:
                            BorderRadius.circular(widget.borderRadius),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius:
                            BorderRadius.circular(widget.borderRadius),
                      ),
                      border: InputBorder.none,
                      // hintText: widget.hint,
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      label: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          widget.hint,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      )),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    // Padding(
    //   padding: widget.margin ?? const EdgeInsets.symmetric(horizontal: 10),
    //   child: Container(
    //     alignment: Alignment.center,
    //     padding: widget.margin ?? const EdgeInsets.symmetric(horizontal: 10),
    //     // height: widget.height,
    //     // padding: const EdgeInsets.symmetric(horizontal: 5),
    //     decoration: BoxDecoration(
    //       color: widget.fillcolor,
    //       border: Border.all(color: borderColor),
    //       borderRadius: BorderRadius.circular(widget.borderRadius),
    //       boxShadow: widget.shadow
    //           ? [
    //               BoxShadow(
    //                 // color: Color(0xff5b5b5b),
    //                 color: whiteColor.withOpacity(0.8),
    //                 offset: const Offset(-2, -2),
    //                 blurRadius: 2,
    //                 spreadRadius: 0.0,
    //               ),
    //               const BoxShadow(
    //                 color: Color(0xff0b0b0b),
    //                 offset: Offset(1, 1),
    //                 blurRadius: 2,
    //                 spreadRadius: 0.0,
    //               ),
    //             ]
    //           : [],
    //     ),
    //     child: Row(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       crossAxisAlignment: CrossAxisAlignment.center,
    //       children: [
    //         Expanded(
    //             child: TextFormField(
    //           // cursorHeight: 20,
    //           focusNode: widget.focusNode,
    //           obscureText: widget.isObsecure ?? false,
    //           onChanged: widget.onChanged,
    //           controller: widget.controller,
    //           inputFormatters: widget.inputFormatters ?? [],
    //           style: widget.style,
    //           keyboardType: widget.inputType ?? TextInputType.text,
    //           decoration: InputDecoration(
    //             contentPadding: widget.padding ?? const EdgeInsets.symmetric(vertical: 10),
    //             prefixIcon: widget.prefix,
    //             hintStyle: const TextStyle(
    //               fontWeight: FontWeight.normal,
    //               fontSize: 15,
    //               color: Colors.grey,
    //             ),
    //             isDense: true,
    //             fillColor: textfieldFillColor,
    //             suffixIcon: widget.suffix,
    //             enabledBorder: OutlineInputBorder(
    //               borderSide: BorderSide.none,
    //               borderRadius: BorderRadius.circular(widget.borderRadius),
    //             ),
    //             focusedBorder: OutlineInputBorder(
    //               borderSide: BorderSide.none,
    //               borderRadius: BorderRadius.circular(widget.borderRadius),
    //             ),
    //             border: InputBorder.none,
    //             hintText: widget.hint,
    //           ),
    //         ))
    //       ],
    //     ),
    //   ),
    // );
  }
}
