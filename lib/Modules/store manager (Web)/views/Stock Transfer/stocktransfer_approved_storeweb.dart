import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stocktransfer_pending_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';

class StocktransferApprovedStoreweb extends StatelessWidget {
  const StocktransferApprovedStoreweb({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Consumer<DbProviderForStoreOperator>(
        builder: (context1,value,child) {
          return Column(
            children: [
              sizedBoxHT15,
              Text('No Approved data'),
              // loaded section ...........
              // ListView.builder(
              //   itemCount: 2,
              //   shrinkWrap: true,
              //   physics: NeverScrollableScrollPhysics(),
              //   itemBuilder: (context, index) {
              //     return Container(
              //       margin: EdgeInsets.symmetric(vertical: 14),
              //       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              //       decoration: BoxDecoration(
              //         color: whiteFFFF,
              //         borderRadius: BorderRadius.circular(13),
              //         boxShadow: [
              //           BoxShadow(
              //             color: grey.withOpacity(0.2),
              //             spreadRadius: 1,
              //             blurRadius: 4,
              //             offset: const Offset(0, 1),
              //           ),
              //         ],
              //       ),
              //       child: Column(
              //         children: [
              //           Row(
              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //             children: [
              //               SizedBox(
              //                 child: Column(
              //                   crossAxisAlignment: CrossAxisAlignment.start,
              //                   children: [
              //                     Text_Widget(
              //                       text: "3433",
              //                       fontSize: font16,
              //                       fontweight: wt500,
              //                     ),
              //                     Text_Widget(
              //                       text: '08/12/2024',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //               SizedBox(
              //                 child: Column(
              //                   crossAxisAlignment: CrossAxisAlignment.end,
              //                   children: [
              //                     Text_Widget(
              //                       text: 'Approved',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                       color: greenB315,
              //                     ),
              //                     Text_Widget(
              //                       text: '09:00 AM',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                       color: grey5454,
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //             ],
              //           ),
              //           StockTransferContainer_Widget(
              //             title: 'Loaded',
              //             filledCount: 10,
              //             emptyCount: 0,
              //             items: [
              //               ...value.petBottlesLoadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //               ...value.accessoriesLoadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //             ],
              //             icon: CupertinoIcons.arrow_up_circle_fill,
              //             color: greenA140,
              //             backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
              //           ),
              //         ],
              //       ),
              //     );
              //   },
              // ),
              //
              //
              // // loaded and unloaded list..........
              // sizedBoxHT15,
              // ListView.builder(
              //   shrinkWrap: true,
              //   itemCount: 2,
              //   physics: ScrollPhysics(),
              //   itemBuilder: (context, index) {
              //     return Container(
              //       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              //       decoration: BoxDecoration(
              //         color: whiteFFFF,
              //         borderRadius: BorderRadius.circular(16),
              //         boxShadow: [
              //           BoxShadow(
              //             color: grey.withOpacity(0.2),
              //             spreadRadius: 1,
              //             blurRadius: 4,
              //             offset: const Offset(0, 1),
              //           ),
              //         ],
              //       ),
              //       margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
              //       child: Column(
              //         children: [
              //           // Header Section (Route & Date)
              //           Row(
              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //             children: [
              //               SizedBox(
              //                 child: Column(
              //                   crossAxisAlignment: CrossAxisAlignment.start,
              //                   children: [
              //                     Text_Widget(
              //                       text: "Route 106",
              //                       fontSize: font16,
              //                       fontweight: wt500,
              //                     ),
              //                     Text_Widget(
              //                       text: '08/12/2024',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //               SizedBox(
              //                 child: Column(
              //                   crossAxisAlignment: CrossAxisAlignment.end,
              //                   children: [
              //                     Text_Widget(
              //                       text: 'Approved',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                       color: greenB315,
              //                     ),
              //                     Text_Widget(
              //                       text: '11:30 AM',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                       color: grey5454,
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //             ],
              //           ),
              //
              //           StockTransferContainer_WidgetClose(
              //             title: 'UnLoaded',
              //             filledCount: 10,
              //             emptyCount: 0,
              //             items: [
              //               // Unloaded PET Bottles
              //               ...value.petBottlesUnloadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //               // Unloaded Accessories
              //               ...value.accessoriesUnloadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //             ],
              //             icon: CupertinoIcons.arrow_down_circle_fill,
              //             color: grey5454,
              //             backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
              //             items2: [],
              //           ),
              //
              //           StockTransferContainer_WidgetClose(
              //             title: 'Loaded',
              //             filledCount: 10,
              //             emptyCount: 0,
              //             items: [
              //               // Loaded PET Bottles
              //               ...value.petBottlesLoadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //               // Loaded Accessories
              //               ...value.accessoriesLoadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //             ],
              //             icon: CupertinoIcons.arrow_up_circle_fill,
              //             color: greenA140,
              //             backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
              //             items2: [],
              //           ),
              //         ],
              //       ),
              //     );
              //   },
              // ),
              //
              //
              // // unlose section.......
              // sizedBoxHT15,
              // ListView.builder(
              //   itemCount: 3,
              //   shrinkWrap: true,
              //   physics: NeverScrollableScrollPhysics(),
              //   itemBuilder: (context, index) {
              //     return Container(
              //       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              //       decoration: BoxDecoration(
              //         color: whiteFFFF,
              //         borderRadius: BorderRadius.circular(16),
              //         boxShadow: [
              //           BoxShadow(
              //             color: grey.withOpacity(0.2),
              //             spreadRadius: 1,
              //             blurRadius: 4,
              //             offset: const Offset(0, 1),
              //           ),
              //         ],
              //       ),
              //       child: Column(
              //         children: [
              //           Row(
              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //             children: [
              //               SizedBox(
              //                 child: Column(
              //                   crossAxisAlignment: CrossAxisAlignment.start,
              //                   children: [
              //                     Text_Widget(
              //                       // text: routeName ?? "Route Name",
              //                       text: "343",
              //                       fontSize: font16,
              //                       fontweight: wt500,
              //                     ),
              //                     Text_Widget(
              //                       text: '08/12/2024',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //               SizedBox(
              //                 child: Column(
              //                   crossAxisAlignment: CrossAxisAlignment.end,
              //                   children: [
              //                     Text_Widget(
              //                       text: 'Approved',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                       color: greenB315,
              //                     ),
              //                     Text_Widget(
              //                       text: '06:00 PM',
              //                       fontSize: font14,
              //                       fontweight: wt500,
              //                       color: grey5454,
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //             ],
              //           ),
              //           StockTransferContainer_Widget(
              //             title: 'UnLoaded',
              //             filledCount: 10,
              //             emptyCount: 0,
              //             items: [
              //               ...value.petBottlesUnloadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //               ...value.accessoriesUnloadingList.map((item) {
              //                 return {
              //                   'label': item["productName"],
              //                   'count': (item["quantity"] ?? 0).toString(),
              //                 };
              //               }),
              //             ],
              //             icon: CupertinoIcons.arrow_down_circle_fill,
              //             color: grey5454,
              //             backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
              //           ),
              //         ],
              //       ),
              //     );
              //   },
              // ),

            ],
          );
        }
      ),
    );
  }

  void _navigateToTransferStatus(BuildContext context) {
    callNext(TransferStatusStoreweb(), context);
  }
}
