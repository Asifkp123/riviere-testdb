import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/salesman_assigned.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/sales_details_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

class PendingOrdersList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  PendingOrdersList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});
  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context84,salesmanPro,child) {
        return ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) => PendingOrderDetailCard_PhoneOrder(
              customerName: salesmanPro.filterSaleManPhoneOrdersList[index].customerName,
              addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
              customerData: salesmanPro.filterSaleManPhoneOrdersList[index],),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount:salesmanPro.filterSaleManPhoneOrdersList.length
        );
      }
    );
  }
}
