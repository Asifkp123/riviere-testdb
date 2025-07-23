import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

import '../../../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../../../Salesman/views/homeScreen/views/sales_details_screen.dart';

class PendingOrdersList_Driver extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  PendingOrdersList_Driver({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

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
                      builder: (context) => SalesDetailsScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
                    ));
              },
              child: PendingOrderDetailCard(
                customerName: customerName[index], items: EnquiryModel.dummy(),
                addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,from:'driver', userJobRole: '',
              ),
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: customerName.length);
  }
}
