import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrderDetailCard.dart';

class CancelledOrdersList extends StatelessWidget {
  const CancelledOrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => const CancelledOrderDetailCard(),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
