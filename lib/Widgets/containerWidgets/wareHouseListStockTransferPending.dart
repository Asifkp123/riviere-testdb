import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/containerWidgets/stockTransferContainer_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../../Modules/Sales Executive/models/stockTransferModel.dart';
import '../AlertBoxes/alertBox_Approved.dart';
import '../buttonWidgets/primaryButton_Widget.dart';
import '../textWidget/texts_Widget.dart';

Widget warehouseListStockTranfer(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  return Consumer<SalesExecutiveProvider>(
      builder: (context12, saleExPro, child) {
        return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          physics: const ScrollPhysics(),
          itemCount: saleExPro.loadedAndUnloadedList.length,
          itemBuilder: (context56, index) {
            // final groupedTransfer = getGroupedTransfers(saleExPro.loadedAndUnloadedList)[index];
            final groupedTransfer = getGroupedTransfers(saleExPro.loadedAndUnloadedList)[index];
            final transferItems = groupedTransfer.values.first;
            var loadedItem = transferItems.firstWhere(
                    (item) => item.transferType == "LOADED",
                orElse: () => transferItems.first
            );
            var unloadedItem = transferItems.firstWhere(
                    (item) => item.transferType == "UNLOADED",
                orElse: () => transferItems.first
            );

            return Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: yellowEB,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: 'Warehouse AUH',
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: outputDateFormat1.format(loadedItem.addedDate),
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text_Widget(
                              text: 'Pending',
                              fontSize: font14,
                              fontweight: wt500,
                              color: red30000,
                            ),
                            Text_Widget(
                              text: outputTimeFormat.format(loadedItem.addedDate),
                              fontSize: font14,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Loaded section
                  StockTransferContainer_Widget(
                    title: 'Loaded',
                    filledCount: loadedItem.filledFiveGallonBottle,
                    emptyCount: loadedItem.emptyFiveGallonBottle,
                    items: loadedItem.otherProductsList.map((product) {
                      return {
                        'label': product.productName,
                        'count': product.quantity.toString(),
                      };
                    }).toList(),
                    icon: CupertinoIcons.arrow_up_circle_fill,
                    color: greenA140,
                  ),
                  sizedBoxHT5,
                  loadedItem.transferStatus=="Pending"? Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: PrimaryButton_Widget(
                        text: 'Approve',
                        backgroundColor: blue8ED0,
                        width: MediaQuery.of(context).size.width / 1.25,
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertBoxApprove();
                            },
                          ).then((_) {
                            Future.delayed(Duration(seconds: 1));
                            // value.hideContainerWare(index);
                          });
                        }
                    ),
                  ):const SizedBox.shrink(),
                  // Unloaded section
                  StockTransferContainer_Widget(
                    title: 'Unloaded',
                    filledCount: unloadedItem.filledFiveGallonBottle,
                    emptyCount: unloadedItem.emptyFiveGallonBottle,
                    backgroundColor: const Color.fromARGB(255, 255, 228, 224),
                    items: unloadedItem.otherProductsList.map((product) {
                      return {
                        'label': product.productName,
                        'count': product.quantity.toString(),
                      };
                    }).toList(),
                    icon: CupertinoIcons.arrow_down_circle_fill,
                  ),
                  sizedBoxHT5,
                  PrimaryButton_Widget(
                      text: 'Approve',
                      backgroundColor: blue8ED0,
                      width: MediaQuery.of(context).size.width / 1.25,
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertBoxApprove();
                          },
                        ).then((_) {
                          Future.delayed(Duration(seconds: 1));
                          // value.hideContainerWare(index);
                        });
                      }
                  ),
                ],
              ),
            );
          },
        ),
        // ListView.builder(
        //   shrinkWrap: true,
        //   scrollDirection: Axis.vertical,
        //   physics: const ScrollPhysics(),
        //   itemCount: saleExPro.filterStockTransferList.length,
        //   itemBuilder: (context56, index) {
        //     var item=saleExPro.filterStockTransferList[index];
        //     final allTransfers = saleExPro.filterStockTransferList;
        //     final transferIdCounts = <String, int>{};
        //     for (var transfer in allTransfers) {
        //       transferIdCounts[transfer.transferId] =
        //           (transferIdCounts[transfer.transferId] ?? 0) + 1;
        //     }
        //     List<StockTransferModel> loadedAndUnloadedList = allTransfers
        //         .where((transfer) => transferIdCounts[transfer.transferId]! > 1)
        //         .toList();
        //     var item2=loadedAndUnloadedList[index];
        //     print("jddhhbshucbusbdu ${loadedAndUnloadedList.length}");
        //     for(var eee in loadedAndUnloadedList){
        //       print("jddhhbshucbusbdu ${eee.transferId}");
        //     }
        //     return saleExPro.filterStockTransferList.any((transfer) =>transfer.transferId == item.transferId)?
        //        Container(
        //             padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        //             margin: const EdgeInsets.all(16),
        //             decoration: BoxDecoration(
        //               color: yellowEB,
        //               borderRadius: BorderRadius.circular(16),
        //               boxShadow: [
        //                 BoxShadow(
        //                   color: grey.withOpacity(0.2),
        //                   spreadRadius: 1,
        //                   blurRadius: 4,
        //                   offset: const Offset(0, 1),
        //                 ),
        //               ],
        //             ),
        //             child: Column(
        //               children: [
        //                 Row(
        //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                   children: [
        //                     SizedBox(
        //                       child: Column(
        //                         crossAxisAlignment: CrossAxisAlignment.start,
        //                         children: [
        //                           Text_Widget(
        //                             text: 'Warehouse AUH',
        //                             fontSize: font16,
        //                             fontweight: wt500,
        //                           ),
        //                           Text_Widget(
        //                             text: outputDateFormat1.format(item.addedDate),
        //                             fontSize: font14,
        //                             fontweight: wt500,
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                     SizedBox(
        //                       child: Column(
        //                         crossAxisAlignment: CrossAxisAlignment.end,
        //                         children: [
        //                           Text_Widget(
        //                             text: 'Pending',
        //                             fontSize: font14,
        //                             fontweight: wt500,
        //                             color: red30000,
        //                           ),
        //                           Text_Widget(
        //                             text: outputTimeFormat.format(item.addedDate),
        //                             fontSize: font14,
        //                             fontweight: wt500,
        //                             color: grey5454,
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                   ],
        //                 ),
        //                  StockTransferContainer_Widget(
        //                   title:'Loaded',
        //                   filledCount: item2.filledFiveGallonBottle,
        //                   emptyCount: item2.emptyFiveGallonBottle,
        //                   items:item2.otherProductsList.map((product) {
        //                     return {
        //                       'label': product.productName,
        //                       'count': product.quantity.toString(),
        //                     };
        //                   }).toList(),
        //                   icon: CupertinoIcons.arrow_up_circle_fill,
        //                   color: greenA140,
        //                 ),
        //                  StockTransferContainer_Widget(
        //                   title: 'Unloaded',
        //                    filledCount: item2.filledFiveGallonBottle,
        //                    emptyCount: item2.emptyFiveGallonBottle,
        //                   backgroundColor: const Color.fromARGB(255, 255, 228, 224),
        //                   items:item2.otherProductsList.map((product) {
        //                     return {
        //                       'label': product.productName,
        //                       'count': product.quantity.toString(),
        //                     };
        //                   }).toList(),
        //                   icon: CupertinoIcons.arrow_down_circle_fill,
        //                 ),
        //                 sizedBoxHT5,
        //                 PrimaryButton_Widget(
        //                     text: 'Approve',
        //                     backgroundColor: blue8ED0,
        //                     width: MediaQuery.of(context).size.width / 1.25,
        //                     onPressed: () {
        //                       showDialog(
        //                         context: context,
        //                         builder: (context) {
        //                           return AlertBoxApprove();
        //                         },
        //                       ).then((_) {
        //                         Future.delayed(Duration(seconds: 1));
        //                         // value.hideContainerWare(index);
        //                       });
        //                     }),
        //               ],
        //             ),
        //           ):
        //        Container(
        //       padding:
        //       const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        //       margin:
        //       const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        //       decoration: BoxDecoration(
        //         color: blueF3FF,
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
        //                     Row(
        //                       children: [
        //                         const Icon(
        //                           CupertinoIcons.arrow_down_circle_fill,
        //                           color: grey5D5D,
        //                           size: 18,
        //                         ),
        //                         sizedBoxWT3,
        //                         Text_Widget(
        //                           text: 'Transfer From : ',
        //                           fontSize: font16,
        //                           fontweight: wt500,
        //                         ),
        //                         Text_Widget(
        //                           text:
        //                           'Route 102', // Change this dynamically if needed
        //                           fontSize: font16,
        //                           fontweight: wt500,
        //                         ),
        //                       ],
        //                     ),
        //                     Text_Widget(
        //                       text: outputTimeFormat.format(item.addedDate),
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
        //                       text: 'Pending',
        //                       fontSize: font14,
        //                       fontweight: wt500,
        //                       color: red30000,
        //                     ),
        //                     Text_Widget(
        //                       text: outputTimeFormat.format(item.addedDate),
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
        //             backgroundColor: const Color.fromARGB(255, 204, 255, 204),
        //             filledCount: item.filledFiveGallonBottle,
        //             emptyCount: item.emptyFiveGallonBottle,
        //             items:item.otherProductsList.map((product) {
        //               return {
        //                 'label': product.productName,
        //                 'count': product.quantity.toString(),
        //               };
        //             }).toList(),
        //           ),
        //           sizedBoxHT5,
        //           PrimaryButton_Widget(
        //             text: 'Approve',
        //             backgroundColor: blue8ED0,
        //             width: width / 1.25,
        //             onPressed: () {
        //               showDialog(
        //                 context: context,
        //                 builder: (context) {
        //                   return AlertBoxApprove();
        //                 },
        //               ).then((_) {
        //                 Future.delayed(Duration(seconds: 1), () {
        //                   // value.hideContainer(index);
        //                 });
        //               });
        //             },
        //           ),
        //         ],
        //       ),
        //     );
        //   },
        // ),
      ],
    );
  });

}
List<Map<String, List<StockTransferModel>>> getGroupedTransfers(List<StockTransferModel> transfers) {
  // Group transfers by transfer ID
  Map<String, List<StockTransferModel>> groupedMap = {};

  for (var transfer in transfers) {
    if (!groupedMap.containsKey(transfer.transferId)) {
      groupedMap[transfer.transferId] = [];
    }
    groupedMap[transfer.transferId]!.add(transfer);
  }

  // Convert to list of maps for easier iteration in ListView
  List<Map<String, List<StockTransferModel>>> result = [];

  groupedMap.forEach((transferId, items) {
    result.add({transferId: items});
  });

  return result;
}