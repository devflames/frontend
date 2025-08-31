import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinksurfing/screens/Navigation/home/call_history_screen.dart';
import 'package:pinksurfing/utils/constants/app_assets.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';

///
/// Created by Auro on 06/07/24
///

class HomeActionBar extends StatelessWidget {
  final TextEditingController? textEditingController;

  const HomeActionBar({
    super.key,
    this.textEditingController,
  });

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
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => CallHistoryScreen()));
            },
            icon: SvgPicture.asset(
              AppAssets.call,
              height: 28,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              AppAssets.handshake,
              height: 32,
            ),
          ),
        ],
      ),
    );
  }
}
