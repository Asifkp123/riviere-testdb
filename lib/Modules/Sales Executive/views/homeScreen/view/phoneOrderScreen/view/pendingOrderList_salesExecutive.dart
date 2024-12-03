import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderCard_salesExicutive.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';

import '../../../../../../../Constants/SizedBox.dart';

class PendingOrdersList_salesExecutive extends StatelessWidget {
  const PendingOrdersList_salesExecutive({super.key});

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
                    builder: (context) => PhoneOrderScreen2(),
                  ));
            },
            child: PendingOrderCard_salesExecutive()),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
