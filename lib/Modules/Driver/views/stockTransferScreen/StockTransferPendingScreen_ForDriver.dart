import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Widgets/StockTransferContainerSeparate_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferPendingScreenForDriver extends StatelessWidget {
  const StockTransferPendingScreenForDriver(
      {super.key,
      this.warehouseBackground,
      this.routBackground,
      this.warehouseinnerCardBackground,
      this.routinnerCardBackground});
  final Color? warehouseBackground;
  final Color? warehouseinnerCardBackground;
  final Color? routBackground;
  final Color? routinnerCardBackground;

  @override
  Widget build(BuildContext context) {
//
// WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<DriverProvider>(context, listen: false).getStockTransferDriver();
//     });
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
      builder: (context1,value1,child) {

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: SizedBox(
                height: 45,
                child: Row(
                  children: [
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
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
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircleAvatar(
                            backgroundColor: yellowFFEB,
                            radius: 7,
                          ),
                          sizedBoxWT5,
                          Text_Widget(text: 'Warehouse', fontSize: font12),
                          sizedBoxWT20,
                          const CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 7,
                          ),
                          sizedBoxWT5,
                          Text_Widget(text: 'Route', fontSize: font12),
                        ],
                      ),
                    ),
                    sizedBoxWT10,
                    Container(
                        // padding: EdgeInsets.symmetric(vertical: 0),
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
            ),

            // loaded list..........

              sizedBoxHT15,
            value1.loadedOnlyList.isNotEmpty?
            ListView.separated(

              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: value1.loadedOnlyList.length,
              itemBuilder: (context, index) {
                var item = value1.loadedOnlyList[index];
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
                                      fontSize: font15,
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
                      value1.isloadingApprove
                  ? Center(
                  child: SizedBox(
                  height: 30,
                  width: 30,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: blue8ED0,
                  ),
                ),
                ):
                      PrimaryButton_Widget(
                        text: isApproving ? 'Approved' : 'Approve',
                        backgroundColor: blue8ED0,
                        width: width / 1,
                        height: height / 18,
                        onPressed: () {
                          value1.approveTransfer(item);
                        },
                      ),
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
            value1.loadedAndUnloadedList.isNotEmpty?
            ListView.separated(
              // physics: ScrollPhysics(),
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: value1.loadedAndUnloadedList.length ~/ 2,
              itemBuilder: (context, index) {

                var loadedItem = value1.loadedAndUnloadedList.firstWhere(
                      (item) => item.transferType == "LOADED" && item.transferId == value1.loadedAndUnloadedList[index * 2].transferId,
                  orElse: () => value1.loadedAndUnloadedList[index * 2],
                );

                // Get the second document (should be the unloaded one)
                var unloadedItem = value1.loadedAndUnloadedList.firstWhere(
                      (item) => item.transferType == "UNLOADED" && item.transferId == value1.loadedAndUnloadedList[index * 2].transferId,
                  orElse: () => value1.loadedAndUnloadedList[index * 2 + 1],
                );

                var item = value1.loadedAndUnloadedList[index];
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
                                  text:formattedDate,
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
                      PrimaryButton_Widget(
                        text: isApproving ? 'Approved' : 'Approve',
                        backgroundColor: blue8ED0,
                        width: width / 1,
                        height: height / 18,
                        onPressed: () {
                          value1.approveTransfer(item);
                        },
                      ),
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
            value1.unloadedOnlyList.isNotEmpty?
            ListView.separated(
              // physics: ScrollPhysics(),
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: value1.unloadedOnlyList.length,
              itemBuilder: (context, index) {
                var item = value1.unloadedOnlyList[index];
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
                      PrimaryButton_Widget(
                        text: isApproving ? 'Approved' : 'Approve',
                        backgroundColor: blue8ED0,
                        width: width / 1,
                        height: height / 18,
                        onPressed: () {
                          value1.approveTransfer(item);
                        },
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return sizedBoxHT10;
              },
            ):SizedBox(),



            SizedBox(height: 40,)

          ],
        );
      }
    );
  }
}
