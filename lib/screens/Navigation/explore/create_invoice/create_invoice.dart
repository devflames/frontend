// import 'package:flutter/material.dart';
// // import 'package:pinksurfing/provider/user_provider.dart';
// import 'package:pinksurfing/utils/constants/color_const.dart';
// import 'package:pinksurfing/utils/constants/textstyles.dart';
// import 'package:qr_flutter/qr_flutter.dart';
//
// class CreateInvoicePage extends StatefulWidget {
//   static const routeName = "/create-sss";
//   const CreateInvoicePage({super.key});
//
//   @override
//   State<CreateInvoicePage> createState() => _CreateInvoicePageState();
// }
//
// class _CreateInvoicePageState extends State<CreateInvoicePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // resizeToAvoidBottomInset: false,
//       backgroundColor: const Color.fromRGBO(27, 27, 39, 1.0),
//       appBar: AppBar(
//         backgroundColor: const Color.fromRGBO(27, 27, 39, 1.0),
//         iconTheme: const IconThemeData(color: whiteColor),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(50),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 decoration: const BoxDecoration(
//                     border: Border(
//                         bottom: BorderSide(width: 2, color: borderColor))),
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   "Create Invoice",
//                   style: appbarHeading.copyWith(
//                       fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       body: Stack(
//         children: [
//           Center(
//             child: Container(
//               width: 180,
//               height: 180,
//               decoration: BoxDecoration(
//                 color: const Color.fromRGBO(27, 27, 39, 1.0),
//                 image: DecorationImage(
//                   image: const AssetImage(
//                       'assets/images/app_logo.png'), // replace with your image path
//                   fit: BoxFit.contain,
//                   colorFilter: ColorFilter.mode(
//                     Colors.black.withOpacity(0.3), // adjust transparency here
//                     BlendMode.dstATop,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(
//                   parent: BouncingScrollPhysics()),
//               child: Column(
//                 children: [
//                   //C_ELE 1
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       //ELE 1
//                       Container(
//                         decoration: const BoxDecoration(
//                           color: Colors.grey,
//                         ),
//                         height: 90,
//                         width: 90,
//                       ),
//                       //ELE 2
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Text(
//                             "Invoice 0005",
//                             style: TextStyle(
//                                 fontSize: 15,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                           const Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Issue Date:",
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "May.08.2024",
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Container(
//                             padding: const EdgeInsets.all(1.6),
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: Colors.pinkAccent.shade200,
//                                 width: 1.4,
//                               ),
//                             ),
//                             child: const Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       "Due Date:",
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       "May.08.2024",
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       // ELE 3
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Manager",
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Container(
//                             decoration: const BoxDecoration(
//                               color: Colors.grey,
//                             ),
//                             height: 1.4,
//                             width: 100,
//                           ),
//                           const Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               SizedBox(
//                                 width: 100, // specify the width as needed
//                                 child: Text(
//                                   "Managerdddddddddddddddddddddddddddd",
//                                   style: TextStyle(
//                                     fontSize: 11,
//                                     color: Colors.grey,
//                                   ),
//                                   maxLines: 3,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Container(
//                             decoration: const BoxDecoration(
//                               color: Colors.grey,
//                             ),
//                             height: 1.4,
//                             width: 100,
//                           ),
//                           const Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "35637654675",
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Container(
//                             decoration: const BoxDecoration(
//                               color: Colors.grey,
//                             ),
//                             height: 1.4,
//                             width: 100,
//                           ),
//                           const Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "gdsajkauauh@gmail.com",
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   //C_ELE 2
//                   Container(
//                     height: 80,
//                     width: double.infinity,
//                     color: const Color.fromRGBO(43, 32, 98, 1.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         //C_ELE 2.1
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 "To: ",
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 10,
//                               ),
//                               Container(
//                                 width: 180,
//                                 height: 25,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: Colors
//                                         .white, // this sets the border color to white
//                                     width:
//                                         1.0, // this sets the border width to 2.0
//                                   ),
//                                   color: Colors
//                                       .transparent, // this sets the color to transparent
//                                   borderRadius: BorderRadius.circular(
//                                       5.0), // this sets the border radius to 10
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         //C_ELE 2.2
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 "To: ",
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 10,
//                               ),
//                               Container(
//                                 width: 25,
//                                 height: 25,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: Colors
//                                         .white, // this sets the border color to white
//                                     width:
//                                         1.0, // this sets the border width to 2.0
//                                   ),
//                                   color: Colors
//                                       .transparent, // this sets the color to transparent
//                                   borderRadius: BorderRadius.circular(
//                                       5.0), // this sets the border radius to 10
//                                 ),
//                                 child: const Center(
//                                   child: Text(
//                                     "\$0",
//                                     style: TextStyle(
//                                       fontSize: 11,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   //C_ELE 3
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Row(
//                     children: [
//                       Expanded(
//                         flex: 9,
//                         child: Column(
//                           children: [
//                             // Headers and TextFields
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: [
//                                 Column(
//                                   children: [
//                                     const Text(
//                                       "Quantity",
//                                       style: TextStyle(
//                                           fontSize: 14,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     Container(
//                                       width: 50, height: 20,
//                                       decoration: BoxDecoration(
//                                         border: Border.all(
//                                           color: Colors.white, // Border color
//                                           width: 2.0, // Border width
//                                         ),
//                                         borderRadius: BorderRadius.circular(
//                                             10), // This adds rounded borders
//                                         color: Colors
//                                             .transparent, // This makes the background transparent
//                                       ),
//                                       // The rest of your Container code goes here
//                                     ),
//                                   ],
//                                 ),
//                                 Column(
//                                   children: [
//                                     const Text(
//                                       "Details",
//                                       style: TextStyle(
//                                           fontSize: 14,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     Container(
//                                       width: 100, height: 20,
//                                       decoration: BoxDecoration(
//                                         border: Border.all(
//                                           color: Colors.white, // Border color
//                                           width: 2.0, // Border width
//                                         ),
//                                         borderRadius: BorderRadius.circular(
//                                             10), // This adds rounded borders
//                                         color: Colors
//                                             .transparent, // This makes the background transparent
//                                       ),
//                                       // The rest of your Container code goes here
//                                     ),
//                                   ],
//                                 ),
//                                 Column(
//                                   children: [
//                                     const Text(
//                                       "Price/Unit",
//                                       style: TextStyle(
//                                           fontSize: 14,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     Container(
//                                       width: 80, height: 20,
//                                       decoration: BoxDecoration(
//                                         border: Border.all(
//                                           color: Colors.white, // Border color
//                                           width: 2.0, // Border width
//                                         ),
//                                         borderRadius: BorderRadius.circular(
//                                             10), // This adds rounded borders
//                                         color: Colors
//                                             .transparent, // This makes the background transparent
//                                       ),
//                                       // The rest of your Container code goes here
//                                     ),
//                                   ],
//                                 ),
//                                 Column(
//                                   children: [
//                                     const Text(
//                                       "Amount",
//                                       style: TextStyle(
//                                           fontSize: 14,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     Container(
//                                       width: 80, height: 20,
//                                       decoration: BoxDecoration(
//                                         border: Border.all(
//                                           color: Colors.white, // Border color
//                                           width: 2.0, // Border width
//                                         ),
//                                         borderRadius: BorderRadius.circular(
//                                             10), // This adds rounded borders
//                                         color: Colors
//                                             .transparent, // This makes the background transparent
//                                       ),
//                                       // The rest of your Container code goes here
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       Expanded(
//                         flex: 1,
//                         child: Container(
//                           width: 30,
//                           height: 30,
//                           decoration: const BoxDecoration(
//                             color: Colors.pink, // Background color
//                             shape: BoxShape.circle,
//                           ),
//                           child: IconButton(
//                             icon: const Icon(
//                               Icons.add,
//                               size: 15,
//                             ),
//                             onPressed: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return Center(
//                                     child: SizedBox(
//                                       width: MediaQuery.of(context).size.width,
//                                       height: MediaQuery.of(context).size.width,
//                                       child: Padding(
//                                         padding: EdgeInsets.only(
//                                             bottom: MediaQuery.of(context)
//                                                 .viewInsets
//                                                 .bottom),
//                                         child: AlertDialog(
//                                           titlePadding: EdgeInsets.zero,
//                                           title: Container(
//                                             color: const Color.fromRGBO(
//                                                 43,
//                                                 32,
//                                                 98,
//                                                 1.0), // Set the color of the container here
//                                             width: MediaQuery.of(context)
//                                                 .size
//                                                 .width, // Set the width of the container here
//                                             child: const Center(
//                                               child: Text(
//                                                 'Enter Invoice Particulars',
//                                                 style: TextStyle(
//                                                     fontSize: 15,
//                                                     color: Colors
//                                                         .white), // Set the color of the text here
//                                               ),
//                                             ),
//                                           ),
//                                           backgroundColor: const Color.fromRGBO(
//                                               27, 27, 39, 1.0),
//                                           shape: Border.all(
//                                             color: Colors.transparent,
//                                           ),
//                                           content: SingleChildScrollView(
//                                             child: Column(
//                                               children: <Widget>[
//                                                 //1 txtfld
//                                                 const Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceEvenly,
//                                                   children: [
//                                                     Text(
//                                                       "Quantity",
//                                                       style: TextStyle(
//                                                           fontSize: 14,
//                                                           color: Colors.white,
//                                                           fontWeight:
//                                                               FontWeight.bold),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 const SizedBox(height: 7),
//                                                 Container(
//                                                   height: 30,
//                                                   width: 200,
//                                                   decoration: BoxDecoration(
//                                                       border: Border.all(
//                                                         color: Colors
//                                                             .white, // Border color
//                                                         width:
//                                                             2.0, // Border width
//                                                       ),
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               8)),
//                                                   child: const TextField(),
//                                                 ),
//                                                 const SizedBox(height: 7),
//                                                 //1 txtfld
//                                                 //1 txtfld
//                                                 const Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceEvenly,
//                                                   children: [
//                                                     Text(
//                                                       "Details",
//                                                       style: TextStyle(
//                                                           fontSize: 14,
//                                                           color: Colors.white,
//                                                           fontWeight:
//                                                               FontWeight.bold),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 const SizedBox(height: 7),
//                                                 Container(
//                                                   height: 30,
//                                                   width: 200,
//                                                   decoration: BoxDecoration(
//                                                       border: Border.all(
//                                                         color: Colors
//                                                             .white, // Border color
//                                                         width:
//                                                             2.0, // Border width
//                                                       ),
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               8)),
//                                                   child: const TextField(),
//                                                 ),
//                                                 const SizedBox(height: 7),
//                                                 //1 txtfld
//                                                 //1 txtfld
//                                                 const Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceEvenly,
//                                                   children: [
//                                                     Text(
//                                                       "Price/Unit",
//                                                       style: TextStyle(
//                                                           fontSize: 14,
//                                                           color: Colors.white,
//                                                           fontWeight:
//                                                               FontWeight.bold),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 const SizedBox(height: 7),
//                                                 Container(
//                                                   height: 30,
//                                                   width: 200,
//                                                   decoration: BoxDecoration(
//                                                       border: Border.all(
//                                                         color: Colors
//                                                             .white, // Border color
//                                                         width:
//                                                             2.0, // Border width
//                                                       ),
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               8)),
//                                                   child: const TextField(),
//                                                 ),
//                                                 //1 txtfld
//                                                 //1 txtfld
//                                                 const SizedBox(height: 7),
//                                                 const Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceEvenly,
//                                                   children: [
//                                                     Text(
//                                                       "Amount",
//                                                       style: TextStyle(
//                                                           fontSize: 14,
//                                                           color: Colors.white,
//                                                           fontWeight:
//                                                               FontWeight.bold),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 const SizedBox(height: 7),
//                                                 Container(
//                                                   height: 30,
//                                                   width: 200,
//                                                   decoration: BoxDecoration(
//                                                       border: Border.all(
//                                                         color: Colors
//                                                             .white, // Border color
//                                                         width:
//                                                             2.0, // Border width
//                                                       ),
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               8)),
//                                                   child: const TextField(),
//                                                 ),
//                                                 //1 txtfld
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   //C_ELE 4
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Row(
//                         children: [
//                           Text(
//                             "Description:",
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 5,
//                       ),
//                       Container(
//                         width: double.infinity, // Full width
//                         height: 70, // Height of 70
//                         decoration: BoxDecoration(
//                           border: Border.all(
//                             color: Colors.white, // Border color
//                             width: 2.0, // Border width
//                           ),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: const TextField(
//                           decoration: InputDecoration(
//                             border:
//                                 InputBorder.none, // This removes the underline
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   //C_ELE 5
//                   Row(
//                     children: [
//                       Expanded(
//                         flex: 1,
//                         child: Column(
//                           children: [
//                             //1st Row
//                             const Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   "Discount",
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   "0",
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Container(
//                               decoration: const BoxDecoration(
//                                 color: Colors.grey,
//                               ),
//                               height: 1.4,
//                               width: 200,
//                             ),
//                             const SizedBox(
//                               height: 10,
//                             ),
//                             //2nd Row
//                             const Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   "Shipping Handle",
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   "0",
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Container(
//                               decoration: const BoxDecoration(
//                                 color: Colors.grey,
//                               ),
//                               height: 1.4,
//                               width: 200,
//                             ),
//                             const SizedBox(
//                               height: 10,
//                             ),
//                             //3rd Row
//                             const Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   "Tax",
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   "0",
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Container(
//                               decoration: const BoxDecoration(
//                                 color: Colors.grey,
//                               ),
//                               height: 1.4,
//                               width: 200,
//                             ),
//                             const SizedBox(
//                               height: 10,
//                             )
//                           ],
//                         ),
//                       ),
//                       Expanded(
//                         flex: 1,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             const Text(
//                               "Total:",
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             Container(
//                               width: 50,
//                               padding: const EdgeInsets.all(
//                                   8.0), // Add some padding to ensure the text doesn't touch the border
//                               decoration: BoxDecoration(
//                                 color: Colors
//                                     .pink, // This sets the background color to pink
//                                 borderRadius: BorderRadius.circular(
//                                     20), // This adds rounded borders
//                               ),
//                               child: const Text(
//                                 "\$0",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Container(
//                     color: Colors.white,
//                     height: 100,
//                     width: 100,
//                     child: QrImageView(
//                       // data: UserProvider.userModel.value.userInfo!.wallets!.eth
//                       //     .toString(),
//                       data: "F u",
//                       version: QrVersions.auto,
//                       size: 200.0,
//                     ),
//                   ),
//                   // Image.asset(
//                   //   fit: BoxFit.cover,
//                   //   'assets/images/img_qr_code.png',
//                   //   width: 80,
//                   //   height: 80,
//                   // ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   //C_ELE 6
//                   Image.asset(
//                       'assets/images/banner_placeholder.png'), // Add this line
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
