import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/completedOrderDetailCard_Driver.dart';
import 'package:riviere/Modules/Salesman/widgets/completedSalesDetails.dart';

class CompletedOrdersList_Driver extends StatelessWidget {
  const CompletedOrdersList_Driver({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CompletedSalesDetailsScreen(),
                  ));
            },
            child: const CompletedOrderDetailCard_Driver(
                DeliveredTime: "12:10 PM")),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
