import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/cancelledOrderDetailCard_Driver.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';

import '../../../../../../Sales Executive/models/customerDetailsModel.dart';

class CancelledOrdersList_Driver extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   CancelledOrdersList_Driver({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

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
                    builder: (context) => CustomerDetailsScreenForSalesman(customerData: CustomerDetailsModel.dummy(),addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: '',),
                  ));
            },
            child: const CancelledOrderDetailCard_Driver()),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
