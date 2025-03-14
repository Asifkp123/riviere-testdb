import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/myColors.dart';

class PendingOrdesConfirmationScreen extends StatelessWidget {
  const PendingOrdesConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: Appbar_Widget(title: "Pending Orders", height: 66),
      body: SizedBox(
        width: width,
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                CircleAvatar(
                backgroundColor: Colors.white,
                  radius: 32,
                  child: Image.asset("assets/images/Vector (5).png",scale: 4,),
                ),
                sizedBoxHT10,
                const Text_Widget(text: "No Orders Pending!", fontSize: 13,fontweight: FontWeight.w500,),
                sizedBoxHT5,
                const Text_Widget(text: "All orders have been successfully completed", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                sizedBoxHT15,
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blueF3FF,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    fixedSize: Size(width / 1.5,0),
                    elevation: 0,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "View My Today Sales Report",
                      fontSize: 13,
                      color: blue3F9D,
                      fontweight: wt400,
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
