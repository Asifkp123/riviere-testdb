import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/deliveredOrderCard_salesExecutive.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../completedSalesDetails_PhoneOrder.dart';


class DeliveredOrdersList_salesExecutive extends StatelessWidget {
  const DeliveredOrdersList_salesExecutive({super.key,});

  @override
  Widget build(BuildContext context) {
    final List<String> customerTypes = [
      'Residence Customer',
      'Corporate Customer',
      'Shop',
      'Watchman'
    ];

    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,

        itemBuilder: (context, index) =>
        InkWell(
          onTap: () {
            callNext(CompletedsalesdetailsPhoneorder(), context);
          },
            child: DeliveredOrderCard_salesExecutive(
              customerType: customerTypes[index],
              DeliveredTime: "12:10 PM")),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: customerTypes.length);
  }
}
