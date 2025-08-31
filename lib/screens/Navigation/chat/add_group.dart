import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/chat_provider.dart';
import 'package:pinksurfing/provider/contacts_provider.dart';
import 'package:pinksurfing/screens/Navigation/dashboard/dashboard_page.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class AddGroup extends StatefulWidget {
  final bool isBusiness;
  const AddGroup({super.key, required this.isBusiness});

  @override
  State<AddGroup> createState() => _AddGroupState();
}

class _AddGroupState extends State<AddGroup> {
  final TextEditingController groupName = TextEditingController();
  RxList groupMemberList = [].obs;
  RxList isSelected = RxList.filled(
      ContactsProvider.contactListModel.value.data!.length, false);
  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      appBar: customAppbar(
        autoImplyLeading: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    "Group Name",
                    style: TextStyle(color: whiteColor),
                  ),
                ),
                CustomTextfield(
                  style: const TextStyle(color: Colors.black),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                  shadow: false,
                  controller: groupName,
                  onChanged: (v) {},
                  hint: "Group Name",
                  fillcolor: whiteColor,
                  borderRadius: 10,
                ),
              ],
            ),
            2.h10,
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                separatorBuilder: (context, index) {
                  return 1.h10;
                },
                itemBuilder: (context, index) {
                  final contactData = ContactsProvider.contactListModel.value;
                  log(isSelected.length.toString());
                  return GestureDetector(
                    onTap: () {
                      log("addded");
                      groupMemberList.add(contactData.data![index].userId);
                      isSelected[index] = true;
                    },
                    child: Row(
                      children: [
                        Obx(
                          () => Stack(
                            alignment: Alignment.topLeft,
                            children: [
                              ClipOval(
                                child: contactData.data![index].profileImage ==
                                        ""
                                    ? getImage(
                                        name: "ic_dummy_user",
                                        type: "2",
                                        height: 40,
                                        width: 40)
                                    : Image.network(
                                        contactData.data![index].profileImage!,
                                        height: 40,
                                        width: 40),
                              ),
                              if (isSelected[index])
                                const CircleAvatar(
                                  radius: 6,
                                  backgroundColor: Colors.green,
                                  child: Icon(
                                    Icons.done_rounded,
                                    color: whiteColor,
                                    size: 10,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        2.w10,
                        Text(
                          contactData.data![index].email!,
                          style: normalText,
                        ),
                      ],
                    ),
                  );
                },
                itemCount: ContactsProvider.contactListModel.value.data!.length,
              ),
            ),
            2.h10,
            MyButton(
              shadow: false,
              width: wd * 0.7,
              ontap: () async {
                await ChatProvider.createGroup(
                  context,
                  groupName: groupName.text,
                  isBusiness: widget.isBusiness,
                  groupMembers: groupMemberList.toList(),
                ).then((value) {
                  if (value) {
                    snakBar("Group Created Successfully", context);
                    pushReplacementRoute(
                      context,
                      DashboardPage.routeName,
                    );
                  } else {
                    snakBar("Group Creating failed. Try again later", context);
                  }
                });
              },
              text: "Add Group",
            )
          ],
        ),
      ),
    );
  }
}
