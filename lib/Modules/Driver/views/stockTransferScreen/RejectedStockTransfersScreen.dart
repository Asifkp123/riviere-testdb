import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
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
                  value1.filteredRejectedLoadedAndUnloadedList.isEmpty&&value1.driverCouponRejectedList.isEmpty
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
                  sizedBoxHT10,

                  value1.driverCouponRejectedList.isEmpty
                      ? Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text("No rejected coupon transfers"),
                    ),
                  )
                      : ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: value1.driverCouponRejectedList.length,
                    itemBuilder: (context, index) {
                      final transfer = value1.driverCouponRejectedList[index];

                      DateTime addedDate = value1.getFormattedDateTime(transfer.addedDate);
                      String formattedDate = value1.formatDateForUI(addedDate);
                      String formattedTime = value1.formatTimeForUI(addedDate);

                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 14),
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(
                            color: Colors.red_10.withOpacity(0.3),
                            width: 1,
                          ),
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
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "From: ${transfer.addedByType ?? 'N/A'} - ${transfer.type ?? 'N/A'}",
                                      fontSize: font16,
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
                                      text: transfer.transferStatus ?? 'No Status',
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

                            sizedBoxHT10,

                            // Coupon Container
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
                                      };
                                    },
                                  ),
                              ],
                              icon: CupertinoIcons.ticket_fill,
                              color: red40000,
                              backgroundColor: Color.fromRGBO(255, 220, 220, 0.5),
                            ),

                          ],
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 200,)
                ],
                  ),
            );
          }
        ));
  }
}
