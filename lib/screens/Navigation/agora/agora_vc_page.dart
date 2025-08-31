// import 'dart:developer';

// import 'package:agora_uikit/agora_uikit.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pinksurfing/provider/call_provider.dart';
// // import 'package:pinksurfing/screens/Navigation/agora/agora_ac_page.dart';
// import 'package:pinksurfing/screens/Navigation/agora/agora_api.dart';
// import 'package:pinksurfing/screens/Navigation/navigation.dart';
// import 'package:pip_view/pip_view.dart';

// class AgoraTest extends StatefulWidget {
//   final String? channelName;
//   final String? displayName;
//   const AgoraTest({super.key, this.channelName, this.displayName});

//   @override
//   State<AgoraTest> createState() => _AgoraTestState();
// }

// class _AgoraTestState extends State<AgoraTest> {
// // Initialize the Agora Engine

//   bool isNavigating = false;

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(Duration.zero, () async {
//       log("channel name :: ${widget.channelName}");
//       await AgoraApi.agoraClintInit(
//           channelName: widget.channelName!,
//           context: context,
//           callType: 'video');
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (didPop) {
//         final pipViewContext = PIPView.of(context);
//         if (pipViewContext != null) {
//           pipViewContext.presentBelow(const Navigation());
//         } else {
//           log("PIPView context is null");
//         }
//       },
//       child: Scaffold(
//         body: Obx(
//           () => AgoraApi.agoraStatus.value == 1
//               ? SafeArea(
//                   child: Stack(
//                     children: [
//                       PIPView(
//                         avoidKeyboard: true,
//                         builder: (context, isFloating) {
//                           return AgoraVideoViewer(
//                             floatingLayoutContainerHeight: 200,
//                             floatingLayoutContainerWidth: 100,
//                             client: AgoraApi.client!,
//                             layoutType: Layout.oneToOne,
//                             enableHostControls: true,
//                           );
//                         },
//                       ),
//                       AgoraVideoButtons(
//                         client: AgoraApi.client!,
//                         addScreenSharing: false,
//                         onDisconnect: () async {
//                           if (isNavigating) return; // Prevent multiple triggers
//                           isNavigating = true;

//                           try {
//                             await AgoraApi.client!.engine.leaveChannel();
//                             CallProvider.videoCallEnd(
//                                 context: context,
//                                 channelName: widget.channelName!);
//                             AgoraApi.agoraStatus(0);
//                             if (mounted) {
//                               Navigator.pop(context);
//                             }
//                           } finally {
//                             isNavigating = false; // Reset flag
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 )
//               : const Center(
//                   child: CircularProgressIndicator(),
//                 ),
//         ),
//       ),
//     );
//   }
// }
