import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';

class CountCategoryContainer extends StatelessWidget {
  const CountCategoryContainer(
      {super.key, required this.categoryTitle, required this.count});
  final String categoryTitle;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7), color: blueF3FF),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: categoryTitle,
            fontSize: 9,
            fontweight: FontWeight.w400,
            color: grey5454,
          ),
          sizedBoxWT15,
          Text_Widget(
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w700,
            color: blue3F9D,
          )
        ],
      ),
    );
  }
}
