import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:riviere/Widgets/containerWidgets/stockTransferContainer_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../textWidget/texts_Widget.dart';

Widget tranferListStockTranferApproved(BuildContext context) {
  var width = MediaQuery.of(context).size.width;

  return ListView.builder(
    itemCount: 2,
    shrinkWrap: true,
    physics: ScrollPhysics(),
    itemBuilder: (context, index) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        margin: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
        decoration: BoxDecoration(
          color: blueF3FF,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                           Icon(
                            CupertinoIcons.arrow_down_circle_fill,
                            color: grey5D5D,
                            size: 18,
                          ),
                          sizedBoxWT3,
                          Text_Widget(
                            text: 'Transfer From : ',
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: 'Route 102',
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                      Text_Widget(
                        text: '08/12/2024',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text_Widget(
                        text: 'Approved',
                        fontSize: font14,
                        fontweight: wt500,
                        color: greenB315,
                      ),
                      Text_Widget(
                        text: '10:00 AM',
                        fontSize: font14,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            StockTransferContainer_Widget(
              filledCount: 20,
              emptyCount: 10,
              items: [
                {'label': 'Hot & Cool Dispenser', 'count': '3'},
                {'label': 'Mini Water Dispenser', 'count': '4'},
                {'label': 'Bottle Rak', 'count': '4'},
                {'label': '330 ml x 24 Pcs', 'count': '100'},
              ],
              // backgroundColor: blueF3FF, // Uncomment if background color is needed
            ),
          ],
        ),
      );
    },
  );
}
