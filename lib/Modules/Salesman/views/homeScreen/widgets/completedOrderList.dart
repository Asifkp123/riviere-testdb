import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/widgets/completedSalesDetails.dart';

import '../../../controllers/salesManProvider.dart';

class CompletedOrdersList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   CompletedOrdersList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
        builder: (context84,salesmanPro,child) {
        return ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) =>  CompletedOrderDetailCard(
                DeliveredTime: "12:10 PM", customerData: salesmanPro.filterSaleManPhoneOrdersList[index], addedById: addedById, addedByName: addedByName, addedByPhone: addedByPhone,),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount:salesmanPro.filterSaleManPhoneOrdersList.length);
      }
    );
  }
}
