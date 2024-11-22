import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PhoneOrder_showDialogue extends StatefulWidget {
  const PhoneOrder_showDialogue({super.key});

  @override
  State<PhoneOrder_showDialogue> createState() =>
      _PhoneOrder_showDialogueState();
}

class _PhoneOrder_showDialogueState extends State<PhoneOrder_showDialogue> {
  bool isChecked = false;
  void toggleCheckbox(bool value) {
    // Handle checkbox state changes
    isChecked = value;
  }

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
            text: "Phone Order",
            fontSize: font12,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT5,
          Row(
            children: [
              Text_Widget(
                text: "Order Date",
                fontSize: font10,
                fontweight: wt400,
                color: grey9B9B,
              ),
            ],
          ),
          sizedBoxHT5,
          Container(
            height: height / 22,
            width: width / 2.8,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "From Date",
                    fontSize: font10,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  Icon(
                    Icons.calendar_month,
                    color: blue3F9D,
                    size: 15,
                  )
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Container(
            height: height / 10,
            width: width / 2.8,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Five Gallon Bottle",
                        fontSize: font12,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                      Text_Widget(
                        text: "6.5 AED / Bottle",
                        fontSize: font12,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.sell_outlined,
                            size: 17,
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Sales",
                            fontSize: font12,
                            fontweight: wt600,
                            color: black1111,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 12,
                            child: Icon(
                              Icons.remove,
                              color: blue3F9D,
                              size: 15,
                            ),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "12",
                            fontSize: font14,
                            fontweight: wt500,
                            color: black1111,
                          ),
                          sizedBoxWT10,
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: blueF3FF,
                            child: Icon(
                              Icons.add,
                              color: blue3F9D,
                              size: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Container(
            height: height / 28,
            width: width / 2.8,
            decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text_Widget(
                  text: "Add other product",
                  fontSize: font11,
                  fontweight: wt400,
                  color: blue3F9D,
                ),
                sizedBoxWT5,
                Icon(
                  Icons.add,
                  color: blue3F9D,
                  size: 14,
                ),
                sizedBoxWT10,
              ],
            ),
          ),
          sizedBoxHT10,
          Container(
            height: height / 14,
            width: width / 2.8,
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
              Icon(
                Icons.verified,
                color: greenC759,
                size: 17,
              ),
              sizedBoxWT5,
              Text_Widget(
                text: "Very Urgent Order",
                fontSize: font10,
                fontweight: wt500,
                color: grey5454,
              )
            ],
          ),
          sizedBoxHT10,
          Row(
            children: [
              Text_Widget(
                text: "Payment Type",
                fontSize: font10,
                fontweight: wt500,
                color: black1111,
              ),
            ],
          ),
          //radiobutton
          sizedBoxHT10,
          // Row(
          //   children: [
          //     Text(
          //       'Salesman',
          //       style: TextStyle(fontSize: 17.0),
          //     ),
          //     SizedBox(width: 10), // Adds space between Text and Checkbox
          //     Checkbox(
          //       checkColor:
          //           Colors.white, // You can replace whiteFFFF with Colors.white
          //       activeColor:
          //           Color(0xFF3F9DFF), // Replacing blue3F9D with Color code
          //       value: isChecked,
          //       onChanged: toggleCheckbox,
          //     ),
          //   ],
          // ),

          sizedBoxHT10,
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: height / 23,
                width: width / 5.3,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: "Upload Transaction Document",
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      color: blue3F9D,
                      size: 17,
                    )
                  ],
                ),
              ),
            ],
          ),

          //checkbox
          sizedBoxHT15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: height / 23,
                width: width / 5.7,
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
                width: width / 5.7,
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
