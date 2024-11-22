import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CreditHistory_Widget extends StatelessWidget {
  const CreditHistory_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Container(
          // height: height / 1.5,
          width: width / 2.5,
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 10, bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: "Credit History",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: "View More",
                          fontSize: font11,
                          fontweight: wt500,
                          color: blue3F9D,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: blue3F9D,
                          size: 11,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                height: height / 8,
                width: width / 2.6,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: greyE9E9),
                  boxShadow: [
                    BoxShadow(
                      color: black0000.withOpacity(0.1),
                      spreadRadius: -5,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text_Widget(
                      text: "26 AED ",
                      fontSize: font27,
                      color: blue3F9D,
                      fontweight: wt800,
                    ),
                    Text_Widget(
                      text: "Credit payable ",
                      fontSize: font12,
                      color: blue3F9D,
                      fontweight: wt500,
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                height: height / 14,
                width: width / 2.6,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: greyE9E9),
                  boxShadow: [
                    BoxShadow(
                      color: black0000.withOpacity(0.1),
                      spreadRadius: -5,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: "Credit 26 AED",
                      fontSize: font12,
                      color: red3B30,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: "01-07-2024  04:37 PM",
                      fontSize: font10,
                      color: grey5454,
                      fontweight: wt400,
                    )
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  height: height / 14,
                  width: width / 2.6,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: greyE9E9),
                    boxShadow: [
                      BoxShadow(
                        color: black0000.withOpacity(0.1),
                        spreadRadius: -5,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Settled 26 AED",
                        fontSize: font12,
                        color: greenC759,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: "008-06-2024  04:37 PM",
                        fontSize: font10,
                        color: grey5454,
                        fontweight: wt400,
                      )
                    ],
                  )),
              sizedBoxHT10,
              Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  height: height / 14,
                  width: width / 2.6,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: greyE9E9),
                    boxShadow: [
                      BoxShadow(
                        color: black0000.withOpacity(0.1),
                        spreadRadius: -5,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "05-06-2024  04:37 PM",
                        fontSize: font12,
                        color: red3B30,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: "008-06-2024  04:37 PM",
                        fontSize: font10,
                        color: grey5454,
                        fontweight: wt400,
                      )
                    ],
                  )),
              sizedBoxHT10,
            ],
          ),
        ),
      ],
    );
  }
}
