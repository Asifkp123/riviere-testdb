import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/completedOrderDetailCard_Driver.dart';
import 'package:riviere/Modules/Salesman/widgets/completedSalesDetails.dart';

class CompletedOrdersList_Driver extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   CompletedOrdersList_Driver({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => InkWell(
            onTap: () {
              // Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //       builder: (context) => CompletedSalesDetailsScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
              //     ));
            },
            child: const CompletedOrderDetailCard_Driver(
                DeliveredTime: "12:10 PM")),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
