import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Provider/Driver_provider.dart';

class Rejectedstocktransfersscreen extends StatelessWidget {
  const Rejectedstocktransfersscreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Consumer<DriverProvider>(
          builder: (context,value1,chiild) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  value1.filteredRejectedLoadedAndUnloadedList.isEmpty
                      ? Center(child: Text("Rejected list empty"))
                      : ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: value1.filteredRejectedLoadedAndUnloadedList.length,
                    itemBuilder: (context, index) {
                      var item = value1.filteredRejectedLoadedAndUnloadedList[index];
                      bool isReceivingDriver = value1
                          .currentStaffDetails?.staffRoute
                          .contains(item.transferToRouteNumber) ??
                          false;
                      bool isStoreOperatorOrManager =
                      (item.addedByType == "Store Operator" ||
                          item.addedByType == "Store Manager");
                      bool isPendingTransfer = item.transferStatus == "Pending";
                      DateTime addedDate =
                      value1.getFormattedDateTime(item.addedDate);
                      String formattedDate = value1.formatDateForUI(addedDate);
                      String formattedTime = value1.formatTimeForUI(addedDate);

                      return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 8),
                        decoration: BoxDecoration(
                          color: item.addedByType == "Store Operator"||item.addedByType == "Store Manager"
                              ? yellowFFEB
                              : const Color(0xFFDBF3FF),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: grey5454,
                              spreadRadius: 0.8,
                              blurRadius: 1.8,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: item.addedByType == "Driver"
                                          ? (isReceivingDriver
                                          ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                          : (item.transferTo ==
                                          "Sales Executive"
                                          ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                          : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                          : (item.addedByType ==
                                          "Store Manager" ||
                                          item.addedByType ==
                                              "Store Operator")
                                          ? "Transfer From: Warehouse"
                                          : (item.addedByType ==
                                          "Sales Executive"
                                          ? "Transfer From: ${item.addedByType ?? 'Executive'}"
                                          : (item.transferTo ==
                                          "Sales Executive"
                                          ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                          : "Transfer To: Route ${item.transferToRouteNumber ?? ''}")),
                                      fontSize: font15,
                                      fontweight: wt500,
                                    ),
                                    Text_Widget(
                                      text: formattedDate,
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text_Widget(
                                      text: item.transferStatus ?? 'no status',
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: red40000,
                                    ),
                                    Text_Widget(
                                      text: formattedTime,
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            StockTransferContainer_Widget(
                              title: item.transferType == "LOADED"
                                  ? 'Loaded'
                                  : 'Unloaded',
                              filledCount: item.fiveGallonBottle ?? 0,
                              emptyCount: item.emptyFiveGallonBottle ?? 0,
                              items: item.otherProducts?.entries
                                  .map<Map<String, String>>((entry) {
                                var product = entry.value;
                                return {
                                  'label':
                                  product['productName'] ?? "Unknown",
                                  'count': product['quantity'].toString(),
                                };
                              }).toList() ??
                                  [],
                              icon: item.transferType == "LOADED"
                                  ? CupertinoIcons.arrow_up_circle_fill
                                  : CupertinoIcons.arrow_down_circle_fill,
                              backgroundColor: item.transferType == "LOADED"
                                  ? greenFFCC
                                  : redE4E0,
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                  ),
                  SizedBox(height: 200,)
                ],
                  ),
            );
          }
        ));
  }
}
