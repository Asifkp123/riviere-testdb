import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class followUpCall_showDialogue extends StatelessWidget {
  const followUpCall_showDialogue({super.key});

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
            text: "Follow up Call",
            fontSize: font12,
            fontweight: wt600,
            color: black1111,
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
              padding: const EdgeInsets.only(bottom: 12,left: 6),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Customer Message",
                  hintStyle: TextStyle(fontSize: font10, color: grey5454),
                  border: InputBorder.none,
                ),
                style: TextStyle(fontSize: font10, color: grey5454),
              ),
            ),
          ),
          sizedBoxHT20,
          Row(
            children: [
              InkWell(
                onTap: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  width: width / 10,
                  height: height / 25,
                  decoration: BoxDecoration(
                    border: Border.all(color: blue3F9D),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Close",
                      fontSize: font12,
                      fontweight: wt500,
                      color: blue3F9D,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  width: width / 10,
                  height: height / 25,
                  decoration: BoxDecoration(
                    border: Border.all(color: blue3F9D),
                    borderRadius: BorderRadius.circular(15),
                    color: blue3F9D,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Submit",
                      fontSize: font12,
                      fontweight: wt500,
                      color: whiteFFFF,
                    ),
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
