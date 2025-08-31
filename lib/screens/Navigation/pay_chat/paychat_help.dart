import 'package:flutter/material.dart';
import 'package:pinksurfing/models/tutorial_model.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';

class PayChatHelp extends StatefulWidget {
  const PayChatHelp({super.key});

  @override
  State<PayChatHelp> createState() => _PayChatHelpState();
}

class _PayChatHelpState extends State<PayChatHelp> {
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
                  child: getImage(name: "arrow_left_tutorial", type: "2", scale: 2.5),
                ),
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
                          itemCount: payChatHelpList.length,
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
                                  payChatHelpList[index].content,
                                  textAlign: TextAlign.center,
                                  style: normalText.copyWith(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                Text(
                                  payChatHelpList[index].title,
                                  textAlign: TextAlign.center,
                                  style: normalText.copyWith(fontWeight: FontWeight.w300, fontSize: 11),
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
                              payChatHelpList.length,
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

// Dot indicator widget
class DotIndicator extends StatelessWidget {
  const DotIndicator({
    this.isActive = false,
    super.key,
  });

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    var kPrimaryColor = const Color(0xFF2AA7E3);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 12,
      width: 12,
      decoration: BoxDecoration(
        color: isActive ? kPrimaryColor : const Color(0xFF5266E2),
        // border: isActive ? null : Border.all(color: kPrimaryColor),
        borderRadius: const BorderRadius.all(
          Radius.circular(12),
        ),
      ),
    );
  }
}
