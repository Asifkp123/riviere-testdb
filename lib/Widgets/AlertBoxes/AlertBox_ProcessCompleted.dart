import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../buttonWidgets/primaryButton_Widget.dart';
import '../textWidget/texts_Widget.dart';

class AlertBox_ProcessCompleted extends StatelessWidget {
  const AlertBox_ProcessCompleted({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      title: Text_Widget(
        text: 'Process Completed',
        fontSize: font16,
        fontweight: wt500,
      ),
      content: Text_Widget(
        text: 'Process successfully completed. Confirm to update inventory records.',
        fontSize: font12,
        fontweight: wt400,
      ),
      actions: [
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
        InkWell(
          onTap: () {
            Navigator.pop(context);
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                Future.delayed(Duration(seconds: 1), () {
                  Navigator.pop(context);
                });

                return AlertDialog(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  content: Container(
                    height: height / 5,
                    width: width / 2.5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.white,
                          size: 48,
                        ),
                        SizedBox(height: 16),
                        Text_Widget(
                          text: 'Process Completed',
                          fontSize: font16,
                          fontweight: wt600,
                          color: whiteFFFF,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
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
        ),
      ],
    );
  }
}
