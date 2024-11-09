import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/pendingOrderDetailCard_Driver.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

class PendingOrdersList_Driver extends StatelessWidget {
  const PendingOrdersList_Driver({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => const PendingOrderDetailCard_Driver(),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
