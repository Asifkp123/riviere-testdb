import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/fontSize.dart';

class fileed_emptyGallonBottles_Widget extends StatelessWidget {
  final Color backgroundColor;
  final String data1;
  final String data2;
  final String? text;

  fileed_emptyGallonBottles_Widget({
    super.key,
    required this.backgroundColor,
    required this.data1,
    required this.data2,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;


    var displayText = text ?? 'Filled Five Gallon Bottle';

    return Container(
      height: height / 11,
      width: width / 1.1,
      margin: EdgeInsets.only(top: 5, left: 16, right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              Image.asset("assets/icons/$data2"),
              sizedBoxWT10,
              Text_Widget(
                text: displayText,
                fontSize: font16,
                fontweight: wt600,
                color: black1111,
              ),
            ],
          ),
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: black1111,
                child: Center(child: Icon(Icons.remove, color: whiteFFFF)),
              ),
              sizedBoxWT10,
              Text_Widget(
                text: data1,
                fontSize: font22,
                fontweight: wt500,
                color: black1111,
              ),
              sizedBoxWT10,
              CircleAvatar(
                radius: 12,
                backgroundColor: black1111,
                child: Center(child: Icon(Icons.add, color: whiteFFFF)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

