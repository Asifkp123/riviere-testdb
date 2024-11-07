import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

class PendingOrdersList extends StatelessWidget {
  const PendingOrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => const PendingOrderDetailCard(),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
