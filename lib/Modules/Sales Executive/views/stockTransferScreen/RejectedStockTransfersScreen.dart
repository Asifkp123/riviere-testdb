import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_Approved.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/containerWidgets/tranferListStockTranferApproved.dart';
import '../../../../Widgets/containerWidgets/wareHouseListStockTranferApproved.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class RejectedStock extends StatelessWidget {
  String regionId,userId;
  RejectedStock({super.key,required this.regionId,required this.userId});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Consumer<SalesExecutiveProvider>(
          builder: (context12, saleExPro, child) {
            return saleExPro.rejectedFilterStockTransferList.isNotEmpty||saleExPro.executiveCouponRejectedList.isNotEmpty?
            ListView.builder(
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemCount: saleExPro.rejectedFilterStockTransferList.length,
              itemBuilder: (context56, index) {
                var item = saleExPro.rejectedFilterStockTransferList[index];
                bool isDriverOrSales = item.addedByType == "Driver" || item.addedByType == "Sales Executive";

                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isDriverOrSales ? blueF3FF : yellowEB,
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
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: isDriverOrSales
                                ? [
                              Row(
                                children: [
                                  const Icon(
                                    CupertinoIcons.arrow_down_circle_fill,
                                    color: grey5D5D,
                                    size: 18,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: 'Transfer From: ',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: item.transferTo == "Sales Executive"
                                        ? item.addedByName ?? "Executive"
                                        : item.transferRoute,
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                              Text_Widget(
                                text: outputTimeFormat.format(item.addedDate),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ]
                                : [
                              Text_Widget(
                                text: "Warehouse",
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: outputDateFormat1.format(item.addedDate),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: item.transferStatus,
                                fontSize: font14,
                                fontweight: wt500,
                                color: Colors.green,
                              ),
                              Text_Widget(
                                text: outputTimeFormat.format(item.addedDate),
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Stock transfer widget
                      StockTransferContainer_Widget(
                        title: !isDriverOrSales
                            ? (item.transferType == "LOADED" ? 'Loaded' : 'Unloaded')
                            : null,
                        filledCount: item.filledFiveGallonBottle,
                        emptyCount: item.emptyFiveGallonBottle,
                        items: item.otherProductsList.map((product) {
                          return {
                            'label': '${product.productName} -',
                            'count': product.quantity.toString(),
                          };
                        }).toList(),
                        icon: !isDriverOrSales
                            ? (item.transferType == "LOADED"
                            ? CupertinoIcons.arrow_up_circle_fill
                            : CupertinoIcons.arrow_down_circle_fill)
                            : null,
                        color: item.transferType == "LOADED" && !isDriverOrSales
                            ? greenA140
                            : null,
                        backgroundColor: Colors.red.shade100,
                      ),
                    ],
                  ),
                );
              },
            ): SizedBox(
              height: height/2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),
                  Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                ],
              ),
            );
          },
        ),
        sizedBoxHT5,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Consumer<SalesExecutiveProvider>(
              builder: (context12, saleExPro, child) {
              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: saleExPro.executiveCouponRejectedList.length,
                itemBuilder: (context, index) {
                  final transfer = saleExPro.executiveCouponRejectedList[index];

                  DateTime addedDate = saleExPro.getFormattedDateTime(transfer.addedDate);
                  String formattedDate = saleExPro.formatDateForUI(addedDate);
                  String formattedTime = saleExPro.formatTimeForUI(addedDate);

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: Colors.red.withOpacity(0.3),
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
                            if (transfer.coupons != null &&
                                (transfer.coupons as List).isNotEmpty)
                              ...List.generate(
                                (transfer.coupons as List).length,
                                (couponIndex) {
                                  var coupon =
                                      (transfer.coupons as List)[couponIndex];
                                  List<String> books = [];
                                  if (coupon is Map) {
                                    if (coupon['bookIds'] is List) {
                                      books.addAll((coupon['bookIds'] as List)
                                          .map((e) => e.toString()));
                                    } else if (coupon['bookNumbers'] is List) {
                                      books.addAll((coupon['bookNumbers'] as List)
                                          .map((e) => e.toString()));
                                    }
                                  }
                                  if (books.isEmpty &&
                                      transfer.bookIds != null &&
                                      transfer.bookIds!.isNotEmpty) {
                                    books.addAll(transfer.bookIds!
                                        .map((e) => e.toString()));
                                  }

                                  String? startBook = coupon is Map
                                      ? (coupon['startBookNumber']?.toString() ??
                                          coupon['START_BOOK']?.toString() ??
                                          transfer.startBookNumber)
                                      : transfer.startBookNumber;
                                  String? endBook = coupon is Map
                                      ? (coupon['endBookNumber']?.toString() ??
                                          coupon['END_BOOK']?.toString() ??
                                          transfer.endBookNumber)
                                      : transfer.endBookNumber;
                                  String? series = coupon is Map
                                      ? (coupon['serialNumber']?.toString() ??
                                          coupon['seriesName']?.toString() ??
                                          transfer.seriesName)
                                      : transfer.seriesName;

                                  return {
                                    'label': (coupon is Map
                                            ? coupon['couponName']
                                            : null) ??
                                        'Unknown Coupon',
                                    'count': (coupon is Map
                                            ? (coupon['quantity'] ?? 0)
                                            : 0)
                                        .toString(),
                                    'bookIds': books,
                                    'startBookNumber': startBook,
                                    'endBookNumber': endBook,
                                    'seriesName': series,
                                    'transferId': transfer.id,
                                  };
                                },
                              )
                            else if (transfer.bookIds != null &&
                                transfer.bookIds!.isNotEmpty)
                              {
                                'label': 'Coupon Book',
                                'count': transfer.bookIds!.length.toString(),
                                'bookIds': transfer.bookIds!
                                    .map((e) => e.toString())
                                    .toList(),
                                'startBookNumber': transfer.startBookNumber,
                                'endBookNumber': transfer.endBookNumber,
                                'seriesName': transfer.seriesName,
                                'transferId': transfer.id,
                              },
                          ],
                          icon: CupertinoIcons.ticket_fill,
                          color: red40000,
                          backgroundColor: Color.fromRGBO(255, 220, 220, 0.5),
                        ),

                      ],
                    ),
                  );
                },
              );
            }
          ),
        ),
        sizedBoxHT20,
      ],
    );
  }
}
