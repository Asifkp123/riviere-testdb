import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderDetailCard.dart';

class CompletedOrdersList extends StatelessWidget {
  const CompletedOrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) =>
            const CompletedOrderDetailCard(DeliveredTime: "12:10 PM"),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
