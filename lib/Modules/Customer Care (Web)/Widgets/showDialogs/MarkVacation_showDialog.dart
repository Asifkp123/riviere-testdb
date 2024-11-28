import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class MarkVacation_showDialog extends StatelessWidget {
  const MarkVacation_showDialog({super.key});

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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: "Mark Vaccation",
                fontSize: font12,
                fontweight: wt600,
                color: black1111,
              ),
            ],
          ),
          sizedBoxHT10,
          Row(
            children: [
              Text_Widget(
                text: "Add Vacation Date",
                fontSize: font10,
                fontweight: wt400,
                color: grey9B9B,
              ),
            ],
          ),
          sizedBoxHT5,
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                height: height / 22,
                width: width / 5,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: "05-07-2024",
                      fontSize: font10,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Icon(
                      Icons.calendar_month,
                      size: 15,
                      color: blue3F9D,
                    )
                  ],
                ),
              ),
              sizedBoxWT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                height: height / 22,
                width: width / 5,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: "05-07-2024",
                      fontSize: font10,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Icon(
                      Icons.calendar_month,
                      size: 15,
                      color: blue3F9D,
                    )
                  ],
                ),
              ),
            ],
          ),
          sizedBoxHT15,
          Container(
            height: height / 14,
            width: width / 2.44,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10, top: 7),
              child: Text_Widget(
                text: "Customer Message",
                fontSize: font11,
                fontweight: wt400,
                color: black1111,
              ),
            ),
          ),
          sizedBoxHT10,
          Row(
            children: [
              Text_Widget(
                text: "Assign to",
                fontSize: font10,
                fontweight: wt400,
                color: grey9B9B,
              ),
            ],
          ),
          //checkbutton
          AssignToCheckbox(),
          sizedBoxHT15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: height / 23,
                width: width / 5,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: black0000.withAlpha(20),
                  ),
                ),
                child: Center(
                    child: Text_Widget(
                  text: "Cancel",
                  fontSize: font11,
                  fontweight: wt600,
                  color: blue3F9D,
                )),
              ),
              Container(
                height: height / 23,
                width: width / 5,
                decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                    child: Text_Widget(
                  text: "Submit",
                  fontSize: font11,
                  fontweight: wt600,
                  color: whiteFFFF,
                )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
