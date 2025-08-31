import 'package:flutter/material.dart';
import 'package:pinksurfing/models/tutorial_model.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/paychat_help.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';

class ChatHelp extends StatefulWidget {
  const ChatHelp({super.key});

  @override
  State<ChatHelp> createState() => _ChatHelpState();
}

class _ChatHelpState extends State<ChatHelp> {
  late PageController _pageController;
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: SizedBox(
              width: wd,
              child: getImage(
                name: "tutorial_bg",
                type: "2",
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap: () {
                      _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
                    },
                    child: getImage(name: "arrow_left_tutorial", type: "2", scale: 2.5)),
                SizedBox(
                  width: wd * 0.62,
                  height: ht * 0.4,
                  child: Column(
                    children: [
                      getImage(name: "question_mark_tutorial", type: "2", scale: 4),
                      0.5.h10,
                      Flexible(
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: chatHelpList.length,
                          onPageChanged: (int index) {
                            setState(() {
                              _pageIndex = index;
                            });
                          },
                          itemBuilder: (BuildContext context, int index) {
                            return Column(
                              // mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  chatHelpList[index].content,
                                  textAlign: TextAlign.center,
                                  style: normalText.copyWith(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                Text(
                                  chatHelpList[index].title,
                                  textAlign: TextAlign.center,
                                  style: normalText.copyWith(fontWeight: FontWeight.w300, fontSize: 12),
                                ),
                                1.h10,
                              ],
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ...List.generate(
                              chatHelpList.length,
                              (index) => Padding(
                                padding: const EdgeInsets.only(right: defaultPadding * 1.5),
                                child: DotIndicator(isActive: index == _pageIndex),
                              ),
                            ),
                          ],
                        ),
                      ),
                      0.5.h10,
                      MyButton(
                        ontap: () {
                          Navigator.of(context).pop();
                        },
                        text: "Close",
                        shadow: false,
                        fontSize: 12,
                        height: 30,
                        width: wd * 0.4,
                        color: Colors.purpleAccent,
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                    );
                  },
                  child: getImage(name: "arrow_right_tutorial", type: "2", scale: 2.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
