import 'package:flutter/material.dart';
import 'package:flutter_chat_bubble/chat_bubble.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat_help.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/knob_page.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/textfield_custom.dart';
import 'package:gradient_icon/gradient_icon.dart';

class ChannelChat extends StatefulWidget {
  static const routeName = "/channelChat";
  const ChannelChat({super.key});

  @override
  State<ChannelChat> createState() => _ChannelChatState();
}

class _ChannelChatState extends State<ChannelChat> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(14, 14, 22, 1),
        appBar: customAppbar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: GestureDetector(
              onTap: () {
                showDialog(
                    context: context,
                    builder: (_) {
                      return const ChatHelp();
                    });
              },
              child: getImage(name: "question_mark_tab", type: "2", scale: 5),
            ),
          ),
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: 50,
              decoration: const BoxDecoration(
                border:
                    Border(bottom: BorderSide(width: 1, color: borderColor)),
                gradient: LinearGradient(colors: gradientColorList),
              ),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      getImage(name: "coins", type: "2", scale: 3),
                      1.w10,
                      const Text(
                        "0 MyBiz",
                        style: normalText,
                      ),
                    ],
                  ),
                  Expanded(
                    child: CustomTextfield(
                      border: false,
                      padding: const EdgeInsets.only(left: 20, right: 10),
                      contentPadding: EdgeInsets.zero,
                      borderRadius: 10,
                      height: 30,
                      fillcolor: blackColor,
                      shadow: true,
                      prefix: const Icon(
                        Icons.search,
                        color: whiteColor,
                      ),
                      controller: searchController,
                      onChanged: (v) {},
                      hint: "",
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      nextPageRoute(context, const KnobPage());
                    },
                    child:
                        getImage(name: "pay_chat_dialer", type: "2", scale: 3),
                  ),
                  1.w10,
                  getImage(name: "img_contact", type: "1", scale: 4),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/banner.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 18.0),
                      child: Image.asset(
                        'assets/images/ic_dummy_user.png',
                        height: 65,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child: Container(
                    height: ht * 0.7,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color.fromRGBO(78, 48, 233, 1),
                          Color.fromRGBO(204, 3, 163, 1),
                          Color.fromRGBO(204, 3, 163, 1),
                          Color.fromRGBO(204, 3, 163, 1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(14, 14, 22, 1),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: SingleChildScrollView(
                          child: SizedBox(
                            height: ht * 0.7,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            children: <Widget>[
                                              Image.asset(
                                                'assets/images/img_bmenu_back.png',
                                                scale: 2.5,
                                              ),
                                              Positioned(
                                                top: 6.0,
                                                left: 6.0,
                                                child: Image.asset(
                                                  'assets/images/ic_dummy_user.png',
                                                  scale: 2.6,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          const Column(
                                            children: [
                                              Text(
                                                'John',
                                                style: TextStyle(
                                                    color: Colors.white),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 38.0),
                                        child: ChatBubble(
                                          padding: const EdgeInsets.all(15),
                                          elevation: 3,
                                          shadowColor: Colors.white,
                                          backGroundColor: Colors.black,
                                          clipper: ChatBubbleClipper6(
                                              type: BubbleType.receiverBubble),
                                          child: const Text(
                                            "HI this is John this is my channel for invent is tp post open discuss Please dont post specific ideas",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                //2nd column
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          const Column(
                                            children: [
                                              Text(
                                                'John',
                                                style: TextStyle(
                                                    color: Colors.white),
                                              )
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Stack(
                                            children: <Widget>[
                                              Image.asset(
                                                'assets/images/img_bmenu_back.png',
                                                scale: 2.5,
                                              ),
                                              Positioned(
                                                top: 6.0,
                                                left: 6.0,
                                                child: Image.asset(
                                                  'assets/images/ic_dummy_user.png',
                                                  scale: 2.6,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 38.0),
                                        child: ChatBubble(
                                          padding: const EdgeInsets.all(15),
                                          elevation: 3,
                                          shadowColor: Colors.white,
                                          backGroundColor: Colors.black,
                                          clipper: ChatBubbleClipper6(
                                              type: BubbleType.sendBubble),
                                          child: const Text(
                                            "HI this is John this is my channel for invent is tp post open discuss Please dont post specific ideas",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                //3rd column
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            children: <Widget>[
                                              Image.asset(
                                                'assets/images/img_bmenu_back.png',
                                                scale: 2.5,
                                              ),
                                              Positioned(
                                                top: 6.0,
                                                left: 6.0,
                                                child: Image.asset(
                                                  'assets/images/ic_dummy_user.png',
                                                  scale: 2.6,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          const Column(
                                            children: [
                                              Text(
                                                'John',
                                                style: TextStyle(
                                                    color: Colors.white),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 38.0),
                                        child: ChatBubble(
                                          padding: const EdgeInsets.all(15),
                                          elevation: 3,
                                          shadowColor: Colors.white,
                                          backGroundColor: Colors.black,
                                          clipper: ChatBubbleClipper6(
                                              type: BubbleType.receiverBubble),
                                          child: const Text(
                                            "HI this is John this is my channel for invent is tp post open discuss Please dont post specific ideas",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Container(
                      height: 80, // adjust as needed
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20), // adjust as needed
                          topRight: Radius.circular(20), // adjust as needed
                        ),
                        border: Border.all(
                          color: Colors.white, // color of the border
                          width: 0.6, // width of the border
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 18.0, right: 18.0, bottom: 4.0),
                    child: SizedBox(
                      height: 50,
                      child: TextField(
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.black,
                          hintText: 'Send message',
                          hintStyle: const TextStyle(color: Colors.white),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                                color: Colors.white, width: 0.6),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                                color: Colors.white, width: 0.6),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                                color: Colors.white, width: 0.6),
                          ),
                          suffixIcon:
                              // Icon(Icons.send)
                              const Padding(
                            padding: EdgeInsets.only(top: 0.0, bottom: 12.0),
                            child: GradientIcon(
                              icon: Icons.send,
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color.fromRGBO(78, 48, 233, 1),
                                  Color.fromRGBO(204, 3, 163, 1),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
