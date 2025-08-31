import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/chat/add_contact.dart';
import 'package:pinksurfing/screens/Navigation/chat/add_group.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class AddGroupOrContact extends StatefulWidget {
  final bool isBusiness;
  const AddGroupOrContact({super.key, required this.isBusiness});

  @override
  State<AddGroupOrContact> createState() => _AddGroupOrContactState();
}

class _AddGroupOrContactState extends State<AddGroupOrContact> {
  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: customAppbar(
        autoImplyLeading: true,
      ),
      body: BlurryScaffold(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              1.h10,
              CustomTextfield(
                  controller: searchController,
                  onChanged: (v) {},
                  hint: "Search"),
              2.h10,
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddGroup(
                        isBusiness: widget.isBusiness,
                      ),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        getImage(name: "img_bmenu_back", type: "2", scale: 3.5),
                        const Icon(
                          Icons.group_add,
                          color: whiteColor,
                        ),
                      ],
                    ),
                    4.w10,
                    Text(
                      "Add Group",
                      style: normalText.copyWith(fontSize: 18),
                    ),
                  ],
                ),
              ),
              1.h10,
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddContact(
                        isBusiness: widget.isBusiness,
                      ),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        getImage(name: "img_bmenu_back", type: "2", scale: 3.5),
                        const Icon(
                          Icons.person_add_alt_1,
                          color: whiteColor,
                        ),
                      ],
                    ),
                    4.w10,
                    Text(
                      "Add Contact",
                      style: normalText.copyWith(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
