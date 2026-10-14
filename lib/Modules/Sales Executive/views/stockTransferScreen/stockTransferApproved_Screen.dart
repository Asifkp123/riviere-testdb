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

class StockTransferApproved_Screen extends StatelessWidget {
  String regionId,userId;
   StockTransferApproved_Screen({super.key,required this.regionId,required this.userId});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Consumer<SalesExecutiveProvider>(
            builder: (context44, salesExPro, child) {
              return InkWell(
                onTap: (){
                  selectDateDialogue(
                    context: context,
                    lastDate: DateTime.now(),
                    firstDate: DateTime(2015),
                    initialDate:DateTime.now() ,
                    iconColor: blue3F9D,
                    onDateSelected: (DateTime selectedDate) async {
                      DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                      DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                      // salesManagerPro.setMissingFromDate(selectedDate);
                      salesExPro.setStockTransferDate(selectedDate);
                      salesExPro.fetchApproveStockTransfer(userId,firstDate,endDate);
                    },
                  );
                },
                child: Container(
                  height:height/17.5,
                  // width: width/2.2,/
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color:whiteFFFF,
                  ),

                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(text:salesExPro.stockTransferDate.isNotEmpty?salesExPro.stockTransferDate:"Select Date", fontSize: font13),
                      const SizedBox(width: 7,),
                      const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                    ],
                  ),

                ),
              );
            }
        ),
        sizedBoxHT16,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 45,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 45,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.1),
                        spreadRadius: 0,
                        blurRadius: 2,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: yellowFFC1,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Warehouse', fontSize: font12),
                      sizedBoxWT15,
                      const CircleAvatar(
                        backgroundColor: blueF3FF,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Route', fontSize: font12),
                      sizedBoxWT20,
                    ],
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: Container(
                    //height: height / 20.4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Consumer<SalesExecutiveProvider>(
                        builder: (context23,salesExPro,child) {
                          return DropDownButton_Widget(
                            label: 'All',
                            items: const ['All', 'Warehouse', 'Route'],
                            onChanged: (item){
                              salesExPro.filterApproveStockList(item!);
                            },
                            // hint:'Rainbow Water LLC' ,
                          );
                        }
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Consumer<SalesExecutiveProvider>(
          builder: (context12, saleExPro, child) {
            return (saleExPro.approveFilterStockTransferList.isNotEmpty || saleExPro.executiveCouponApprovedList.isNotEmpty) ?
              ListView.builder(
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemCount: saleExPro.approveFilterStockTransferList.length,
              itemBuilder: (context56, index) {
                var item = saleExPro.approveFilterStockTransferList[index];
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
                        backgroundColor: isDriverOrSales
                            ? const Color.fromARGB(255, 204, 255, 204)
                            : (item.transferType != "LOADED"
                            ? const Color.fromARGB(255, 255, 228, 224)
                            : null),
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
                itemCount: saleExPro.executiveCouponApprovedList.length,
                itemBuilder: (context, index) {
                  final transfer = saleExPro.executiveCouponApprovedList[index];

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
                        color: Colors.green.withOpacity(0.3),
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
                                  color: Colors.green,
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
                          color: Colors.green,
                          backgroundColor: Color.fromRGBO(200, 255, 220, 0.5),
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
