import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Buttoncontainer1 extends StatelessWidget {
  const Buttoncontainer1(
      {super.key, required this.image, required this.buttonName});
  final String image;
  final String buttonName;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 26),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // Shadow color
          spreadRadius: 2, // Spread radius
          blurRadius: 5, // Blur radius
          offset: Offset(0, 1), // Changes the position of the shadow
        ),
      ], color: whiteFFFF, borderRadius: BorderRadius.circular(26)),
      child: Center(
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset(
            image,
            color: blue3F9D,
          ),
          sizedBoxWT10,
          Text_Widget(
            text: buttonName,
            fontSize: 14,
            color: black0000,
            fontweight: FontWeight.w600,
          )
        ]),
      ),
    );
  }
}
