import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Constants/my_functions.dart';
import '../../Modules/Store Manager/views/navBar_storeManager/navBar_StoreManager.dart';
import '../textWidget/texts_Widget.dart';

class AlertBoxApprove extends StatelessWidget {
  const AlertBoxApprove({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Approval',
                fontSize: font16,
                fontweight: wt500,
              ),
              Text_Widget(
                text:
                'Are you sure you want to approve this?',
                fontSize: font12,
                fontweight: wt400,
              ),
            ],
          ),
          sizedBoxHT25,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Cancel Button
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              Consumer<SalesExecutiveProvider>(
                builder: (context23,saleExPro,child) {
                  return InkWell(
                    onTap: () {
                      finish(context);
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          Future.delayed(Duration(seconds: 1), () {
                           back(context);
                          });

                          return AlertDialog(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            content: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 38,
                                ),
                                sizedBoxHT8,
                                Text_Widget(
                                  text: 'The approval has been completed successfully.',
                                  fontSize: font16,
                                  fontweight: wt600,
                                  color: whiteFFFF,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      height: height / 23,
                      width: width / 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: blue3F9D,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Confirm",
                          fontSize: font14,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  );
                }
              ),
            ],
          )
        ],
      ),
    );
  }
}

class AlertBoxApproveForSalesExecutive extends StatelessWidget {
  String stockTransferId;
  AlertBoxApproveForSalesExecutive({super.key,required this.stockTransferId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Approval',
                fontSize: font16,
                fontweight: wt500,
              ),
              Text_Widget(
                text:
                'Are you sure you want to approve this?',
                fontSize: font12,
                fontweight: wt400,
              ),
            ],
          ),
          sizedBoxHT25,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Cancel Button
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              Consumer<SalesExecutiveProvider>(
                  builder: (context23,saleExPro,child) {
                    return InkWell(
                      onTap: () {
                        saleExPro.stockTransferApprove(stockTransferId,'','');
                        finish(context);
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            Future.delayed(Duration(seconds: 1), () {
                              back(context);
                            });

                            return AlertDialog(
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              content: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                    size: 38,
                                  ),
                                  sizedBoxHT8,
                                  Text_Widget(
                                    text: 'The approval has been completed successfully.',
                                    fontSize: font16,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        height: height / 23,
                        width: width / 5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: blue3F9D,
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: "Confirm",
                            fontSize: font14,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    );
                  }
              ),
            ],
          )
        ],
      ),
    );
  }
}


// void showCustomSnackBar(BuildContext context, {String message = 'Please wait, processing...', int durationInSeconds = 3}) {
void showCustomSnackBar(BuildContext context,) {
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Row(
        children: [
          Icon(Icons.timer, color: Colors.white),
          SizedBox(width: 8),
          Text(
            'Please wait, processing...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      duration: const Duration(seconds: 3),
      backgroundColor: Colors.blue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(15),
      action: SnackBarAction(
        label: 'OK',
        textColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
    ),
  );
}
