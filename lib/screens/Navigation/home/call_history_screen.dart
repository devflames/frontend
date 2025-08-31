import 'package:flutter/material.dart';
import 'package:pinksurfing/provider/call_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/Navigation/home/widgets/call_history_list_item_widget.dart';
import 'package:pinksurfing/utils/widgets/appbar_custom.dart';
import 'package:pinksurfing/utils/widgets/blurry_scaffold.dart';
import 'package:provider/provider.dart';

class CallHistoryScreen extends StatefulWidget {
  const CallHistoryScreen({super.key});

  @override
  State<CallHistoryScreen> createState() => _CallHistoryScreenState();
}

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  @override
  void initState() {
    _fetchData();
    super.initState();
  }

  Future<void> _fetchData() async {
    await Provider.of<CallProvider>(context, listen: false)
        .getCallHistory(context: context);
  }

  String currentUserEmail =
      UserProvider.userModel.value.userInfo!.email.toString();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        autoImplyLeading: true,
        title: 'Call History',
      ),
      body: BlurryScaffold(
        child: Consumer<CallProvider>(builder: (context, controller, child) {
          print("inside controller ui, data: ${controller.callHistory}");
          return controller.isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: (controller.callHistory == null ||
                          controller.callHistory.isEmpty)
                      ? const Center(
                          child: Text(
                            "No calls available",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: controller.callHistory.length,
                          itemBuilder: (context, index) {
                            return CallHistoryListItemWidget(
                              callHistory: controller.callHistory[index],
                              isReceiver: currentUserEmail ==
                                  controller.callHistory[index].receiverEmail,
                            );
                          },
                        ),
                );
        }),
      ),
    );
  }
}
