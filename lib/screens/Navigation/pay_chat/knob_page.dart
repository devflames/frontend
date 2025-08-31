import 'package:flutter/material.dart';
import 'package:knob_widget/knob_widget.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/constants/textstyles.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/button_custom.dart';

class KnobPage extends StatefulWidget {
  const KnobPage({super.key});

  @override
  State<KnobPage> createState() => _KnobPageState();
}

class _KnobPageState extends State<KnobPage> {
  final double _minimum = 0;
  final double _maximum = 34;

  late KnobController _controller;
  late double _knobValue;

  void valueChangedListener(double value) {
    if (mounted) {
      setState(() {
        _knobValue = value;
      });
    }
  }

  List<double> knobValue = [
    0.25,
    0.50,
    1,
    1.50,
    2,
    8,
    10,
    13,
    20,
    25,
    35,
    50,
    75,
    100,
    150,
    200,
    300,
    400,
    500,
    750,
    1000,
    1500,
    2000,
    3000,
    4000,
    5000,
    6000,
    7000,
    8000,
    10000,
    12500,
    15000,
    20000,
    25000,
    50000
  ];

  @override
  void initState() {
    super.initState();
    _knobValue = _minimum;
    _controller = KnobController(
      initial: _knobValue,
      minimum: _minimum,
      maximum: _maximum,
      startAngle: 0,
      endAngle: 180,
      precision: 0,
    );
    _controller.addOnValueChangedListener(valueChangedListener);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackColor,
      body: Center(
        child: Container(
          height: ht * 0.6,
          color: const Color(0xFF434243),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            // mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [getImage(name: "img_logo", type: "2")],
              ),
              const Divider(),
              2.h10,
              Container(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  "\$ ${knobValue[int.parse(_knobValue.toStringAsFixed(0))]}",
                  style: appbarHeading,
                ),
              ),
              const SizedBox(height: 75),
              Knob(
                controller: _controller,
                width: 200,
                height: 200,
                style: const KnobStyle(
                  labelStyle: TextStyle(fontSize: 0),
                  showLabels: false,
                  tickOffset: 5,
                  labelOffset: 10,
                  minorTicksPerInterval: 5,
                ),
              ),
              2.h10,
              MyButton(
                height: ht * 0.05,
                shadow: false,
                ontap: () {},
                text: "Proceed",
                fontSize: 14,
                color: Colors.purple,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.removeOnValueChangedListener(valueChangedListener);
    super.dispose();
  }
}
