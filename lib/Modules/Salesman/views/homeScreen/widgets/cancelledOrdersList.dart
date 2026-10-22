import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/saleCancelPage.dart';
import 'package:riviere/Modules/Salesman/widgets/completedSalesDetails.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../controllers/salesManProvider.dart';

class CancelledOrdersList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userDesignation;
  String fromWhere;
  CancelledOrdersList({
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
            itemBuilder: (context47, index){
              var item= salesmanPro.filterSaleManPhoneOrdersList[index];
              bool isSalesExecutive = fromWhere.toUpperCase() == 'SALES_EXECUTIVE' ||
                  fromWhere.toUpperCase() == 'SALES EXECUTIVE' ||
                  userDesignation.toUpperCase() == 'SALES EXECUTIVE' ||
                  userDesignation.toUpperCase() == 'SALES_EXECUTIVE';

              bool isOrderAssignedToRoute = item.assignedRoute.trim().isNotEmpty &&
                  item.assignedRoute.trim() != 'None' &&
                  item.assignedRoute.trim() != 'Unassigned';

              return InkWell(
                  onTap: () async {
                    if (isSalesExecutive && isOrderAssignedToRoute) {
                      showReadOnlyOrderDetailsDialog(context, item);
                      return;
                    }
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (dialogContext) => WillPopScope(
                        onWillPop: () async => false,
                        child: Center(
                          child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
                        ),
                      ),
                    );
                    if(fromWhere!='BRANCH_MANAGER') {
                      salesmanPro.toggleDismiss();
                      var customerDetailsModel = await salesmanPro
                          .getCustomerDetails(
                        salesmanPro.filterSaleManPhoneOrdersList[index]
                            .customerId,);
                      if (customerDetailsModel != null) {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }

                        if (!context.mounted) return;
                        callNext(CancelSalesDetailsScreenForPhoneOrder(
                          addedByPhone: addedByPhone,
                          addedById: addedById,
                          addedByName: addedByName,
                          customerData: customerDetailsModel,
                          cancelReason: item.cancelReason,
                          addedDate: item.dateTime,), context);
                      }
                    }
                  },


                  child: CancelledOrderDetailCard(
                    customerData: salesmanPro.filterSaleManPhoneOrdersList[index],
                    fromWhere: fromWhere,
                    userDesignation: userDesignation,
                  ));
            },
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount: salesmanPro.filterSaleManPhoneOrdersList.length);
      }
    );
  }
}
class RescheduledOrdersList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userDesignation;
  String fromWhere;
  RescheduledOrdersList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone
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
            itemBuilder: (context47, index){
              var item= salesmanPro.filterSaleManPhoneOrdersList[index];
              bool isSalesExecutive = fromWhere.toUpperCase() == 'SALES_EXECUTIVE' ||
                  fromWhere.toUpperCase() == 'SALES EXECUTIVE' ||
                  userDesignation.toUpperCase() == 'SALES EXECUTIVE' ||
                  userDesignation.toUpperCase() == 'SALES_EXECUTIVE';

              bool isOrderAssignedToRoute = item.assignedRoute.trim().isNotEmpty &&
                  item.assignedRoute.trim() != 'None' &&
                  item.assignedRoute.trim() != 'Unassigned';

              return InkWell(
                  onTap: () async {
                    if (isSalesExecutive && isOrderAssignedToRoute) {
                      showReadOnlyOrderDetailsDialog(context, item);
                      return;
                    }
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (dialogContext) => WillPopScope(
                        onWillPop: () async => false,
                        child: Center(
                          child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
                        ),
                      ),
                    );
                    if(fromWhere!='BRANCH_MANAGER') {
                      salesmanPro.toggleDismiss();
                      var customerDetailsModel = await salesmanPro
                          .getCustomerDetails(
                        salesmanPro.filterSaleManPhoneOrdersList[index]
                            .customerId,);
                      if (customerDetailsModel != null) {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }

                        if (!context.mounted) return;
                        callNext(RescheduledSalesDetailsForPhoneOrder(
                          addedByPhone: addedByPhone,
                          addedById: addedById,
                          addedByName: addedByName,
                          customerData: customerDetailsModel,
                          phoneOrderId: item.phoneOrderId,
                          addedDate: item.dateTime,), context);
                      }
                    }
                  },
                  child: RescheduledOrderCard(
                    customerData: salesmanPro.filterSaleManPhoneOrdersList[index],
                    fromWhere: fromWhere,
                    userDesignation: userDesignation,
                  ));
            },
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount: salesmanPro.filterSaleManPhoneOrdersList.length);
      }
    );
  }
}

