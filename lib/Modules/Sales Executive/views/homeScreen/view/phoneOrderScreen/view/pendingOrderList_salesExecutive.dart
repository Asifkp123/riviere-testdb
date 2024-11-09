
import 'package:flutter/cupertino.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderCard_salesExicutive.dart';

import '../../../../../../../Constants/SizedBox.dart';


class PendingOrdersList_salesExecutive extends StatelessWidget {
  const PendingOrdersList_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => const PendingOrderCard_salesExecutive(),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
