import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../textWidget/texts_Widget.dart';

class fileed_emptyGallonBottlesWithBox_Widget extends StatelessWidget {
  final Color backgroundColor;
  final Color smallContainerColour;
  final String data1;
  final String data2;
  final String data3;
  final String imageicon_1;

  fileed_emptyGallonBottlesWithBox_Widget({
    super.key,
    required this.backgroundColor,
    required this.smallContainerColour,
    required this.data1,
    required this.data2,
    required this.data3,
    required this.imageicon_1,
  });
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      // height:height/11,
      // width: width/1.1,
      // margin:  EdgeInsets.only(top: 5,left: 16,right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                "assets/icons/$data2",
                scale: 4,
              ),
              sizedBoxWT10,
              Text_Widget(
                text: "Filled Five Gallon Bottle ",
                fontSize: font16,
                fontweight: wt600,
                color: black1111,
              ),
            ],
          ),
          sizedBoxWT5,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            height: height / 20,
            width: width / 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: smallContainerColour,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  "assets/icons/$imageicon_1",
                  scale: 4,
                ),
                sizedBoxWT5,
                Text_Widget(
                  text: data3,
                  fontSize: font16,
                  fontweight: wt600,
                  color: black1111,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
