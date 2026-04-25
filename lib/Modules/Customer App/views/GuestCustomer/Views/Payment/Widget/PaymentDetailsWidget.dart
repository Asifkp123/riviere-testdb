import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../../../Constants/myColors.dart';


Widget PayMentDetailsContainer(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          spreadRadius: 1,
          blurRadius: 5,
          offset: Offset(2, 3),
        ),
      ],
      borderRadius: BorderRadius.circular(20),
      color: Colors.white,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: "Payment details",
          color: Colors.black,
          fontweight: wt400,
          fontSize: width/23.56,
        ),
        sizedBoxHT10,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Price",
              color: grey9B9B,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
            Text_Widget(
              text: "11 AED",
              color: Colors.black,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Discount",
              color: grey9B9B,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
            Text_Widget(
              text: "- 10% AED",
              color: greenE100,
              fontweight: wt500,
              fontSize: width/26.56,
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Delivery charge",
              color: grey9B9B,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
            Text_Widget(
              text: "Free",
              color: greenE100,
              fontweight: wt500,
              fontSize: width/26.56,
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          width: width/1.17,
          height: 1,
          decoration: BoxDecoration(
            color: grey9B9B.withOpacity(0.20),
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Total amount",
              color: Colors.black,
              fontweight: wt400,
              fontSize: width/23.56,
            ),
            Text_Widget(
              text: "10 AED",
              color: Colors.black,
              fontweight: wt400,
              fontSize: width/23.56,
            ),
          ],
        ),
      ],
    ),
  );
}
