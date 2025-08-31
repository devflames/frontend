import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';

class AddPayOut extends StatefulWidget {
  const AddPayOut({super.key});

  @override
  State<AddPayOut> createState() => _AddPayOutState();
}

class _AddPayOutState extends State<AddPayOut> {
  late final TextEditingController searchController;
  bool isLoading = false;

  @override
  void initState() {
    searchController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BgScaffold(
        appBar: customAppbar(autoImplyLeading: true),
        body: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: primaryColor))
            : Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 18.0, bottom: 15),
                      child: Row(
                        children: [
                          Text(
                            'Add Someone',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    CustomTextfield(
                      prefix: const Icon(Icons.search, color: whiteColor),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      style: normalText.copyWith(color: whiteColor),
                      fillcolor: Colors.grey.shade900,
                      controller: searchController,
                      onChanged: (v) {},
                      hint: "Search",
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: SizedBox(
                        height: 60.0, // Set the height of the TextField
                        child: TextField(
                          decoration: InputDecoration(
                            fillColor:
                                Colors.white, // Set background color to white
                            filled: true,
                            hintText: 'Enter text',
                            hintStyle: const TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '--OR--',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                                fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 300.0,
                      child: ElevatedButton(
                        onPressed: () {
                          // Handle button press
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.black, // Set background color to black
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                30.0), // Add rounded corners
                          ),
                        ),
                        child: const Text(
                          'SCAN QR CODE',
                          style: TextStyle(
                              color: Colors.white), // Set text color to white
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    SizedBox(
                      width: 300.0,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.blue, // Set background color to black
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                30.0), // Add rounded corners
                          ),
                        ),
                        child: const Text(
                          'ADD TO CHAT',
                          style: TextStyle(
                              color: Colors.white), // Set text color to white
                        ),
                      ),
                    ),
                    // Padding(
                    //   padding: const EdgeInsets.only(left: 30, top: 20),
                    //   child: InkWell(
                    //     onTap: () {
                    //       nextPageRoute(context, const Payout());
                    //     },
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.start,
                    //       children: [
                    //         Stack(
                    //           alignment: Alignment.center,
                    //           children: [
                    //             getImage(
                    //                 name: "img_bmenu_back", type: "2", scale: 3.5),
                    //             const Icon(
                    //               Icons.person_add,
                    //               color: whiteColor,
                    //             ),
                    //           ],
                    //         ),
                    //         4.w10,
                    //         Text(
                    //           "Add Paychat Contact",
                    //           style: normalText.copyWith(fontSize: 16),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
      ),
    );
  }
}
