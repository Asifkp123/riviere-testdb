import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

import '../../../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../../../Salesman/views/homeScreen/views/sales_details_screen.dart';

class PendingOrdersList_Driver extends StatelessWidget {
  PendingOrdersList_Driver({super.key});

  List<String> customerName = [
    'Customer Name 1',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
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
                      builder: (context) => SalesDetailsScreen(),
                    ));
              },
              child: PendingOrderDetailCard(
                customerName: customerName[index], items: EnquiryModel.dummy(),
              ),
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: customerName.length);
  }
}
