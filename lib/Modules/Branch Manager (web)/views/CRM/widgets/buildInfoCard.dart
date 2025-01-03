import 'dart:ui';

import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
Widget buildInfoCard({required String title, required String subtitle}) {
  return Expanded(
    child: Container(
      width: 300,
      height: 60,
      padding: EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: blueDAEE,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          sizedBoxWT10,
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text_Widget(
                  text: title,
                  fontSize: 10,
                  color: black5454,
                  fontweight: FontWeight.w600,
                ),
                Text_Widget(
                  text: subtitle,
                  fontSize: 16,
                  color: blue3F9D,
                  fontweight: FontWeight.w600,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
