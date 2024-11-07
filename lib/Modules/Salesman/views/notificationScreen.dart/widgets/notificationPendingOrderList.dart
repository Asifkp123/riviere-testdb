import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationPendingOrderDetailCard.dart';

class NotificationPendingOrderList extends StatelessWidget {
  const NotificationPendingOrderList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) =>
            const NotificationPendingOrderDetailCard(),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
