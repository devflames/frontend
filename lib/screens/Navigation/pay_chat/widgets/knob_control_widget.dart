import 'package:flutter/material.dart';
import 'package:knob_widget/knob_widget.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';

import '../../../../utils/constants/color_const.dart';

class KnobControl extends StatefulWidget {
  KnobControl({
    Key? key,
  }) : super(key: key);

  @override
  _KnobControlState createState() => _KnobControlState();
}

class _KnobControlState extends State<KnobControl> {
  final double _minimum = 0;
  final double _maximum = 100;
  late KnobController _controller;
  late double _knobValue;

  bool _throttle = false;

  void valueChangedListener(double value) {
    if (mounted && !_throttle) {
      setState(() {
        _knobValue = value.clamp(_minimum, _maximum);
      });
      // HapticFeedback.lightImpact();
    }
  }

  bool isLoading = false;
  bool isError = false;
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
      precision: 2, // Precision for decimal values
    );
    _controller.addOnValueChangedListener(valueChangedListener);
  }

  void _updateAskAmount() async {
    setState(() {
      isLoading = true;
    });
    await UserProvider.updateUserAskAmount(
        _knobValue.toStringAsFixed(2), context);
    setState(() {
      isLoading = false;
    });
    Navigator.pop(context);
  }

  // Animate the knob value change
  void updateKnobValue(double value) {
    setState(() {
      _throttle = true;
      _knobValue =
          value.clamp(_minimum, _maximum); // Ensure value is within range
      _controller.setCurrentValue(_knobValue); // Update with clamped value
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _throttle = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator(color: primaryColor))
        : Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Display the value in the center
                if (isError)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.warning,
                          color: Colors.red,
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Text(
                          'Please select your ask amount',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                Text(
                  '\$${_knobValue.toStringAsFixed(2)}', // Ensure the value has two decimal places
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 75),
                Knob(
                  controller: _controller,
                  width: 150,
                  height: 150,
                  style: KnobStyle(
                    labelStyle: Theme.of(context).textTheme.bodyLarge,
                    pointerStyle: const PointerStyle(
                      color: Colors.tealAccent,
                    ),
                    controlStyle: const ControlStyle(
                      backgroundColor: Colors.black45,
                      shadowColor: Colors.grey,
                      glowColor: Colors.black,
                    ),
                    tickOffset: 5,
                    labelOffset: 10,
                    minorTicksPerInterval: 10,
                    showMinorTickLabels: true,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                AppPrimaryButton(
                  onPressed: () {
                    _knobValue != 0.0
                        ? {
                            setState(() {
                              isError = false;
                            }),
                            _updateAskAmount(),
                          }
                        : setState(() {
                            isError = true;
                          });
                    ;
                  },
                  child: const Text(
                    'Proceed',
                  ),
                ),
              ],
            ),
          );
  }

  @override
  void dispose() {
    _controller.removeOnValueChangedListener(valueChangedListener);
    super.dispose();
  }
}
