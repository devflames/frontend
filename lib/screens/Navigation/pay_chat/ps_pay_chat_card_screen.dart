import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/profile/widgets/profile_swap_widget.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:pinksurfing/utils/helpers/download_qr_helper.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:pinksurfing/utils/widgets/buttons/app_primary_button.dart';
import 'package:pinksurfing/utils/widgets/flipcard_custom.dart';

class PsPayChatCardScreen extends StatefulWidget {
  static const routeName = "/ps_pay_chat_card";
  const PsPayChatCardScreen({super.key});

  @override
  State<PsPayChatCardScreen> createState() => _PsPayChatCardScreenState();
}

class _PsPayChatCardScreenState extends State<PsPayChatCardScreen> {
  FlipCardController controller = FlipCardController();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(
        "QR link/////////// ${UserProvider.userModel.value.userInfo!.pspayQrcode.toString()}");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              DownloadQRHelper.shareQRCode(UserProvider
                  .userModel.value.userInfo!.pspayQrcode
                  .toString()
                  .split('data:image/png;base64,')
                  .last);
            },
          ),
        ],
      ),
      body: BlurryScaffold(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Expanded(child: const SizedBox()),
              CustomFlipCard(
                front: Center(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: primaryColor,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 30),
                          decoration: const BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          child: const Text(
                            'PS PAY CHAT ID',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  CachedNetworkImage(
                                    imageUrl:
                                        "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                                    imageBuilder: (context, imageProvider) =>
                                        Container(
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.1, // Width of the square
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.1, // Height of the square
                                      decoration: BoxDecoration(
                                        shape: BoxShape.rectangle,
                                        image: DecorationImage(
                                          image: imageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    placeholder: (context, url) => Container(
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.1, // Width of the square
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.1, // Height of the square
                                      color: Colors.grey[200],
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.1,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.1,
                                      color: Colors.grey[200],
                                      child: const Center(
                                        child: Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.of(context).size.width *
                                              0.35,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "${UserProvider.userModel.value.userInfo!.firstName!} ${UserProvider.userModel.value.userInfo!.lastName!}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 18,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          UserProvider.userModel.value.userInfo!
                                                  .industry ??
                                              'Medicine',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          UserProvider
                                              .userModel.value.userInfo!.pspayId
                                              .toString(),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 2),
                            UserProvider.userModel.value.userInfo!
                                        .pspayQrcode !=
                                    null
                                ? Image.memory(
                                    base64Decode(UserProvider
                                        .userModel.value.userInfo!.pspayQrcode
                                        .toString()
                                        .split('data:image/png;base64,')
                                        .last),
                                    width: 70,
                                    height: 70,
                                  )
                                : const SizedBox(),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/globe.svg',
                              height: 18,
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              'www.xyz.com',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                controller: controller,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SwapButton(
                    onTap: () {
                      controller.toggleCard();
                    },
                  ),
                ],
              ),
              const Expanded(child: SizedBox()),
              AppPrimaryButton(
                onPressed: () {
                  DownloadQRHelper.downloadQRCode(UserProvider
                      .userModel.value.userInfo!.pspayQrcode
                      .toString()
                      .split('data:image/png;base64,')
                      .last);
                },
                child: const Text(
                  'Download',
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
