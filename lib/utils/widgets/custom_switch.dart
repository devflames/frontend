import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 10/07/24
///]

class CustomSwitch extends StatelessWidget {
  final bool value;
  final VoidCallback onChanged;

  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onChanged,
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 300,
        ),
        width: 60,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: value ? Colors.white : Colors.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(80),
        ),
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: AnimatedContainer(
          duration: const Duration(
            milliseconds: 300,
          ),
          height: 20,
          width: 20,
          decoration: BoxDecoration(
            color: value ? primaryColor : Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
