import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CountCategoryContainerCRM_GM extends StatelessWidget {
  const CountCategoryContainerCRM_GM(
      {super.key, required this.categoryTitle, required this.count});
  final String categoryTitle;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7), color: blueF3FF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: categoryTitle,
            fontSize: 9,
            fontweight: FontWeight.w400,
            color: grey5454,
          ),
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
