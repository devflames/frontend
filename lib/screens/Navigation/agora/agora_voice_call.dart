// import 'dart:async';
// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pinksurfing/provider/call_provider.dart';
// import 'package:pinksurfing/screens/Navigation/agora/agora_api.dart';
// import 'package:pinksurfing/utils/constants/color_const.dart';
// import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';

// class AgoraVoiceCall extends StatefulWidget {
//   final String channelName;
//   final String displayName;

//   const AgoraVoiceCall(
//       {Key? key, required this.channelName, required this.displayName})
//       : super(key: key);

//   @override
//   _AgoraVoiceCallState createState() => _AgoraVoiceCallState();
// }

// class _AgoraVoiceCallState extends State<AgoraVoiceCall> {
//   bool isNavigating = false;
//   Timer? _timer; // Timer to update the call duration
//   Duration _callDuration = Duration.zero; // Track call duration
//   bool isMuted = false; // Track mute status
//   bool isSpeakerEnabled = false; // Track speaker status

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(Duration.zero, () async {
//       log("Channel name for voice call: ${widget.channelName}");
//       await AgoraApi.agoraClintInit(
//         channelName: widget.channelName,
//         context: context,
//         callType: 'voice', // Explicitly for voice call
//       );
//     });
//   }

//   // Function to start the timer
//   void _startCallTimer() {
//     _timer = Timer.periodic(Duration(seconds: 1), (Timer timer) {
//       setState(() {
//         _callDuration = Duration(seconds: _callDuration.inSeconds + 1);
//       });
//     });
//   }

//   // Convert Duration to string format (mm:ss)
//   String _formatDuration(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, "0");
//     String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
//     String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
//     return "$twoDigitMinutes:$twoDigitSeconds";
//   }

//   @override
//   void dispose() {
//     _timer?.cancel(); // Cancel the timer when the widget is disposed
//     super.dispose();
//   }

//   // Function to mute/unmute local audio stream
//   void _onToggleMute() {
//     setState(() {
//       isMuted = !isMuted;
//     });
//     AgoraApi.client?.engine.muteLocalAudioStream(isMuted);
//   }

//   // Function to enable/disable speaker
//   void _onToggleSpeaker() {
//     setState(() {
//       isSpeakerEnabled = !isSpeakerEnabled;
//     });
//     AgoraApi.client?.engine.setEnableSpeakerphone(isSpeakerEnabled);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black, // Black background for in-call UI
//       body: Obx(
//         () {
//           if (AgoraApi.agoraStatus.value == 1 && _timer == null) {
//             _startCallTimer(); // Start the timer when call connects
//           }
//           return AgoraApi.agoraStatus.value == 1
//               ? BlurryScaffold(
//                   child: SafeArea(
//                     child: Stack(
//                       children: [
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             SizedBox(height: 50),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 CircleAvatar(
//                                   radius: 40,
//                                   backgroundImage: NetworkImage(
//                                       'https://example.com/caller-avatar.jpg'), // Add caller avatar here
//                                 ),
//                                 SizedBox(width: 20),
//                                 Icon(Icons.double_arrow,
//                                     color: Colors.white, size: 30),
//                                 SizedBox(width: 20),
//                                 CircleAvatar(
//                                   radius: 40,
//                                   backgroundImage: NetworkImage(
//                                       'https://example.com/receiver-avatar.jpg'), // Add receiver avatar here
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 20),
//                             Text(
//                               'In Call with',
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 color: primaryColor, // Purple color for text
//                               ),
//                             ),
//                             SizedBox(height: 10),
//                             Text(
//                               widget.displayName,
//                               style: TextStyle(
//                                 fontSize: 24,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             SizedBox(height: 5),
//                             // Display call duration using _formatDuration
//                             Text(
//                               _formatDuration(_callDuration),
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                             Spacer(),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                               children: [
//                                 IconButton(
//                                   icon: Icon(
//                                     isMuted ? Icons.mic_off : Icons.mic,
//                                     size: 30,
//                                     color: Colors.white,
//                                   ),
//                                   onPressed: _onToggleMute, // Agora mute/unmute
//                                 ),
//                                 IconButton(
//                                   icon: Icon(
//                                     isSpeakerEnabled
//                                         ? Icons.volume_up
//                                         : Icons.volume_off,
//                                     size: 30,
//                                     color: Colors.white,
//                                   ),
//                                   onPressed:
//                                       _onToggleSpeaker, // Agora speaker toggle
//                                 ),
//                                 IconButton(
//                                   icon: Icon(
//                                     Icons.call_end,
//                                     size: 50,
//                                     color: Colors.red,
//                                   ),
//                                   onPressed: () async {
//                                     if (isNavigating) return;
//                                     isNavigating = true;
//                                     try {
//                                       await AgoraApi.client!.engine
//                                           .leaveChannel();
//                                       CallProvider.videoCallEnd(
//                                         context: context,
//                                         channelName: widget.channelName,
//                                       );
//                                       AgoraApi.agoraStatus(0);
//                                       if (mounted) {
//                                         Navigator.pop(context);
//                                       }
//                                     } finally {
//                                       isNavigating = false;
//                                     }
//                                   },
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 50),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 )
//               : const Center(
//                   child: CircularProgressIndicator(),
//                 );
//         },
//       ),
//     );
//   }
// }
