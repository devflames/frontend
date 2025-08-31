import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_ourtlined_button.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:provider/provider.dart';

class DialerBottomSheetWidget extends StatefulWidget {
  const DialerBottomSheetWidget({super.key});

  @override
  State<DialerBottomSheetWidget> createState() =>
      _DialerBottomSheetWidgetState();
}

class _DialerBottomSheetWidgetState extends State<DialerBottomSheetWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isAskAmountUpdateRequired = false;
  final GlobalKey<AppPrimaryButtonState> buttonKey =
      GlobalKey<AppPrimaryButtonState>();
  TextEditingController _askAmountController = TextEditingController();
  bool isLoading = false;

  void _updateAskAmount() async {
    setState(() {
      isLoading = true;
    });
    await UserProvider.updateUserAskAmount(_askAmountController.text, context);
    setState(() {
      isLoading = false;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryColor))
          : !isAskAmountUpdateRequired
              ? Column(
                  children: [
                    const Text('Your current ask amount is \$20',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        )),
                    const Text(
                      'Do you wanna update your ask amount?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    2.5.h10,
                    Row(
                      children: [
                        Expanded(
                          child: AppOutlinedButton(
                            title: 'Yes',
                            onTap: () {
                              setState(() {
                                isAskAmountUpdateRequired = true;
                              });
                            },
                          ),
                        ),
                        20.w10,
                        Expanded(
                          child: AppOutlinedButton(
                            title: 'No',
                            onTap: () {
                              setState(() {
                                isAskAmountUpdateRequired = false;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              : Column(
                  children: [
                    const Text(
                      'Add your ask amount here',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    2.5.h10,
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter amount';
                          }
                          return null;
                        },
                        controller: _askAmountController,
                        keyboardType: TextInputType.number,
                        decoration: textFieldDecoration(context).copyWith(
                          hintText: 'Enter amount',
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                        ),
                      ),
                    ),
                    4.h10,
                    AppPrimaryButton(
                      child: const Text(
                        'Update',
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _updateAskAmount();
                        }
                      },
                    ),
                    1.5.h10,
                    AppOutlinedButton(
                      key: buttonKey,
                      title: 'Cancel',
                      onTap: () {
                        setState(() {
                          isAskAmountUpdateRequired = false;
                        });
                      },
                    ),
                  ],
                ),
    );
  }
}
