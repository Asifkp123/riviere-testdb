import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/roomClipper.dart';

class PendingOrderDetailCard extends StatelessWidget {
  const PendingOrderDetailCard(
      {super.key,
      this.ordersCount,
      this.customerName,
      this.isFromSalesmanRoute = false});
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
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
                    Icon(
                      CupertinoIcons.person,
                      color: blue3F9D,
                      size: 13,
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: 'Residence Customer',
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              if (isFromSalesmanRoute)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7),
                  height: 30,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(13)),
                  child: Row(
                    children: [
                      Image.asset("assets/icons/updateTimeIcon.png"),
                      sizedBoxWT5,
                      Center(
                        child: Text_Widget(
                          text: "12.30",
                          fontSize: 10,
                          fontweight: FontWeight.w400,
                        ),
                      )
                    ],
                  ),
                )
              else
                Consumer<Salesmanhomescreencontroller>(
                  builder: (context, ref, child) {
                    return ref.isUpdateDeliveryTime == true &&
                            customerName == 'Customer Name 1'
                        ? EditDeliveryTimeButton()
                        : UpdateDeliveryTimeButton();
                  },
                ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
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
          CustomerCardWidget(
            customereName: customerName,
          )
        ],
      ),
    );
  }
}
