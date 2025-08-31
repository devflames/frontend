import 'package:flutter/material.dart';
import 'package:pinksurfing/main.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/screens/authentication/login.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:provider/provider.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _LogoutState();
}

class _LogoutState extends State<Logout> {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    return AlertDialog(
      backgroundColor: whiteColor,
      content: const Padding(
        padding: EdgeInsets.symmetric(vertical: 10.0),
        child: Text(
          "Are you sure want to logout?",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              style: ButtonStyle(
                  elevation: const WidgetStatePropertyAll(0),
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)))),
              onPressed: () async {
                await authProvider.setSignOf();
                await authProvider.removeTokenLocal();
                await SharedData.clearDataFetchedFlag();
                pushRoute(context, Login.routeName);
              },
              child: const Text("Yes"),
            ),
            ElevatedButton(
              style: ButtonStyle(
                  elevation: const MaterialStatePropertyAll(0),
                  shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)))),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("No"),
            ),
          ],
        )
      ],
    );
  }
}
