import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/salesman_assigned.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/sales_details_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class PendingOrdersList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userDesignation;
  String fromWhere;
  PendingOrdersList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone
    ,required this.userDesignation,required this.fromWhere});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Consumer<SalesManProvider>(
      builder: (context84,salesmanPro,child) {
        return salesmanPro.phoneOrderLoader?
        Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
        salesmanPro.filterSaleManPhoneOrdersList.isEmpty?SizedBox(
          height: height/2,
          child:Column(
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
        )
            :ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) => PendingOrderDetailCard_PhoneOrder(
              fromWhere: fromWhere,
              customerName: salesmanPro.filterSaleManPhoneOrdersList[index].customerName,
              addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
              customerData: salesmanPro.filterSaleManPhoneOrdersList[index], userDesignation: userDesignation,),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount:salesmanPro.filterSaleManPhoneOrdersList.length
        );
      }
    );
  }
}
