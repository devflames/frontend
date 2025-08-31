import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/call_provider.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

class IncomingCallScreen extends StatelessWidget {
  final Map<String, dynamic> payload;

  const IncomingCallScreen({super.key, required this.payload});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlurryScaffold(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const CircleAvatar(
                radius: 60,
              ),
              const SizedBox(height: 20),
              const Text(
                'Incoming Call',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              const SizedBox(height: 20),
              Text(
                payload['title'],
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  ElevatedButton(
                    onPressed: () {
                      // Navigator.pop(context);
                      String? channelName = payload?['channel'];
                      String? callType =
                          payload?['notification_type'].toString();

                      if (channelName != null) {
                        CallProvider.callAccept(
                          context: context,
                          channelName: channelName,
                          callType: callType!,
                          displayName: payload['title'],
                        );
                      }
                      Navigator.pop(context);
                    },
                    child: const Text('Answer'),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the incoming call screen
                    },
                    child: const Text('Reject'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
