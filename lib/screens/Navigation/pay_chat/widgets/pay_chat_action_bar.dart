import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/widgets/knob_control_widget.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

class PayChatActionBar extends StatelessWidget {
  const PayChatActionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: appbarColor,
      child: Row(
        children: [
          getImage(name: "coins", type: "2", scale: 2),
          const SizedBox(width: 16),
          const Text(
            "2000 \nMyBiz",
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: TextField(
              decoration: textFieldDecoration(context).copyWith(
                hintText: "Search",
                prefixIcon: Icon(
                  Icons.search,
                  size: MediaQuery.of(context).size.height * 0.025,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                showDragHandle: true,
                context: context,
                backgroundColor: Colors.black,
                builder: (context) => BlurryScaffold(
                  child: KnobControl(),
                  // child: DialerBottomSheetWidget(),
                ),
              );
            },
            icon: Image.asset(
              AppAssets.payChatDialerPNG,
              height: MediaQuery.of(context).size.width * 0.1,
            ),
          ),
          // IconButton(
          //   onPressed: () {},
          //   icon: Image.asset(
          //     AppAssets.handshake,
          //     height: 32,
          //   ),
          // ),
        ],
      ),
    );
  }
}
