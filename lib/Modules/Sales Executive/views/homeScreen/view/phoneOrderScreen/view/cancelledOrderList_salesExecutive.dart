import 'package:flutter/cupertino.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/cancelledOrderCard_salesExecutive.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../Salesman/views/homeScreen/widgets/cancelledOrderDetailCard.dart';

class CancelledOrdersList extends StatelessWidget {
  const CancelledOrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: (context, index) =>  SizedBox(),
        // itemBuilder: (context, index) =>  CancelledOrderDetailCard(customerData: null,),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
