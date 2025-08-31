import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 14/07/24
///

class ProfileCreateGroupTile extends StatelessWidget {
  const ProfileCreateGroupTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      clipBehavior: Clip.antiAlias,
      color: cardBG,
      child: ListTile(
        onTap: () {},
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: primaryColor,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.group_outlined,
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Create group with",
              style: TextStyle(
                fontSize: 14,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "Sailesh Dash",
              style: TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
