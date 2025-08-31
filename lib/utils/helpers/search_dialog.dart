import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class CustomDialog extends StatefulWidget {
  final Rx<String>? rxValue;
  final List items;
  const CustomDialog({super.key, required this.items, this.rxValue});

  @override
  State<CustomDialog> createState() => _CustomDialogState();
}

class _CustomDialogState extends State<CustomDialog> {
  TextEditingController searchController = TextEditingController();

  List filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems.addAll(widget.items);
  }

  void filterSearchResults(String query) {
    List searchList = [];
    searchList.addAll(widget.items);
    if (query.isNotEmpty) {
      List<String> tempList = [];
      for (var item in searchList) {
        if (item.toLowerCase().contains(query.toLowerCase())) {
          tempList.add(item);
        }
      }
      setState(() {
        filteredItems.clear();
        filteredItems.addAll(tempList);
      });
      return;
    } else {
      setState(() {
        filteredItems.clear();
        filteredItems.addAll(widget.items);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: const Color(0xFF1A1A27),
        title: Text(
          'Search',
          style: normalText.copyWith(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            CustomTextfield(
              style: const TextStyle(color: blackColor),
              fillcolor: whiteColor,
              shadow: false,
              padding: EdgeInsets.zero,
              borderRadius: 10,
              contentPadding: const EdgeInsets.symmetric(horizontal: 5),
              controller: searchController,
              onChanged: (v) {
                filterSearchResults(v);
              },
              hint: "hint",
            ),
            const SizedBox(height: 16),
            widget.items.isNotEmpty
                ? Flexible(
                    child: SizedBox(
                      width: wd,
                      child: ListView.builder(
                        itemCount: filteredItems.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(
                              filteredItems[index],
                              style: const TextStyle(color: whiteColor, fontSize: 15),
                            ),
                            onTap: () {
                              widget.rxValue!(filteredItems[index]);
                              Navigator.of(context).pop();
                            },
                          );
                        },
                      ),
                    ),
                  )
                : Text(
                    "Nothing to Select",
                    textAlign: TextAlign.center,
                    style: normalText.copyWith(fontWeight: FontWeight.bold),
                  ),
          ],
        ),
      );
    });
  }
}
