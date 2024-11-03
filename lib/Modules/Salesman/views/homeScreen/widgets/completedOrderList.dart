import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderDetailCard.dart';

class CompletedOrdersList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: (context, index) =>
            CompletedOrderDetailCard(DeliveredTime: "12:10 PM"),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
