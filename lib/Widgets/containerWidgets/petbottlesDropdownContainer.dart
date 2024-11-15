import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../textWidget/texts_Widget.dart';

class petbottlesDropdownContainer extends StatelessWidget {
  final String imageicon_1;
  final String data1;

  petbottlesDropdownContainer({
    super.key,
    required this.data1,
    required String imageicon_1,
  });
  petbottlesDropdownContainer(
      {super.key,
        required this.imageicon_1,
        required this.data1,
      }
      );


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: height / 18,
      width: width / 1.1,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: black1111),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 10,
                // backgroundColor: backgroundColor,
                child: Center(
                    child: Icon(
                  Icons.arrow_upward,
                  size: 13,
                )),
              ),
              sizedBoxWT10,
              Text_Widget(
                text: "Riviere Cup 200 ml ",
                fontSize: font16,
                fontweight: wt600,
                color: black1111,
              ),
            ],
          ),
          sizedBoxWT5,
          Container(
            height: height / 25,
            width: width / 3.6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: whiteF7F7,
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_box_rounded,
                    color: black1111,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: data1,
                    fontSize: font16,
                    fontweight: wt600,
                    color: black1111,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}