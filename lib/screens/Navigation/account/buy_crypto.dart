import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/provider/helper_provider.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:pinksurfing/utils/widgets/bg_scaffold.dart';

import '../../../utils/constants/color_const.dart';
import '../../../utils/constants/textstyles.dart';
import '../../../utils/widgets/button_custom.dart';
import '../../../utils/widgets/dropdown_custom.dart';
import '../../../utils/widgets/textfield_custom.dart';

class BuyCryptoPage extends StatefulWidget {
  final String cryptotype;
  const BuyCryptoPage({super.key, required this.cryptotype});

  @override
  State<BuyCryptoPage> createState() => _BuyCryptoPageState();
}

class _BuyCryptoPageState extends State<BuyCryptoPage> {
  late final TextEditingController amountController;
  late final TextEditingController addressController;
  RxBool loading = false.obs;

  List<String> currencyList = ["BTC", "ETH", "USDT", "MYBIZ"];
  @override
  void initState() {
    amountController = TextEditingController();
    addressController = TextEditingController();
    Future.delayed(Duration.zero, () async {
      loading(true);
      await HelperProvider.geCryptoMarketData(context).then((value) => loading(false));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String defaultCoinValue = widget.cryptotype;
    log("def val :: $defaultCoinValue");
    return BgScaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: borderColor))),
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                alignment: Alignment.centerLeft,
                child: Text(
                  "Buy",
                  style: appbarHeading.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Obx(
        () => loading.isFalse
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  1.h10,
                  const Text(
                    "BUY",
                    style: TextStyle(color: whiteColor, fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  2.h10,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                      clipBehavior: Clip.none,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        decoration: BoxDecoration(
                          // color: whiteColor,
                          border: Border.all(width: 2, color: Colors.indigo),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "USD",
                                  style: TextStyle(color: whiteColor),
                                ),
                                CustomTextfield(
                                  fillcolor: blackColor,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 0),
                                  shadow: false,
                                  borderRadius: 10,
                                  controller: amountController,
                                  onChanged: (v) {},
                                  hint: "0000",
                                ),
                              ],
                            ),
                            2.h10,
                            Align(
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "~0",
                                    style: normalText.copyWith(fontSize: 18),
                                  ),
                                  1.h10,
                                  Obx(
                                    () {
                                      final cryptoData = HelperProvider.cryptoData.value;
                                      if (cryptoData.latestMarketData != null) {
                                        final ethData = cryptoData.latestMarketData!.eth;
                                        if (ethData != null && ethData.change24 != null) {
                                          return Text(
                                            "Current Price 1 $defaultCoinValue = ${ethData.change24} USD",
                                            style: normalText.copyWith(fontSize: 10),
                                          );
                                        } else {
                                          return Text(
                                            "Current Price data is unavailable",
                                            style: normalText.copyWith(fontSize: 10),
                                          );
                                        }
                                      } else {
                                        return Text(
                                          "Crypto data is unavailable",
                                          style: normalText.copyWith(fontSize: 10),
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                            2.h10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  "Send",
                                  style: TextStyle(color: whiteColor),
                                ),
                                MyDropDown(
                                  onChange: (val) {
                                    setState(() {
                                      defaultCoinValue = val!;
                                    });
                                  },
                                  fillColor: Colors.black,
                                  textColor: whiteColor,
                                  array: currencyList,
                                  defaultValue: defaultCoinValue,
                                ),
                              ],
                            ),
                            2.h10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Address",
                                  style: TextStyle(color: whiteColor),
                                ),
                                CustomTextfield(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 0),
                                  shadow: false,
                                  borderRadius: 10,
                                  fillcolor: blackColor,
                                  controller: amountController,
                                  onChanged: (v) {},
                                  hint: "Wallet Address",
                                ),
                              ],
                            ),
                            2.h10,
                            Align(
                              alignment: Alignment.center,
                              child: MyButton(
                                height: ht * 0.07,
                                width: wd * 0.4,
                                ontap: () {},
                                text: "BUY",
                                fontSize: 15,
                                shadow: false,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : const Center(
                child: CircularProgressIndicator(),
              ),
      ),
    );
  }
}
