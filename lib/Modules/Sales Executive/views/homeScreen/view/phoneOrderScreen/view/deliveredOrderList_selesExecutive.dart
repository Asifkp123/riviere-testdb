
import 'package:flutter/cupertino.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/deliveredOrderCard_salesExecutive.dart';

import '../../../../../../../Constants/SizedBox.dart';


class DeliveredOrdersList_salesExecutive extends StatelessWidget {
  const DeliveredOrdersList_salesExecutive({super.key,});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,

        itemBuilder: (context, index) =>
        const DeliveredOrderCard_salesExecutive(DeliveredTime: "12:10 PM"),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
