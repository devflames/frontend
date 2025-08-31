// import 'package:flutter/material.dart';
// import 'package:pinksurfing/screens/Navigation/explore/pay_and_recieve/widgets/receive.dart';
// import 'package:pinksurfing/screens/Navigation/explore/pay_and_recieve/widgets/send.dart';
// import 'package:pinksurfing/utils/constants/color_const.dart';
// import 'package:pinksurfing/utils/constants/textstyles.dart';
// import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
//
// class PayAndReceive extends StatefulWidget {
//   const PayAndReceive({super.key});
//
//   @override
//   State<PayAndReceive> createState() => _PayAndReceiveState();
// }
//
// class _PayAndReceiveState extends State<PayAndReceive> {
//   final List<Widget> tabScreens = [
//     const Send(),
//     const Receive(),
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       initialIndex: 0,
//       length: 2,
//       child: BgScaffold(
//         appBar: AppBar(
//           backgroundColor: primaryColor,
//           iconTheme: const IconThemeData(color: whiteColor),
//           bottom: PreferredSize(
//             preferredSize: const Size.fromHeight(100),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
//                   padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     "Pay & Receive",
//                     style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//                 TabBar(
//                   indicatorWeight: 1,
//                   indicatorSize: TabBarIndicatorSize.tab,
//                   unselectedLabelColor: whiteColor,
//                   labelColor: whiteColor,
//                   indicatorColor: indicatorColor,
//                   tabs: tabs,
//                 ),
//               ],
//             ),
//           ),
//         ),
//         body: TabBarView(children: tabScreens),
//       ),
//     );
//   }
// }
