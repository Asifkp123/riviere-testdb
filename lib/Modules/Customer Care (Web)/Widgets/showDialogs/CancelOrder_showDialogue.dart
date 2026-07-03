import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CancelOrder_showDialogue extends StatefulWidget {
  final String id;
  final int index;
  final String callType;
  const CancelOrder_showDialogue({super.key, required this.id, required this.index, required this.callType});

  @override
  State<CancelOrder_showDialogue> createState() => _CancelOrder_showDialogueState();
}

class _CancelOrder_showDialogueState extends State<CancelOrder_showDialogue> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Consumer<ActivityLogsProvider>(
        builder: (context1, value10, child) {
          String dialogTitle = _getDialogTitle();
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: dialogTitle,
                fontSize: font12,
                fontweight: wt600,
                color: black1111,
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.only(right: 130),
                child: Text_Widget(
                  text: "Cancellation Reason",
                  fontSize: font10,
                  fontweight: wt400,
                  color: grey5454,
                ),
              ),
              Container(
                height: height / 18,
                width: width / 5,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: TextField(
                    controller: value10.cancellationReasonCt,
                    decoration: InputDecoration(
                      hintText: "Reason",
                      hintStyle: TextStyle(fontSize: font10, color: grey5454),
                      border: InputBorder.none,
                    ),
                    style: TextStyle(fontSize: font10, color: grey5454),
                  ),
                ),
              ),
              sizedBoxHT10,
              sizedBoxHT20,
              Row(
                children: [
                  InkWell(
                    onTap: isLoading
                        ? null
                        : () {
                            back(context);
                          },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      width: width / 10,
                      height: height / 25,
                      decoration: BoxDecoration(
                          border: Border.all(color: black1111),
                          borderRadius: BorderRadius.circular(15)),
                      child: Center(
                        child: Text_Widget(
                          text: "Close",
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  Consumer<ActivityLogsProvider>(
                    builder: (context1, value10, child) {
                      return InkWell(
                        onTap: isLoading
                            ? null
                            : () async {
                                if (value10.cancellationReasonCt.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text_Widget(
                                        text: "Please enter a cancellation reason",
                                        fontSize: font12,
                                        fontweight: wt400,
                                        color: whiteFFFF,
                                      ),
                                      backgroundColor: red30000,
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                } else {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  try {
                                    await value10.cancelTaskByCustomerCare(
                                        widget.id, widget.index, widget.callType, context);
                                  } catch (e) {
                                    setState(() {
                                      isLoading = false;
                                    });
                                  }
                                }
                              },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          width: width / 10,
                          height: height / 25,
                          decoration: BoxDecoration(
                              border: Border.all(color: red30000),
                              borderRadius: BorderRadius.circular(15),
                              color: red30000),
                          child: Center(
                            child: isLoading
                                ? const SizedBox(
                                    height: 15,
                                    width: 15,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text_Widget(
                                    text: dialogTitle,
                                    fontSize: font12,
                                    fontweight: wt500,
                                    color: whiteFFFF,
                                  ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              )
            ],
          );
        },
      ),
    );
  }

  String _getDialogTitle() {
    switch (widget.callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return 'Cancel Order';
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return 'Cancel Return';
      case 'MARK VACATION':
      case 'VACATION':
        return 'Cancel Vacation';
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
        return 'Cancel Location Shift';
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return 'Cancel New Connection';
      case 'TICKET':
      case 'TICKETS RAISED':
        return 'Cancel Ticket';
      default:
        return 'Cancel Task';
    }
  }
}
