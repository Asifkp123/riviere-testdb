import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ConsumptionHistory_Widget extends StatelessWidget {
  const ConsumptionHistory_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Container(
          height: height / 2,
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
                      text: "Consumption History",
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
                        Row(
                          children: [
                            Text_Widget(
                              text: "Sale  : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "04",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Type : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "Coupon",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Monday",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxWT40,
                    //next
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: "FOC    : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "01",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Credit : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "0 AED",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ],
                    ),

                    //next
                    sizedBoxWT40,
                    //next
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: "Total    : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "05",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Total Amount : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "0 AED",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "16/12/2024  04:37 PM",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey5454,
                            )
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              //next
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
                        Row(
                          children: [
                            Text_Widget(
                              text: "Sale  : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "04",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Type : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "Coupon",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Monday",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxWT40,
                    //next
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: "FOC    : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "01",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Credit : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "0 AED",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ],
                    ),

                    //next
                    sizedBoxWT40,
                    //next
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: "Total    : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "05",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Total Amount : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "0 AED",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "16/12/2024  04:37 PM",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey5454,
                            )
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              //next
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
                        Row(
                          children: [
                            Text_Widget(
                              text: "Sale  : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "04",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Type : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "Coupon",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Monday",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxWT40,
                    //next
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: "FOC    : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "01",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Credit : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "0 AED",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ],
                    ),

                    //next
                    sizedBoxWT40,
                    //next
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: "Total    : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "05",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "Total Amount : ",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "0 AED",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: "16/12/2024  04:37 PM",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey5454,
                            )
                          ],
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
