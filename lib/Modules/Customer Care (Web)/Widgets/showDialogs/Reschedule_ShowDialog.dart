import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Reschedule_ShowDialog extends StatelessWidget {
  const Reschedule_ShowDialog({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text_Widget(
            text: "Reschedule",
            fontSize: font12,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(right: 170),
            child: Text_Widget(
              text: "Delivery Date",
              fontSize: font10,
              fontweight: wt400,
              color: grey5454,
            ),
          ),
          sizedBoxHT3,
          Padding(
            padding: const EdgeInsets.only(left: 5),
            child: Row(
              children: [
                Container(
                  height: height / 25,
                  width: width / 6,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                    child: Text_Widget(
                      text: "22-08-2024",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 25,
                  width: width / 35,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.calendar_month,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
          sizedBoxHT10,
          Container(
            height: height / 15,
            width: width / 5,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
              child: Text_Widget(
                text: "Customer Message",
                fontSize: font10,
                fontweight: wt400,
                color: grey5454,
              ),
            ),
          ),
          sizedBoxHT20,
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                width: width / 10,
                height: height / 25,
                decoration: BoxDecoration(
                    border: Border.all(color: blue3F9D),
                    borderRadius: BorderRadius.circular(15)),
                child: Center(
                  child: Text_Widget(
                    text: "Close",
                    fontSize: font12,
                    fontweight: wt500,
                    color: blue3F9D,
                  ),
                ),
              ),
              sizedBoxWT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                width: width / 10,
                height: height / 25,
                decoration: BoxDecoration(
                    border: Border.all(color: blue3F9D),
                    borderRadius: BorderRadius.circular(15),
                    color: blue3F9D),
                child: Center(
                  child: Text_Widget(
                    text: "Submit",
                    fontSize: font12,
                    fontweight: wt500,
                    color: whiteFFFF,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
