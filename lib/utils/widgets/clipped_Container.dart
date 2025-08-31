import 'package:flutter/material.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/clipper_path.dart';

class ClippedContainer extends StatelessWidget {
  final String cornorButtonName;
  final Widget child;
  final Function()? ontapAdd;
  const ClippedContainer(
      {super.key,
      required this.cornorButtonName,
      required this.child,
      this.ontapAdd});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CustomPaint(
            painter: LinePainter(),
            child: ClipRRect(
              child: ClipPath(
                clipper: CustomShapeClipper(),
                clipBehavior: Clip.antiAliasWithSaveLayer,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    // color: const Color(0xFF101117),
                    color: const Color.fromRGBO(14, 14, 22, 1),
                    border: Border.all(color: borderColor, width: 1),
                    borderRadius: const BorderRadius.all(
                      Radius.circular(defaultPadding * 2.5),
                    ),
                  ),
                  height: ht * 0.365,
                  width: wd,
                  child: child,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                bottom: 5.0, right: 20), // Adjust the value as needed
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: ontapAdd,
                  child: getImage(name: "img_add_contact", type: "2", scale: 3),
                ),
                0.2.h10,
                Text(
                  cornorButtonName,
                  style: normalText.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 8,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class LinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double width = size.width;
    double height = size.height;

    Offset startPoint = Offset(width * 0.7, height);

    Offset endPoint = Offset(width, height * 0.6);

    // Draw line
    Paint paint = Paint()
      ..color = borderColor
      ..strokeWidth = 1;

    canvas.drawLine(startPoint, endPoint, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
