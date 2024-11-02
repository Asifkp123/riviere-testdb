import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DeliveryInfoCardWidgets extends StatelessWidget {
  const DeliveryInfoCardWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
            color: blue3F9D,
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
                image: AssetImage("assets/deliverInfoCardBgImage.png"))),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
            ),
            sizedBoxWT10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text_Widget(
                  text: "ABCDEF",
                  fontSize: 15,
                  fontweight: FontWeight.w700,
                  color: whiteFFFF,
                ),
                Row(
                  children: [
                    IconTextButton_Widget(
                        width: 60,
                        image: 'assets/icons/waterBottleIcon.png',
                        label: '100',
                        onPressed: () {}),
                    sizedBoxWT10,
                    IconTextButton_Widget(
                        backgroundColor: whiteFFFF,
                        borderRadius: 10,
                        fontSize: 15,
                        width: 150,
                        iconColor: black0000,
                        labelColor: black0000,
                        image: "assets/mapButton.png",
                        label: 'Share Deliver',
                        onPressed: () {}),
                  ],
                )
              ],
            )
          ],
        ));
  }
}
