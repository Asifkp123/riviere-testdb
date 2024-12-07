import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/DeliveryProgressIndicator.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/salesmanScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Linearprogressindicator extends StatelessWidget {
  const Linearprogressindicator({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      child: Column(
        children: [
          Row(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 5,
                    backgroundColor: whiteFFFF,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: "Total",
                    fontSize: font12,
                    fontweight: wt500,
                    color: grey5454,
                  )
                ],
              ),
              sizedBoxWT10,
              Row(
                children: [
                  CircleAvatar(
                    radius: 5,
                    backgroundColor: greenC759,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: "Delivered",
                    fontSize: font12,
                    fontweight: wt500,
                    color: grey5454,
                  )
                ],
              ),
              sizedBoxWT10,
              Row(
                children: [
                  CircleAvatar(
                    radius: 5,
                    backgroundColor: blueADE6,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: "Pending",
                    fontSize: font12,
                    fontweight: wt500,
                    color: grey5454,
                  )
                ],
              ),
              sizedBoxWT10,
              Row(
                children: [
                  CircleAvatar(
                    radius: 5,
                    backgroundColor: red3B30,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: "Cancelled",
                    fontSize: font12,
                    fontweight: wt500,
                    color: grey5454,
                  )
                ],
              ),
            ],
          ),
          sizedBoxHT18,
          Column(
            children: [
              Container(
                height: height / 18,
                decoration: BoxDecoration(
                    color: blueEEF8, borderRadius: BorderRadius.circular(12)),
                child: DeliveryProgressIndicator(
                  cancelledCount: 32,
                  deliveredCount: 63,
                  pendingCount: 5,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
