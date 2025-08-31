import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

class AddPayIn extends StatefulWidget {
  const AddPayIn({super.key});

  @override
  State<AddPayIn> createState() => _AddPayInState();
}

class _AddPayInState extends State<AddPayIn> {
  late final TextEditingController searchController;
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
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 18.0, bottom: 15),
                child: Row(
                  children: [
                    Text(
                      'Create Channel',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 18.0, bottom: 5),
                child: Row(
                  children: [
                    Text(
                      'Channel Name',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: SizedBox(
                  height: 60.0, // Set the height of the TextField
                  child: TextField(
                    decoration: InputDecoration(
                      fillColor: Colors.white, // Set background color to white
                      filled: true,
                      hintText: 'Channel Name',
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 18.0, bottom: 5, top: 15),
                child: Row(
                  children: [
                    Text(
                      'Channel Description',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: SizedBox(
                  height: 60.0, // Set the height of the TextField
                  child: TextField(
                    decoration: InputDecoration(
                      fillColor: Colors.white, // Set background color to white
                      filled: true,
                      hintText: 'Channel Description',
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Select image from'),
                        content: SingleChildScrollView(
                          child: ListBody(
                            children: <Widget>[
                              GestureDetector(
                                child: const Text("Camera"),
                                onTap: () {
                                  // Handle camera option
                                },
                              ),
                              const Padding(padding: EdgeInsets.all(8.0)),
                              GestureDetector(
                                child: const Text("Gallery"),
                                onTap: () {
                                  // Handle gallery option
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child: Container(
                    height: 100,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      // color: Colors.white,
                      image: DecorationImage(
                        image: AssetImage('assets/images/banner.png'),
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle button press
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.black, // Set background color to black
                      shape: const RoundedRectangleBorder(
                          // borderRadius:
                          //     BorderRadius.circular(30.0), // Add rounded corners
                          ),
                    ),
                    child: const Text(
                      'CREATE CHANNEL',
                      style: TextStyle(
                          color: Colors.white), // Set text color to white
                    ),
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
