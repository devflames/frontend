import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';

///
/// Created by Auro on 14/07/24
///

class SendMessageField extends StatelessWidget {
  final TextEditingController? controller;
  final VoidCallback? onSend;
  final VoidCallback? onTap;
  final bool loading;

  const SendMessageField({
    super.key,
    this.controller,
    this.onSend,
    this.loading = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              onTap: onTap,
              controller: controller,
              keyboardType: TextInputType.text,
              decoration: textFieldDecoration(
                context,
                alwaysBorder: true,
                radius: 28,
              ).copyWith(
                hintText: "Message",
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Transform.rotate(
                        angle: 45,
                        child: const Icon(Icons.attach_file),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(Icons.mic),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Card(
            color: primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
            child: loading
                ? const SizedBox(
                    width: 55,
                    height: 55,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                : IconButton(
                    padding: const EdgeInsets.all(16),
                    icon: const Icon(Icons.send),
                    onPressed: onSend,
                  ),
          )
        ],
      ),
    );
  }
}
