import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../Salesman/views/homeScreen/widgets/rescheduleDeliveryButton.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../roomClipper.dart';
import '../../../../../customerDetails_Screen.dart';

class CancelledOrderCard_salesExecutive extends StatelessWidget {
  const CancelledOrderCard_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: () {
        // callNext(CustomerDetailsScreen(), context);
      },
      child: Container(
        width: width / 1.08,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: whiteFFFF,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text_Widget(
                text: "Cancelled Reason",
                fontSize: 9,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text_Widget(
                text: "The product failed quality check before dispatch",
                fontSize: 9,
                fontweight: FontWeight.w400,
                color: redF0303,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  //  constraints: BoxConstraints(maxWidth: width/1.8,),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 3),
                        child: Icon(
                          CupertinoIcons.person,
                          color: blue3F9D,
                          size: 13,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                        child: Text_Widget(
                          text: 'Residency Customer',
                          fontSize: font11,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
                const RescheduleDeliveryButton()
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.corporate_fare_outlined,
                      color: black0000,
                      size: 24,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text_Widget(
                        text: 'Demo Building Name',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    )
                  ],
                ),
                const Stack(
                  children: [
                    SizedBox(
                      width: 30,
                      child: Icon(
                        Icons.circle,
                        size: 14,
                        color: greenCF08,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      child: Icon(
                        Icons.remove_circle,
                        size: 14,
                        color: red30000,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 14,
            ),
            CustomerCardWidget()
          ],
        ),
      ),
    );
  }
}
