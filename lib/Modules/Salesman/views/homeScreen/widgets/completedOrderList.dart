import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/widgets/completedSalesDetails.dart';

class CompletedOrdersList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   CompletedOrdersList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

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
            child: const CompletedOrderDetailCard(DeliveredTime: "12:10 PM")),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
