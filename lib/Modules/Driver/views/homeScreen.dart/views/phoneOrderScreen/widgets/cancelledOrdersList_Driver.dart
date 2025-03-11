import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/cancelledOrderDetailCard_Driver.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';

import '../../../../../../Sales Executive/models/customerDetailsModel.dart';

class CancelledOrdersList_Driver extends StatelessWidget {
  const CancelledOrdersList_Driver({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomerDetailsScreenForSalesman(customerData: CustomerDetailsModel.dummy(),),
                  ));
            },
            child: const CancelledOrderDetailCard_Driver()),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
