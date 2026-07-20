import 'package:flutter/material.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

Widget buildDownloadButton() {
  return Container(
    height: 60,
    width: 300,
    // padding: EdgeInsets.symmetric(horizontal: 200),
    decoration: BoxDecoration(
      color: blue3F9D,
      borderRadius: BorderRadius.circular(30),
      boxShadow: const [
        BoxShadow(
          color: Color(0xFF333333),
          offset: Offset(0, 4),
          blurRadius: 10,
          spreadRadius: -2,
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          "assets/web/images/excel icon.png",
          width: 35,
          height: 35,
        ),
        SizedBox(
          width:10,
        ),
        Text_Widget(
          text: "Download",
          fontSize: 18,
          fontweight: wt500,
          color: whiteFFFF,
        ),
      ],
    ),
  );
}
