import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/views/cancelAgreementScreen/cancelAgreement.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/views/shiftCustomerScreen/shiftCustomerScreen.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationPendingOrderDetailCard.dart';

class NotificationPendingOrderList extends StatelessWidget {
  NotificationPendingOrderList({super.key});
  final List<String> pendingReasonType = [
    'Customer deactivated',
    'Shift Customer',
    'Customer deactivated',
    'Shift Customer',
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        pendingReasonType[index] == "Customer deactivated"
                            ? CancelAgreementScreen()
                            : ShiftCustomerScreen(),
                  ));
            },
            child: NotificationPendingOrderDetailCard(
              pendingReason: pendingReasonType[index],
            )),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 4);
  }
}
