import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/helpers/search_dialog.dart';

class SearchDropDown extends StatefulWidget {
  final String title;
  final RxString rxValue;
  final List items;

  const SearchDropDown(
      {super.key,
      required this.title,
      required this.rxValue,
      required this.items});

  @override
  State<SearchDropDown> createState() => _SearchDropDownState();
}

class _SearchDropDownState extends State<SearchDropDown> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return CustomDialog(
              rxValue: widget.rxValue,
              items: widget.items,
            );
          },
        );
      },
      child: Obx(
        () => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: cardBG,
            borderRadius: BorderRadius.circular(10),
          ),
          height: 55,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.rxValue.value),
              const Icon(Icons.keyboard_arrow_down_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
