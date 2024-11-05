import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrderDetailCard.dart';

class CancelledOrdersTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: (context, index) => CancelledOrderDetailCard(),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
