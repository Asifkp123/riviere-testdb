import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationCompletedOrderDetailCard.dart';

class NotificationCompletedOrderList extends StatelessWidget {
  const NotificationCompletedOrderList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) =>
            const NotificationCompletedOrderDetailCard(),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
