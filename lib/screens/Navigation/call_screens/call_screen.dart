import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:glassmorphism_ui/glassmorphism_ui.dart';

class CallScreen extends StatefulWidget {
  static const routeName = "/callScreen";
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.lock,
                  color: Colors.white,
                  size: 15.0,
                ), // Add the lock icon here
                SizedBox(
                    width: 8.0), // Add some space between the icon and the text
                Text("End-to-End Encrypted",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 15)), // Make the text white
              ],
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios,
                  color: Colors.white), // Make the back arrow white
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GlassContainer(
                    height: 70,
                    width: MediaQuery.of(context).size.width * 0.65,
                    blur: 3,
                    color: Colors.white.withOpacity(0.5),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withOpacity(0.4),
                        Colors.blueGrey.withOpacity(0.4),
                      ],
                    ),
                    border: const Border.fromBorderSide(BorderSide.none),
                    shadowStrength: 5,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(50),
                    shadowColor: Colors.white.withOpacity(0.24),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          "Roberto",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "01:45",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 15),
                            ),
                            Text(
                              "Outgoing Call",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 15),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GlassContainer(
                        height: 200,
                        width: 200,
                        blur: 3,
                        color: Colors.white.withOpacity(0.5),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withOpacity(0.4),
                            Colors.blueGrey.withOpacity(0.4),
                          ],
                        ),
                        //--code to remove border
                        border: const Border.fromBorderSide(BorderSide.none),
                        shadowStrength: 5,
                        shape: BoxShape.circle,
                        borderRadius: BorderRadius.circular(16),
                        shadowColor: Colors.white.withOpacity(0.24),
                        child: Image.asset(
                          'assets/images/ic_dummy_user.png',
                          scale: 0.8,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(28.0),
                    child: GlassContainer(
                      height: 80,
                      width: double.infinity,
                      blur: 3,
                      color: Colors.white.withOpacity(0.5),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.4),
                          Colors.blueGrey.withOpacity(0.4),
                        ],
                      ),
                      border: const Border.fromBorderSide(BorderSide.none),
                      shadowStrength: 5,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(50),
                      shadowColor: Colors.white.withOpacity(0.24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          Container(
                            width: 60.0,
                            height: 60.0,
                            decoration: const BoxDecoration(
                              color: Colors.blueGrey,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(CupertinoIcons.speaker_3_fill,
                                  color: Colors.white),
                              onPressed: () {},
                            ),
                          ),
                          Container(
                            width: 60.0,
                            height: 60.0,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(CupertinoIcons.phone_down,
                                  color: Colors.white),
                              onPressed: () {
                                // Add your code here to end the call
                              },
                            ),
                          ),
                          Container(
                            width: 60.0,
                            height: 60.0,
                            decoration: const BoxDecoration(
                              color: Colors.blueGrey,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(CupertinoIcons.mic_slash_fill,
                                  color: Colors.white),
                              onPressed: () {
                                // Add your code here to mute the call
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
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
