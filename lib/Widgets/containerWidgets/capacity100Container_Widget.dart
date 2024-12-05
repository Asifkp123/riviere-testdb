import 'package:flutter/material.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../textWidget/texts_Widget.dart';

class Capacuty100_Container extends StatelessWidget {
  final Color backgroundColor;

  const Capacuty100_Container({
    super.key,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: height / 8.3,
      width: width / 1.1,
      margin: EdgeInsets.only(top: 5, left: 16, right: 16),
      decoration: BoxDecoration(
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //   Center(
          // child: Text_Widget(text: "Capacity - 100",
          //   fontSize:font14,
          //   fontweight: wt600,
          //   color: violet3F9D,
          // ),),
          //   sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 8,
                    backgroundColor: blue8ED0,
                  ),
                  sizedBoxWT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "60",
                        color: violet3F9D,
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: "Filled",
                        color: grey5454,
                        fontSize: font12,
                        fontweight: wt400,
                      ),
                    ],
                  )
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: 8,
                    backgroundColor: grey7C7C,
                  ),
                  sizedBoxWT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "13",
                        color: violet3F9D,
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: "Damaged",
                        color: grey5454,
                        fontSize: font12,
                        fontweight: wt400,
                      ),
                    ],
                  )
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: 8,
                    backgroundColor: greyE9E9,
                  ),
                  sizedBoxWT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "27",
                        color: violet3F9D,
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: "Empty",
                        color: grey5454,
                        fontSize: font12,
                        fontweight: wt400,
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
