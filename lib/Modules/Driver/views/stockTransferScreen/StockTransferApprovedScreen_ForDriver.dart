import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferApprovedScreenForDriver extends StatelessWidget {
  const StockTransferApprovedScreenForDriver(
      {super.key,
      this.warehouseBackground,
      this.warehouseinnerCardBackground,
      this.routBackground,
      this.routinnerCardBackground});
  final Color? warehouseBackground;
  final Color? warehouseinnerCardBackground;
  final Color? routBackground;
  final Color? routinnerCardBackground;
  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
      builder: (context1,value1,child) {
        return SingleChildScrollView(
          child: Column(
            children: [
              Container(
                // margin: EdgeInsets.symmetric(
                //   horizontal: 16,
                // ),
                // padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0,
                      blurRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: HorizontalCalendar(),
              ),
              sizedBoxHT16,
              SizedBox(
                height: 45,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        height: height / 16,
                        padding: EdgeInsets.symmetric(vertical: 12),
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
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: yellowFFEB,
                                  radius: 7,
                                ),
                                sizedBoxWT5,
                                Text_Widget(text: 'Warehouse', fontSize: font12),
                              ],
                            ),
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: blueF3FF,
                                  radius: 7,
                                ),
                                sizedBoxWT5,
                                Text_Widget(text: 'Route', fontSize: font12),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    Container(
                        width: width / 3,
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
                        child: const DropDownButton_Widget(
                          items: ["All", 'Warehouse', 'Route'],
                          label: 'All',
                          fontSize: 14,
                          textColor: black1111,
                          fontWeight: FontWeight.w400,
                        )),
                  ],
                ),
              ),
              sizedBoxHT10,
              // loaded list..........
              sizedBoxHT15,
              value1.approvedLoadedList.isNotEmpty?
              ListView.separated(
                // physics: ScrollPhysics(),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: value1.approvedLoadedList.length,
                itemBuilder: (context, index) {
                  var item = value1.approvedLoadedList[index];
                  final bool isApproving = value1.isItemBeingApproved(item.id??"");

                  DateTime addedDate = value1.getFormattedDateTime(item.addedDate);
                  String formattedDate = value1.formatDateForUI(addedDate);
                  String formattedTime = value1.formatTimeForUI(addedDate);
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color:  yellowFFEB,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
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
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon( CupertinoIcons.arrow_up_circle_fill,color: Colors.green,size: 20,),
                                      sizedBoxWT5,
                                      Text_Widget(
                                        text: item.transferTo == "Sales Executive"
                                            ? "Transfer To : ${item.executiveName ?? 'Executive'}"
                                            : "Transfer To: Route ${item.routeNumber}",
                                        fontSize: font16,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                  Text_Widget(
                                    text: formattedDate,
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
                                    text: item.transferStatus??'no status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: red30000,
                                  ),
                                  Text_Widget(
                                    text: formattedTime,
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        StockTransferContainer_Widget(
                          title: 'Loaded',
                          filledCount: item.fiveGallonBottle?? 0,
                          emptyCount: item.emptyFiveGallonBottle ?? 0,
                          items: item.otherProducts != null
                              ? item.otherProducts!.entries.map<Map<String, String>>((entry) {
                            // Get the product data from the Map value
                            var product = entry.value;
                            return {
                              'label': product['productName'] ?? "Unknown",
                              'count': product['quantity'].toString(),
                            };
                          }).toList()
                              : [],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: greenA140,
                          backgroundColor: warehouseinnerCardBackground ?? greenFFCC,
                        ),
                        sizedBoxHT10,
                        // PrimaryButton_Widget(
                        //   text: isApproving ? 'Approved' : 'Approve',
                        //   backgroundColor: blue8ED0,
                        //   width: width / 1,
                        //   height: height / 18,
                        //   onPressed: () {
                        //     value1.approveTransfer(item);
                        //   },
                        // ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return sizedBoxHT10;
                },
              ):SizedBox(),


              // loaded and unloaded at same time ............

              sizedBoxHT20,
              value1.approvedLoadedAndUnloadedList.isNotEmpty?
              ListView.separated(
                // physics: ScrollPhysics(),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: value1.approvedLoadedAndUnloadedList.length ~/ 2,
                itemBuilder: (context, index) {

                  var loadedItem = value1.approvedLoadedAndUnloadedList.firstWhere(
                        (item) => item.transferType == "LOADED" && item.transferId == value1.approvedLoadedAndUnloadedList[index * 2].transferId,
                    orElse: () => value1.approvedLoadedAndUnloadedList[index * 2],
                  );

                  // Get the second document (should be the unloaded one)
                  var unloadedItem = value1.approvedLoadedAndUnloadedList.firstWhere(
                        (item) => item.transferType == "UNLOADED" && item.transferId == value1.approvedLoadedAndUnloadedList[index * 2].transferId,
                    orElse: () => value1.approvedLoadedAndUnloadedList[index * 2 + 1],
                  );

                  var item = value1.approvedLoadedAndUnloadedList[index];
                  final bool isApproving = value1.isItemBeingApproved(item.id??"");


                  DateTime addedDate = value1.getFormattedDateTime(item.addedDate);
                  String formattedDate = value1.formatDateForUI(addedDate);
                  String formattedTime = value1.formatTimeForUI(addedDate);
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color:  yellowFFEB,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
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
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon( CupertinoIcons.arrow_up_circle_fill,color: Colors.green,size: 20,),
                                      sizedBoxWT5,
                                      Text_Widget(
                                        text: item.transferTo == "Sales Executive"
                                            ? "Transfer To : ${item.executiveName ?? 'Executive'}"
                                            : "Transfer To: Route ${item.routeNumber}",
                                        fontSize: font16,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                  Text_Widget(
                                    text: formattedDate,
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
                                    text: item.transferStatus??'no Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: red30000,
                                  ),
                                  Text_Widget(
                                    text: formattedTime,
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        StockTransferContainer_Widget(
                          title: 'Loaded',
                          filledCount: loadedItem.fiveGallonBottle ?? 0,
                          emptyCount: loadedItem.emptyFiveGallonBottle ?? 0,
                          items: loadedItem.otherProducts != null
                              ? loadedItem.otherProducts!.entries.map<Map<String, String>>((entry) {
                            var product = entry.value;
                            return {
                              'label': product['productName'] ?? "Unknown",
                              'count': product['quantity'].toString(),
                            };
                          }).toList()
                              : [],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: greenA140,
                          backgroundColor: warehouseinnerCardBackground ?? greenFFCC,
                        ),
                        // Unloaded container with unloadedItem data
                        StockTransferContainer_Widget(
                          title: 'Unloaded',
                          filledCount: unloadedItem.fiveGallonBottle ?? 0,
                          emptyCount: unloadedItem.emptyFiveGallonBottle ?? 0,
                          items: unloadedItem.otherProducts != null
                              ? unloadedItem.otherProducts!.entries.map<Map<String, String>>((entry) {
                            var product = entry.value;
                            return {
                              'label': product['productName'] ?? "Unknown",
                              'count': product['quantity'].toString(),
                            };
                          }).toList()
                              : [],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          backgroundColor: warehouseinnerCardBackground ?? redE4E0,
                        ),
                        sizedBoxHT10,
                        // PrimaryButton_Widget(
                        //   text: isApproving ? 'Approved' : 'Approve',
                        //   backgroundColor: blue8ED0,
                        //   width: width / 1,
                        //   height: height / 18,
                        //   onPressed: () {
                        //     value1.approveTransfer(item);
                        //   },
                        // ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return sizedBoxHT10;
                },
              ):SizedBox(),


              // unloaded List......
              sizedBoxHT20,
              value1.approvedUnloadedList.isNotEmpty?
              ListView.separated(
                // physics: ScrollPhysics(),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: value1.approvedUnloadedList.length,
                itemBuilder: (context, index) {
                  var item = value1.approvedUnloadedList[index];

                  DateTime addedDate = value1.getFormattedDateTime(item.addedDate);
                  String formattedDate = value1.formatDateForUI(addedDate);
                  String formattedTime = value1.formatTimeForUI(addedDate);
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color:  yellowFFEB,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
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
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon( CupertinoIcons.arrow_up_circle_fill,color: Colors.green,size: 20,),
                                      sizedBoxWT5,
                                      Text_Widget(
                                        text: item.transferTo == "Sales Executive"
                                            ? "Transfer To : ${item.executiveName ?? 'Executive'}"
                                            : "Transfer To: Route ${item.routeNumber}",
                                        fontSize: font16,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                  Text_Widget(
                                    text: formattedDate,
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
                                    text: item.transferStatus??'no Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: red30000,
                                  ),
                                  Text_Widget(
                                    text: formattedTime,
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        StockTransferContainer_Widget(
                          title: 'Unloaded',
                          filledCount: item.fiveGallonBottle?? 0,
                          emptyCount: item.emptyFiveGallonBottle ?? 0,
                          items: item.otherProducts != null
                              ? item.otherProducts!.entries.map<Map<String, String>>((entry) {

                            var product = entry.value;
                            return {
                              'label': product['productName'] ?? "Unknown",
                              'count': product['quantity'].toString(),
                            };
                          }).toList()
                              : [],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          backgroundColor: warehouseinnerCardBackground ?? redE4E0,
                        ),
                        sizedBoxHT10,
                        // PrimaryButton_Widget(
                        //   text: 'Approve',
                        //   backgroundColor: blue8ED0,
                        //   width: width / 1,
                        //   height: height / 18,
                        //   onPressed: () {
                        //     print("approve button clicked ");
                        //   },
                        // ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return sizedBoxHT10;
                },
              ):SizedBox(),

            ],
          ),
        );
      }
    );
  }
}
