import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ServiceAgreement_Widget extends StatelessWidget {
  const ServiceAgreement_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Container(
          height: height / 2.8,
          width: width / 2.35,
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
                      text: "Service Agreements",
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
              sizedBoxHT5,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Extra Agreement",
                          fontSize: font12,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "Sale",
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "01-07-2024  04:37 PM",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT5,
                        Padding(
                          padding: const EdgeInsets.only(top: 15),
                          child: Text_Widget(
                            text: "2     |    13 AED",
                            fontSize: font12,
                            fontweight: wt500,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Lost Agreement",
                          fontSize: font12,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "Deposit",
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "01-07-2024  04:37 PM",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT5,
                        Padding(
                          padding: const EdgeInsets.only(top: 15),
                          child: Row(
                            children: [
                              Text_Widget(
                                text: "1     |    ",
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                              ),
                              Text_Widget(
                                text: "0 AED",
                                fontSize: font12,
                                fontweight: wt500,
                                color: red3B30,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
