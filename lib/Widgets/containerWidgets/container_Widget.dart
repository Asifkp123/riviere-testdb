import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

class Container_Widget extends StatelessWidget {
  final Color backgroundColor;
  final String title;
  final String paymentData;
  final String countData;
  final Color textColor;

  const Container_Widget({
    super.key,
    required this.backgroundColor,
    required this.title,
    required this.paymentData,
    required this.countData,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: 115,
      width: width,
      margin: const EdgeInsets.only(top: 16, left: 15, right: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: grey.withOpacity(0.3),
              spreadRadius: 0.6,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ]),
      child: Column(
        children: [
          Container(
            height: 45,
            width: width,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(15), topLeft: Radius.circular(15)),
              color: backgroundColor,
            ),
            child: Center(
              child: Text_Widget(
                text: title,
                fontSize: font14,
                fontweight: wt600,
                color: grey5454,
              ),
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            mainAxisAlignment:  title=='Sales By Coupon'?MainAxisAlignment.center:MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             title=='Sales By Coupon'?SizedBox(): Column(
                children: [
                  Text_Widget(
                    text: 'Payments',
                    fontSize: font14,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text: paymentData,
                    fontSize: font14,
                    fontweight: wt800,
                    color: textColor,
                  ),
                ],
              ),
              title=='Sales By Coupon'?SizedBox():    Container(
                margin: const EdgeInsets.only(top: 10, bottom: 10),
                width: 1,
                height: 25,
                color: greyB2B2,
              ),
              Column(
                children: [
                  Text_Widget(
                    text: 'Count',
                    fontSize: font14,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text: countData,
                    fontSize: font14,
                    fontweight: wt800,
                    color: textColor,
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
