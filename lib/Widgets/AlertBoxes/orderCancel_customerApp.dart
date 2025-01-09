import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Constants/my_functions.dart';
import '../textWidget/texts_Widget.dart';

class orderCancel_customerApp extends StatelessWidget {

  orderCancel_customerApp({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            children: [
              Center(child: Image.asset("assets/cancelOrederic.png",scale: 4,)),
              sizedBoxHT15,
              Center(
                child: Text_Widget(
                  text: 'Cancel Order',
                  fontSize: font16,
                  fontweight: wt600,
                  color: black1111,
                ),
              ),
              sizedBoxHT10,

              Center(
                child: Text_Widget(
                  text:
                  'Are you sure you want to cancel this order?',
                  fontSize: font12,
                  fontweight: wt400,
                  color: black1111,
                ),
              ),
            ],
          ),

          sizedBoxHT10,
          Row(
            children: [
              // Cancel Button
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: height / 23,
                  width: width / 3.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "No",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: () {},
                child: Container(
                  height: height / 23,
                  width: width / 3.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: blue3F9D,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Yes",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
