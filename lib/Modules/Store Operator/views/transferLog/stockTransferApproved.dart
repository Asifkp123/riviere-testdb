import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Provider/DbProviderForStoreOperator.dart';
import '../../stockTransfer1_ForStoreOperator.dart';

class StockTransferApproved_storeOperator extends StatelessWidget {
  const StockTransferApproved_storeOperator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;



    return Consumer<DbProviderForStoreOperator>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Column(
              children: [

                // loaded only.........
                sizedBoxHT80,
              Center(
              child: Text_Widget(
              text: "Can only be viewed after driver approval.",
              fontSize: font12,
              fontweight: wt500,
              color: Colors.black,
          ),
                // provider.approvedLoadedOnlyList.isNotEmpty?
                // ListView.separated(
                //   shrinkWrap: true,
                //   itemCount: provider.approvedLoadedOnlyList.length,
                //   physics: const ScrollPhysics(),
                //   itemBuilder: (context, index) {
                //     final transfer = provider.approvedLoadedOnlyList[index];
                //     return Container(
                //       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                //       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                //       decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(16),
                //         boxShadow: [
                //           BoxShadow(
                //             color: grey.withOpacity(0.1),
                //             spreadRadius: 0.8,
                //             blurRadius: 1.8,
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
                //                     Row(
                //                       children: [
                //                         Text_Widget(
                //                           text: transfer.routeNumber != null ? 'Route : ' : 'Executive : ',
                //                           fontSize: font16,
                //                           fontweight: wt500,
                //                         ),
                //                         Text_Widget(
                //                           text: transfer.routeNumber ?? transfer.executiveName ?? '',
                //                           fontSize: font16,
                //                           fontweight: wt500,
                //                         ),
                //                       ],
                //                     ),
                //                     Text_Widget(
                //                       text: transfer.addedDate ?? '08/12/2024',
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
                //                       text: transfer.transferStatus ?? 'no Status',
                //                       fontSize: font14,
                //                       fontweight: wt500,
                //                       color: red30000,
                //                     ),
                //                     Text_Widget(
                //                       text: DateFormat('h:mm a').format(transfer.addedDate as DateTime),
                //                       fontSize: font14,
                //                       fontweight: wt500,
                //                       color: grey5454,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //             ],
                //           ),
                //           // Check the section type and show appropriate container
                //           Column(
                //             children: [
                //               // Show "Loaded" section
                //               StockTransferContainer_Widget(
                //                 title: 'Loaded',
                //                 filledCount: transfer.fiveGallonBottle ?? 0,
                //                 emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                //                 backgroundColor: greenFFBA,
                //                 items: (transfer.otherProducts?['loaded'] is List)
                //                     ? (transfer.otherProducts?['loaded'] as List).map((item) {
                //                   return {
                //                     'label': item["productName"].toString(),
                //                     'count': (item["quantity"] ?? 0).toString(),
                //                   };
                //                 }).toList()
                //                     : [],
                //                 icon: CupertinoIcons.arrow_up_circle_fill,
                //                 color: greenA140,
                //               ),
                //             ],
                //           ),
                //
                //         ],
                //       ),
                //     );
                //   },
                //   separatorBuilder: (context, index) {
                //     return sizedBoxHT5;
                //   },
                //
                // ):SizedBox(),
                //
                //
                // // loaded and unloaded ................
                // sizedBoxHT10,
                // provider.approvedLoadedAndUnloadedList.isNotEmpty?
                // ListView.separated(
                //   shrinkWrap: true,
                //   itemCount: provider.approvedLoadedAndUnloadedList.length,
                //   physics: const ScrollPhysics(),
                //   itemBuilder: (context, index) {
                //     final transfer = provider.approvedLoadedAndUnloadedList[index];
                //     return Container(
                //       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                //       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                //       decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(16),
                //         boxShadow: [
                //           BoxShadow(
                //             color: grey.withOpacity(0.1),
                //             spreadRadius: 0.8,
                //             blurRadius: 1.8,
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
                //                     Row(
                //                       children: [
                //                         Text_Widget(
                //                           text: transfer.routeNumber != null ? 'Route : ' : 'Executive : ',
                //                           fontSize: font16,
                //                           fontweight: wt500,
                //                         ),
                //                         Text_Widget(
                //                           text: transfer.routeNumber ?? transfer.executiveName ?? '',
                //                           fontSize: font16,
                //                           fontweight: wt500,
                //                         ),
                //                       ],
                //                     ),
                //                     Text_Widget(
                //                       text: transfer.addedDate ?? '08/12/2024',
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
                //                       text: transfer.transferStatus ?? 'no Status',
                //                       fontSize: font14,
                //                       fontweight: wt500,
                //                       color: red30000,
                //                     ),
                //                     Text_Widget(
                //                       text: '10:00 AM',
                //                       fontSize: font14,
                //                       fontweight: wt500,
                //                       color: grey5454,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //             ],
                //           ),
                //           // Check the section type and show appropriate container
                //           Column(
                //             children: [
                //               // Show "Loaded" section
                //               StockTransferContainer_Widget(
                //                 title: 'Loaded',
                //                 filledCount: transfer.fiveGallonBottle ?? 0,
                //                 emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                //                 backgroundColor: greenFFBA,
                //                 items: (transfer.otherProducts?['loaded'] is List)
                //                     ? (transfer.otherProducts?['loaded'] as List).map((item) {
                //                   return {
                //                     'label': item["productName"].toString(),
                //                     'count': (item["quantity"] ?? 0).toString(),
                //                   };
                //                 }).toList()
                //                     : [],
                //                 icon: CupertinoIcons.arrow_up_circle_fill,
                //                 color: greenA140,
                //               ),
                //               // Show "Unloaded" section
                //               StockTransferContainer_Widget(
                //                 title: 'Unloaded',
                //                 filledCount: transfer.unloadedFiveGallonBottle ?? 0,
                //                 emptyCount: transfer.unloadedEmptyFiveGallonBottle ?? 0,
                //                 backgroundColor: redFD0CA,
                //                 items: (transfer.otherProducts?['unloaded'] is List)
                //                     ? (transfer.otherProducts?['unloaded'] as List).map((item) {
                //                   return {
                //                     'label': item["productName"].toString(),
                //                     'count': (item["quantity"] ?? 0).toString(),
                //                   };
                //                 }).toList()
                //                     : [],
                //                 icon: CupertinoIcons.arrow_down_circle_fill,
                //                 color: Colors.grey,
                //               ),
                //             ],
                //           ),
                //
                //         ],
                //       ),
                //     );
                //   },
                //   separatorBuilder: (context, index) {
                //     return sizedBoxHT5;
                //   },
                //
                // ):SizedBox(),
                //
                //
                // // unloaded only........
                // sizedBoxHT10,
                // provider.approvedUnloadedOnlyList.isNotEmpty?
                // ListView.separated(
                //   shrinkWrap: true,
                //   itemCount: provider.approvedUnloadedOnlyList.length,
                //   physics: const ScrollPhysics(),
                //   itemBuilder: (context, index) {
                //     final transfer = provider.approvedUnloadedOnlyList[index];
                //     return Container(
                //       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                //       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                //       decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(16),
                //         boxShadow: [
                //           BoxShadow(
                //             color: grey.withOpacity(0.1),
                //             spreadRadius: 0.8,
                //             blurRadius: 1.8,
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
                //                     Row(
                //                       children: [
                //                         Text_Widget(
                //                           text: transfer.routeNumber != null ? 'Route : ' : 'Executive : ',
                //                           fontSize: font16,
                //                           fontweight: wt500,
                //                         ),
                //                         Text_Widget(
                //                           text: transfer.routeNumber ?? transfer.executiveName ?? '',
                //                           fontSize: font16,
                //                           fontweight: wt500,
                //                         ),
                //                       ],
                //                     ),
                //                     Text_Widget(
                //                       text: transfer.addedDate ?? '08/12/2024',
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
                //                       text: transfer.transferStatus ?? 'no Status',
                //                       fontSize: font14,
                //                       fontweight: wt500,
                //                       color: red30000,
                //                     ),
                //                     Text_Widget(
                //                       text: '10:00 AM',
                //                       fontSize: font14,
                //                       fontweight: wt500,
                //                       color: grey5454,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //             ],
                //           ),
                //           // Check the section type and show appropriate container
                //           Column(
                //             children: [
                //
                //               StockTransferContainer_Widget(
                //                 title: 'Unloaded',
                //                 filledCount: transfer.fiveGallonBottle ?? 0,
                //                 emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                //                 backgroundColor: redFD0CA,
                //                 items: (transfer.otherProducts?['unloaded'] is List)
                //                     ? (transfer.otherProducts?['unloaded'] as List).map((item) {
                //                   return {
                //                     'label': item["productName"].toString(),
                //                     'count': (item["quantity"] ?? 0).toString(),
                //                   };
                //                 }).toList()
                //                     : [],
                //                 icon: CupertinoIcons.arrow_down_circle_fill,
                //                 color: Colors.grey,
                //               ),
                //
                //             ],
                //           ),
                //
                //         ],
                //       ),
                //     );
                //   },
                //   separatorBuilder: (context, index) {
                //     return sizedBoxHT5;
                //   },
                //
                // ):SizedBox(),

              )
              ],

            ),
          );
        }
    );
  }
}
