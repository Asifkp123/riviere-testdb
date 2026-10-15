import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';
import '../../Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../Controllers/store_manager_web_controller.dart';

class Rejectedstoretransfersstoreweb extends StatelessWidget {
  const Rejectedstoretransfersstoreweb({Key? key}) : super(key: key);

  @override
  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<DashboardScreenProviderForStoreManager>(context);
    return Consumer<StoreManagerWebProvider>(
        builder: (context1,value,child) {
          if(value.isLoadingForRejected){
            return SizedBox(
                height: 80,width: 80,
                child: Center(child: CircularProgressIndicator(
                  color: blue5BCC,
                )));
          }

          if (value.filteredLoadedOnlyRejectedList.isEmpty &&
              value.filteredLoadedAndUnloadedRejectedList.isEmpty &&
              value.filteredUnloadedOnlyRejectedList.isEmpty &&
              value.filteredCouponTransferRejectedList.isEmpty) {
            return SizedBox(
              height: 100,
              child: Center(
                child: Text(
                  'No Data',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: grey7A7A,
                  ),
                ),
              ),
            );
          }
          return Column(
            children: [
              sizedBoxHT20,

              // loaded section ...........

              ListView.builder(
                itemCount: value.filteredLoadedOnlyRejectedList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.filteredLoadedOnlyRejectedList[index];
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13),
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
                                  if (transfer.executiveName != null && transfer.executiveName!.isNotEmpty)
                                    Text_Widget(
                                      text: "Executive Name: ${transfer.executiveName}",
                                      fontSize: font16,
                                      fontweight: wt500,
                                    )
                                  else
                                    Text_Widget(
                                      text: "Route No: ${transfer.transferToRoute != null && transfer.transferToRoute!.isNotEmpty ? transfer.transferToRoute : (transfer.routeNumber != null && transfer.routeNumber!.isNotEmpty ? transfer.routeNumber : 'N/A')}",
                                      fontSize: font16,
                                      fontweight: wt500,
                                    ),
                                  Text_Widget(
                                    text: value.formatDate(transfer.rejectedDate != null && transfer.rejectedDate!.isNotEmpty ? transfer.rejectedDate : (transfer.rejectedDate ?? 'No Date')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT3,
                                 
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: transfer.transferStatus ?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: redFF4200,
                                  ),
                                  Text_Widget(
                                    text: value.formatTime(transfer.rejectedDate != null && transfer.rejectedDate!.isNotEmpty ? transfer.rejectedDate : (transfer.rejectedDate ?? 'No Time')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "Requested Time: ${value.formatTime(transfer.addedDate ?? 'No Time')}",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        StockTransferContainer_Widget(
                          title: 'Loaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Convert otherProducts list to the correct format
                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                return {
                                  'label': product['productName'] ?? 'Product ${index + 1}',
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: redFF4200,
                          backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                        ),
                      ],
                    ),
                  );
                },
              ),


              // loaded and unloaded list..........
              sizedBoxHT15,
              ListView.builder(
                shrinkWrap: true,
                itemCount: value.filteredLoadedAndUnloadedRejectedList.length ~/ 2,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  // Find the loaded and unloaded transfers with the same ID
                  final loadedTransfer = value.filteredLoadedAndUnloadedRejectedList.firstWhere(
                          (t) => t.transferId == value.filteredLoadedAndUnloadedRejectedList[index * 2].transferId && t.transferType == "LOADED"
                  );
                  final unloadedTransfer = value.filteredLoadedAndUnloadedRejectedList.firstWhere(
                          (t) => t.transferId == value.filteredLoadedAndUnloadedRejectedList[index * 2].transferId && t.transferType == "UNLOADED"
                  );

                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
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
                    margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                    child: Column(
                      children: [
                        // Header Section (Route & Date)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (loadedTransfer.executiveName != null && loadedTransfer.executiveName!.isNotEmpty)
                                    Text_Widget(
                                      text: "Executive Name: ${loadedTransfer.executiveName}",
                                      fontSize: font16,
                                      fontweight: wt500,
                                    )
                                  else
                                    Text_Widget(
                                      text: "Route No: ${loadedTransfer.transferToRoute != null && loadedTransfer.transferToRoute!.isNotEmpty ? loadedTransfer.transferToRoute : (loadedTransfer.routeNumber != null && loadedTransfer.routeNumber!.isNotEmpty ? loadedTransfer.routeNumber : 'N/A')}",
                                      fontSize: font16,
                                      fontweight: wt500,
                                    ),
                                  Text_Widget(
                                    text: value.formatDate(loadedTransfer.rejectedDate != null && loadedTransfer.rejectedDate!.isNotEmpty ? loadedTransfer.rejectedDate : (loadedTransfer.rejectedDate ?? 'no Date')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "Requested Date: ${value.formatDate(loadedTransfer.addedDate ?? 'no Date')}",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: loadedTransfer.transferStatus ?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: redFF4200,
                                  ),
                                  Text_Widget(
                                    text: value.formatTime(loadedTransfer.rejectedDate != null && loadedTransfer.rejectedDate!.isNotEmpty ? loadedTransfer.rejectedDate : (loadedTransfer.rejectedDate ?? 'no Time')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "Requested Time: ${value.formatTime(loadedTransfer.addedDate ?? 'no Time')}",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // For the loadedAndUnloadedRejectedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Loaded',
                          filledCount: loadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: loadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (loadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (loadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (loadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (loadedTransfer.otherProducts! is List) {
                                  for (var item in loadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (loadedTransfer.otherProducts! is Map) {
                                  (loadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: redFF4200,
                          backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                          items2: [],
                        ),

                        // For the loadedAndUnloadedRejectedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Unloaded',
                          filledCount: unloadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: unloadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (unloadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (unloadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (unloadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (unloadedTransfer.otherProducts! is List) {
                                  for (var item in unloadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (unloadedTransfer.otherProducts! is Map) {
                                  (unloadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                          items2: [],
                        ),
                      ],
                    ),
                  );
                },
              ),


              // unlode section.......
              sizedBoxHT15,
              ListView.builder(
                itemCount: value.filteredUnloadedOnlyRejectedList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.filteredUnloadedOnlyRejectedList[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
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
                                  if (transfer.executiveName != null && transfer.executiveName!.isNotEmpty)
                                    Text_Widget(
                                      text: "Executive Name: ${transfer.executiveName}",
                                      fontSize: font16,
                                      fontweight: wt500,
                                    )
                                  else
                                    Text_Widget(
                                      text: "Route No: ${transfer.transferToRoute != null && transfer.transferToRoute!.isNotEmpty ? transfer.transferToRoute : (transfer.routeNumber != null && transfer.routeNumber!.isNotEmpty ? transfer.routeNumber : 'N/A')}",
                                      fontSize: font16,
                                      fontweight: wt500,
                                    ),
                                  Text_Widget(
                                    text: value.formatDate(transfer.rejectedDate != null && transfer.rejectedDate!.isNotEmpty ? transfer.rejectedDate : (transfer.addedDate ?? 'no Date')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "Requested Date: ${value.formatDate(transfer.addedDate ?? 'no Date')}",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: transfer.transferStatus ?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: redFF4200,
                                  ),
                                  Text_Widget(
                                    text: value.formatTime(transfer.rejectedDate != null && transfer.rejectedDate!.isNotEmpty ? transfer.rejectedDate : (transfer.addedDate ?? 'no Time')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "Requested Time: ${value.formatTime(transfer.addedDate ?? 'no Time')}",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        StockTransferContainer_Widget(
                          title: 'Unloaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Convert otherProducts list to the correct format
                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                return {
                                  'label': product['productName'] ?? 'Product ${index + 1}',
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                        ),
                      ],
                    ),
                  );
                },
              ),

              sizedBoxHT15,

              ListView.builder(
                itemCount: value.filteredCouponTransferRejectedList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.filteredCouponTransferRejectedList[index];

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13),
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
                        // Header Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Cashier: ${transfer.transferToCashierName ?? 'N/A'}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: value.formatDate(transfer.rejectedDate != null && transfer.rejectedDate!.isNotEmpty ? transfer.rejectedDate : (transfer.rejectedDate ?? 'No Date')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "Requested Date: ${value.formatDate(transfer.addedDate ?? 'No Date')}",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: transfer.transferStatus ?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: redFF4200,
                                  ),
                                  Text_Widget(
                                    text: value.formatTime(transfer.rejectedDate != null && transfer.rejectedDate!.isNotEmpty ? transfer.rejectedDate : (transfer.rejectedDate ?? 'No Time')),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "Requested Time: ${value.formatTime(transfer.addedDate ?? 'No Time')}",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),


                        StockTransferContainer_Widget_Coupon(
                          title: 'Coupon Transfer',
                          items: [
                            if (transfer.coupons != null)
                              ...List.generate(
                                  (transfer.coupons as List).length,
                                      (couponIndex) {
                                    var coupon = (transfer.coupons as List)[couponIndex];
                                    return {
                                      'label': coupon['couponName'] ?? 'Unknown Coupon',
                                      'count': (coupon['quantity'] ?? 0).toString(),
                                      'startBookNumber': coupon['START_BOOK'] ??
                                          coupon['startBookNumber'] ??
                                          coupon['startBook'] ??
                                          coupon['START_BOOK_NUMBER'] ??
                                          transfer.startBookNumber,
                                      'endBookNumber': coupon['END_BOOK'] ??
                                          coupon['endBookNumber'] ??
                                          coupon['endBook'] ??
                                          coupon['END_BOOK_NUMBER'] ??
                                          transfer.endBookNumber,
                                      'seriesName': coupon['SERIES_NAME'] ??
                                          coupon['seriesName'] ??
                                          coupon['serialNumber'] ??
                                          coupon['SERIAL_NUMBER'] ??
                                          transfer.seriesName,
                                      'bookIds': coupon['bookIds'] ?? transfer.bookIds,
                                      'transferId': transfer.id ?? transfer.transferId,
                                    };
                                  }
                              ),
                          ],
                          icon: CupertinoIcons.ticket_fill,
                          color: CupertinoColors.systemPurple,
                          backgroundColor: Color.fromRGBO(230, 200, 255, 0.5),
                        ),
                      ],
                    ),
                  );
                },
              ),

            ],
          );
        }
    );
  }
}
