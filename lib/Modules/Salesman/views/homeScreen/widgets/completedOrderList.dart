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
  String userDesignation;
  String fromWhere;
  CompletedOrdersList({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    this.userDesignation = '',
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Consumer<SalesManProvider>(
        builder: (context84,salesmanPro,child) {
        return salesmanPro.phoneOrderLoader?
        Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
        salesmanPro.filterSaleManPhoneOrdersList.isEmpty?SizedBox(
          height: height/2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              Text(
                "No Phone Orders Yet",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[500],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
          ),
        ):ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context58, index) =>  CompletedOrderDetailCard(
                DeliveredTime: "", customerData: salesmanPro.filterSaleManPhoneOrdersList[index],
              addedById: addedById, addedByName: addedByName, addedByPhone: addedByPhone,fromWhere: fromWhere, userDesignation: userDesignation,),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount:salesmanPro.filterSaleManPhoneOrdersList.length);
      }
    );
  }
}
