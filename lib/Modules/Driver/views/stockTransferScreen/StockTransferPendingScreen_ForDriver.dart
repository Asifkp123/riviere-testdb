import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Widgets/StockTransferContainerSeparate_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/connectivity_service.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/modals/class.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';

class StockTransferPendingScreenForDriver extends StatelessWidget {
  const StockTransferPendingScreenForDriver(
      {super.key,
        required this.driverId,
      this.warehouseBackground,
      this.routBackground,
      this.warehouseinnerCardBackground,
      this.routinnerCardBackground});
  final String driverId;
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
                            Text_Widget(text: "Route or Executive", fontSize: font12),
                          ],
                        ),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: Container(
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
                            child:  DropDownButton_Widget(
                              items: ["All", 'Warehouse', "Route or Executive"],
                              label: 'All',
                              fontSize: 14,
                              textColor: black1111,
                              fontWeight: FontWeight.w400,
                              onChanged: (value) {
          
                                value1.filterStockTransfersBySource(value ?? "All");
                              },
                            )),
                      ),
                    ],
                  ),
                ),
              ),
          
              // loaded list..........
          
                sizedBoxHT5,
              Consumer<DriverProvider>(
                  builder: (context1,value1,child) {
                    print("dncjdvndvduvn ${value1.isProcessing}");
                  return value1.isProcessing?
                  Center(
                      child: Image.asset(
                        'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                        scale: 10,
                      )):
                    value1.loadedOnlyList.isEmpty && value1.unloadedOnlyList.isEmpty && value1.loadedAndUnloadedList.isEmpty&&value1.driverCouponPendingList.isEmpty
                      ? const Center(child: Padding(
                        padding: EdgeInsets.only(top: 80),
                        child: Text("Pending list empty"),
                      ))
                      :
                    ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: value1.filteredLoadedOnlyList.length,
                    itemBuilder: (context, index) {
                      var item = value1.filteredLoadedOnlyList[index];
                      final bool isApproving = value1.isItemBeingApproved(item.id??"");
          
                      bool isReceivingDriver = value1.currentStaffDetails?.
                      staffRoute.contains(item.transferToRouteNumber) ?? false;
                      bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
                          item.addedByType == "Store Manager");
                      bool isPendingTransfer = item.transferStatus == "Pending";
          
          
                      DateTime addedDate = value1.getFormattedDateTime(item.addedDate);
                      String formattedDate = value1.formatDateForUI(addedDate);
                      String formattedTime = value1.formatTimeForUI(addedDate);
          
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 12 ),
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                        decoration: BoxDecoration(
                          color: item.addedByType == "Store Operator" || item.addedByType == "Store Manager"
                              ? yellowFFEB
                              : const Color(0xFFDBF3FF),
          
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
                                            // text: item.addedByType == "Driver"
                                            //     ? (isReceivingDriver
                                            //     ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                            //     : (item.transferTo == "Sales Executive"
                                            //     ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                            //     : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                            //     : (item.addedByType == "Store Manager" || item.addedByType == "Store Operator")
                                            //     ? "Transfer To: Route ${item.routeNumber ?? ''}"
                                            //     : (item.transferTo == "Sales Executive"
                                            //     ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                            //     : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"),
                                            text: item.addedByType == "Driver"
                                                ? (isReceivingDriver
                                                ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                                : (item.transferTo == "Sales Executive"
                                                ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                                : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                                : (item.addedByType == "Store Manager" || item.addedByType == "Store Operator")
                                                ? "Transfer From: Warehouse"
                                                : (item.addedByType == "Sales Executive"
                                                ? "Transfer From: ${item.addedByType ?? 'Executive'}"
                                                : (item.transferTo == "Sales Executive"
                                                ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                                : "Transfer To: Route ${item.transferToRouteNumber ?? ''}")),
          
                                            fontSize: font15,
                                            fontweight: wt500,
                                          )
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
                            (isReceivingDriver || isStoreOperatorOrManager) && isPendingTransfer
                                ?  Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                 PrimaryButton_Widget(
                                  text: 'Reject',
                                  backgroundColor: red3B30,
                                  width: width * 0.4,
                                  height: 40,
                                  onPressed: () {
                                    print('${item.transferToRouteId} is RouteID , ${item.id} ID ');
                                    showRejectionDialog(context, item);
                                  },
                                ),
                                PrimaryButton_Widget(
                                  text: 'Approve',
                                  backgroundColor: blue8ED0,
                                  width: width * 0.4,
                                  height: 40,
                                  onPressed: () {
                                    print("Approveddddddddddddddddddddddddd");
                                    showDeactivationDialog(context, item);
                                  },
                                ),
                               
                              ],
                            )
                                :SizedBox.shrink(),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox.shrink();
                    },
                  );
                }
              ),
          
          
              // loaded and unloaded at same time ............
          

              value1.filteredLoadedAndUnloadedList.isNotEmpty?
              ListView.separated(
                // physics: ScrollPhysics(),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: value1.filteredLoadedAndUnloadedList.length ~/ 2,
                itemBuilder: (context, index) {
          
          
                  var loadedItem = value1.filteredLoadedAndUnloadedList.firstWhere(
                        (item) => item.transferType == "LOADED" && item.transferId == value1.filteredLoadedAndUnloadedList[index * 2].transferId,
                    orElse: () => value1.filteredLoadedAndUnloadedList[index * 2],
                  );
          
                  var unloadedItem = value1.filteredLoadedAndUnloadedList.firstWhere(
                        (item) => item.transferType == "UNLOADED" && item.transferId == value1.filteredLoadedAndUnloadedList[index * 2].transferId,
                    orElse: () => value1.filteredLoadedAndUnloadedList[index * 2 + 1],
                  );
          
                  var item = value1.filteredLoadedAndUnloadedList[index];
                  final bool isApproving = value1.isItemBeingApproved(item.id??"");
          
          
                  DateTime addedDate = value1.getFormattedDateTime(item.addedDate);
                  String formattedDate = value1.formatDateForUI(addedDate);
                  String formattedTime = value1.formatTimeForUI(addedDate);
          
                  bool isReceivingDriver = value1.currentStaffDetails?.
                  staffRoute.contains(item.transferToRouteNumber) ?? false;
                  bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
                      item.addedByType == "Store Manager");
                  bool isPendingTransfer = item.transferStatus == "Pending";
          
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: item.addedByType == "Store Operator" || item.addedByType == "Store Manager"
                          ? yellowFFEB
                          : const Color(0xFFDBF3FF),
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
                                        text: item.addedByType == "Driver"
                                            ? (isReceivingDriver
                                            ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                            : (item.transferTo == "Sales Executive"
                                            ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                            : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                            : (item.addedByType == "Store Manager" || item.addedByType == "Store Operator")
                                            ? "Transfer From: Warehouse"
                                            : (item.addedByType == "Sales Executive"
                                            ? "Transfer From: ${item.addedByType ?? 'Executive'}"
                                            : (item.transferTo == "Sales Executive"
                                            ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                            : "Transfer To: Route ${item.transferToRouteNumber ?? ''}")),
                                        fontSize: font15,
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
                        (isReceivingDriver || isStoreOperatorOrManager) && isPendingTransfer?
                        Row(
                          children: [
                            Expanded(
                              child: PrimaryButton_Widget(
                                text: 'Reject',
                                backgroundColor: red3B30,
                                height: 40,
                                onPressed: () {
                                  print('${item.transferToRouteId} is RouteID , ${item.id} ID ');
                                  showRejectionDialog(context, item);
                                },
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: PrimaryButton_Widget(

                                text: isApproving ? 'Approved' : 'Approve',
                                backgroundColor: blue8ED0,
                                height: 40,
                                onPressed: () {
                                  showDeactivationDialog(context,item);
                                },
                              ),
                            ),
                          ],
                        ): SizedBox.shrink(),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return  SizedBox.shrink();
                },
              ): SizedBox.shrink(),
          
              // unloaded List......
          sizedBoxHT20,
              value1.filteredUnloadedOnlyList.isNotEmpty?
              ListView.separated(
                // physics: ScrollPhysics(),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: value1.filteredUnloadedOnlyList.length,
                itemBuilder: (context, index) {
                  var item = value1.filteredUnloadedOnlyList[index];
                  final bool isApproving = value1.isItemBeingApproved(item.id??"");
          
          
                  DateTime addedDate = value1.getFormattedDateTime(item.addedDate);
                  String formattedDate = value1.formatDateForUI(addedDate);
                  String formattedTime = value1.formatTimeForUI(addedDate);
          
                  bool isReceivingDriver = value1.currentStaffDetails?.
                  staffRoute.contains(item.transferToRouteNumber) ?? false;
                  bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
                      item.addedByType == "Store Manager");
                  bool isPendingTransfer = item.transferStatus == "Pending";
          
                  return Container(
                    padding:  EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: item.addedByType == "Store Operator" || item.addedByType == "Store Manager"
                          ? yellowFFEB
                          :  Color(0xFFDBF3FF),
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
                                        text: item.addedByType == "Driver"
                                            ? (isReceivingDriver
                                            ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                            : (item.transferTo == "Sales Executive"
                                            ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                            : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                            : (item.addedByType == "Store Manager" || item.addedByType == "Store Operator")
                                            ? "Transfer From: Warehouse"
                                            : (item.addedByType == "Sales Executive"
                                            ? "Transfer From: ${item.addedByType ?? 'Executive'}"
                                            : (item.transferTo == "Sales Executive"
                                            ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                            : "Transfer To: Route ${item.transferToRouteNumber ?? ''}")),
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
                        (isReceivingDriver || isStoreOperatorOrManager) && isPendingTransfer?
                        Row(
                          children: [
                            Expanded(
                              child: PrimaryButton_Widget(
                                text: 'Reject',
                                backgroundColor: red3B30,
                                height: 40,
                                onPressed: () {
                                  print('${item.transferToRouteId} is RouteID , ${item.id} ID ');
                                  showRejectionDialog(context, item);
                                },
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: PrimaryButton_Widget(
                                text: isApproving ? 'Approved' : 'Approve',
                                backgroundColor: blue8ED0,
                                height: 40,
                                onPressed: () {
                                  showDeactivationDialog(context,item);
                                },
                              ),
                            ),
                          ],
                        ): SizedBox.shrink(),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox.shrink();
                },
              ): SizedBox.shrink(),


              sizedBoxHT10,

              value1.driverCouponPendingList.isEmpty
                  ? Center(child: Text("No pending coupon transfers"))
                  : ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: value1.driverCouponPendingList.length,
                itemBuilder: (context, index) {
                  final transfer = value1.driverCouponPendingList[index];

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
                        color: Colors.purple.withOpacity(0.3),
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
                                  color: Colors.orange,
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
                          color: Colors.purple,
                          backgroundColor: Color.fromRGBO(230, 200, 255, 0.5),
                        ),

                        sizedBoxHT15,
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: () {
                                    value1.rejectDriverCouponTransfer(
                                      context,
                                      transfer,
                                      driverId,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red.shade400,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    elevation: 2,
                                  ),
                                  child: Text(
                                    'Reject',
                                    style: TextStyle(
                                      color: whiteFFFF,
                                      fontSize: font14,
                                      fontWeight: wt600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: SizedBox(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: () {
                                    value1.approveDriverCouponTransfer(
                                      context,
                                      transfer,
                                      driverId,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    elevation: 2,
                                  ),
                                  child: Text(
                                    'Approve',
                                    style: TextStyle(
                                      color: whiteFFFF,
                                      fontSize: font14,
                                      fontWeight: wt600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              if (value1.searchQuery.isNotEmpty &&
                  value1.filteredLoadedOnlyList.isEmpty &&
                  value1.filteredUnloadedOnlyList.isEmpty &&
                  value1.filteredLoadedAndUnloadedList.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Center(child: Text("No search results found")),
                )
              else if (value1.searchQuery.isEmpty &&
                  value1.currentSourceFilterForPending != "All" &&
                  value1.filteredLoadedOnlyList.isEmpty &&
                  value1.filteredUnloadedOnlyList.isEmpty &&
                  value1.filteredLoadedAndUnloadedList.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Center(
                    child: Text(
                        value1.currentSourceFilterForPending == "Warehouse"
                            ? "No warehouse items found"
                            : "No route items found"
                    ),
                  ),
                ),
              // else if (value1.filteredLoadedOnlyList.isEmpty &&
              //       value1.filteredUnloadedOnlyList.isEmpty &&
              //       value1.filteredLoadedAndUnloadedList.isEmpty)
              //     Padding(
              //       padding: const EdgeInsets.only(top: 20.0),
              //       child: Center(child: Text("Pending list empty")),
              //     ),
          
          
            ],
          ),
        );
      }
    );
  }
}


void showDeactivationDialog(BuildContext context, StockTransferClass item) {
  showDialog(
    context: context,
    barrierDismissible: true,
      builder: (context) => WillPopScope(
    onWillPop: () async => false,
    child: AlertDialog(
      backgroundColor: whiteFFFF,
      title: Text(
        "Confirm Transfer",
        style: GoogleFonts.poppins(fontWeight: wt400),
      ),
      content: Text(
        "Do you want to confirm this transfer?",
        style: GoogleFonts.poppins(color: Colors.black),
      ),
      actions: [
        Consumer2<DriverProvider, StoreManagerWebProvider>(
          builder: (context, driverProv, storeManagerProv, child) {

            bool isOkLoading = driverProv.isItemLoading(item.id ?? '') ||
                (item.addedByType == "Driver"
                    ? driverProv.isApprovingDriverApp
                    : item.addedByType == "Sales Executive"
                    ? driverProv.isApprovingDriverApp   
                    : (driverProv.isApprovingDriverApp || driverProv.isApprovingDriverApp));

            bool isCancelLoading = item.addedByType == "Driver"
                ? driverProv.isCancellingDriverApp
                : storeManagerProv.isCancelling;

            if (isOkLoading) {
              if (driverProv.isItemLoading(item.id ?? '')) {
                return Center(
                  child: Image.asset(
                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                    scale: 5,
                  ),
                );
              }

              return Center(
                child: Image.asset(
                  'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                  scale: 5,
                ),
              );
            }

            return Row(
              children: [
                Expanded(
                  child: isCancelLoading
                      ? Center(
                    child: Image.asset(
                      'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                      scale: 5,
                    ),
                  )
                      : SecondaryButton_Widget(
                    text: "Cancel",
                    onPressed: () async {
                      // if (item.addedByType == "Driver") {
                      //   await driverProv.cancelRouteTransfer(item.transferId ?? '');
                      // } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                      //   await storeManagerProv.cancelRouteTransfer(item.transferId ?? '');
                      // }
                      Navigator.pop(context);
                    },
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: PrimaryButton_Widget(
                    text: "Ok",

                    onPressed: () async {
                      if (driverProv.isApprovingDriverApp) return;
                      if (driverProv.isItemLoading(item.id ?? '')) return;

                      bool hasNetwork = await checkNetworkBeforeAction(context);
                      if (!hasNetwork) {
                        return;
                      }
                      final prefs = await SharedPreferences.getInstance();
                      final String approvedByValue = prefs.getString('userId') ?? "Staff";
                      final String staffJobRoleValue = prefs.getString('job_role') ?? "Staff";
                      try {
                        driverProv.isApprovingDriverApp = true;
                        driverProv.setItemLoading(item.id ?? '', true);
                        driverProv.notifyListeners();

                        // ADD: connectivity stream watch
                        bool networkLost = false;
                        final connectSub = Connectivity().onConnectivityChanged.listen((results) {
                          if (results.every((r) => r == ConnectivityResult.none)) {
                            networkLost = true;
                          }
                        });

                        Future<void> networkWatcher() async {
                          while (!networkLost) {
                            await Future.delayed(const Duration(milliseconds: 500));
                          }
                          throw Exception("Network lost during transfer.");
                        }

                        await Future.any([
                          Future(() async {
                            if (item.addedByType == "Driver") {
                              print("🔵 [DEBUG] Driver Type - Calling approveTransfer");
                              // await driverProv.approveTransfer(item);
                              await driverProv.incrementReceiverStockDriver(
                                senderDriverId: item.routeId,
                                transferToRouteId: item.addedBy,
                                routeNumber: item.routeNumber,
                                from: "driver",
                                transferToRouteNumber: item.transferToRouteNumber,
                                regionId: item.regionId,
                                transferToExecutiveId: '',
                                senderRouteId: '',
                                executiveId: '',
                                transferId: item.transferId,        // ADD
                                approvedBy: approvedByValue,          // ADD
                                staffJobRole: staffJobRoleValue,
                                itemRouteId: item.routeId,                     // ADD
                                itemTransferToRouteId: item.transferToRouteId, // ADD
                                itemAddedBy: item.addedBy,
                              );
                              driverProv.applyApprovedLocalState(item);
                            }
                            else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                              print("🔵 [DEBUG] Region Type");
                              print("🟠 [CHECK] item.transferId        : '${item.transferId}'");
                              print("🟠 [CHECK] item.routeId           : '${item.routeId}'");
                              print("🟠 [CHECK] item.transferToRouteId : '${item.transferToRouteId}'");
                              print("🟠 [CHECK] item.addedBy           : '${item.addedBy}'");
                              // await driverProv.approveTransfer(item);
                              await driverProv.incrementReceiverStockDriver(
                                regionId: item.regionId,
                                transferToRouteId: item.transferToRouteId,
                                from: "region",
                                routeNumber: item.transferToRouteNumber,
                                transferToRouteNumber: item.transferToRouteNumber,
                                executiveId: '',
                                senderDriverId: '',
                                transferToExecutiveId: '',
                                senderRouteId: '',
                                transferId: item.transferId,        // ADD
                                approvedBy: approvedByValue,          // ADD
                                staffJobRole: staffJobRoleValue,
                                itemRouteId: item.routeId,                     // ADD
                                itemTransferToRouteId: item.transferToRouteId, // ADD
                                itemAddedBy: item.addedBy,
                              );
                              driverProv.applyApprovedLocalState(item);
                            }
                            else if (item.addedByType == "Sales Executive") {
                              print("🔵 [DEBUG] Executive Type");
                              // await driverProv.approveTransfer(item);

                              await driverProv.incrementReceiverStockDriver(
                                executiveId: item.addedBy,
                                from: "executive",
                                routeNumber: item.transferToRouteNumber,
                                transferToRouteNumber: item.transferToRouteNumber,
                                senderRouteId: '',
                                transferToExecutiveId: '',
                                senderDriverId: '',
                                regionId: item.regionId,
                                transferToRouteId: item.transferToRouteId,
                                transferId: item.transferId,        // ADD
                                approvedBy: approvedByValue,          // ADD
                                staffJobRole: staffJobRoleValue,
                                itemRouteId: item.routeId,                     // ADD
                                itemTransferToRouteId: item.transferToRouteId, // ADD
                                itemAddedBy: item.addedBy,
                              );
                              driverProv.applyApprovedLocalState(item);
                            }
                          }),
                          networkWatcher(), // fires immediately when net cuts
                        ]);

                        await connectSub.cancel();

                        print("🟢 [DEBUG] All operations completed successfully");

                        if (!context.mounted) return;

                        if (Navigator.of(context, rootNavigator: true).canPop()) {
                          Navigator.of(context, rootNavigator: true).pop();
                        }

                        HoverSnackbar.show(
                          "Transfer Success",
                          "Stock updated successfully.",
                          icon: Icons.check_circle_outline_rounded,
                          backgroundColor: Colors.green.shade700,
                          duration: const Duration(seconds: 3),
                        );

                      } catch (e, stackTrace) {
                        print("🔴 [DEBUG] ERROR CAUGHT IN onPressed: $e");
                        print("🔴 [DEBUG] StackTrace: $stackTrace");
                        driverProv.isApprovingDriverApp = false;
                        driverProv.transferCancelled = true;
                        driverProv.notifyListeners();

                        final isUnknownState = e.toString().contains("TIMEOUT_UNKNOWN_STATE");

                        if (!context.mounted) return;

                        if (Navigator.of(context, rootNavigator: true).canPop()) {
                          Navigator.of(context, rootNavigator: true).pop();
                        }

                        HoverSnackbar.show(
                          isUnknownState ? "Status Unclear" : "Transfer Failed",
                          isUnknownState
                              ? "Request timed out. Please pull to refresh and check stock before retrying."
                              : "Something went wrong or network lost. Please try again.",
                          icon: Icons.error_outline_rounded,
                          backgroundColor: isUnknownState ? Colors.orange.shade700 : Colors.red.shade700,
                          duration: const Duration(seconds: 4),
                        );

                        if (!isUnknownState) {
                          await Future.delayed(const Duration(milliseconds: 500));
                          await driverProv.ErorrTransfer(item);

                          if (!context.mounted) return;

                          if (Navigator.of(context, rootNavigator: true).canPop()) {
                            Navigator.of(context, rootNavigator: true).pop();
                          }
                        }

                      } finally {
                        print("🟡 [DEBUG] Finally block executed - Resetting loading state");
                        driverProv.isApprovingDriverApp = false;
                        driverProv.setItemLoading(item.id ?? '', false);
                        driverProv.notifyListeners();
                      }
                    },

                    // onPressed: () async {
                    //   if (driverProv.isApprovingDriverApp) return;
                    //   if (driverProv.isItemLoading(item.id ?? '')) return;
                    //
                    //   bool hasNetwork = await checkNetworkBeforeAction(context);
                    //   if (!hasNetwork) {
                    //     return;
                    //   }
                    //
                    //   try {
                    //     driverProv.isApprovingDriverApp = true;
                    //     driverProv.notifyListeners();
                    //
                    //     // ADD: connectivity stream watch
                    //     bool networkLost = false;
                    //     final connectSub = Connectivity().onConnectivityChanged.listen((results) {
                    //       if (results.every((r) => r == ConnectivityResult.none)) {
                    //         networkLost = true;
                    //       }
                    //     });
                    //
                    //     Future<void> networkWatcher() async {
                    //       while (!networkLost) {
                    //         await Future.delayed(const Duration(milliseconds: 500));
                    //       }
                    //       throw Exception("Network lost during transfer.");
                    //     }
                    //
                    //     await Future.any([
                    //       Future(() async {
                    //         if (item.addedByType == "Driver") {
                    //           print("🔵 [DEBUG] Driver Type - Calling approveTransfer");
                    //           await driverProv.approveTransfer(item);
                    //           await driverProv.incrementReceiverStockDriver(
                    //             senderDriverId: item.routeId,
                    //             transferToRouteId: item.addedBy,
                    //             routeNumber: item.routeNumber,
                    //             from: "driver",
                    //             transferToRouteNumber: item.transferToRouteNumber,
                    //             regionId: item.regionId,
                    //             transferToExecutiveId: '',
                    //             senderRouteId: '',
                    //             executiveId: '',
                    //           );
                    //         }
                    //         else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                    //           print("🔵 [DEBUG] Region Type");
                    //           await driverProv.approveTransfer(item);
                    //           await driverProv.incrementReceiverStockDriver(
                    //             regionId: item.regionId,
                    //             transferToRouteId: item.transferToRouteId,
                    //             from: "region",
                    //             routeNumber: item.transferToRouteNumber,
                    //             transferToRouteNumber: item.transferToRouteNumber,
                    //             executiveId: '',
                    //             senderDriverId: '',
                    //             transferToExecutiveId: '',
                    //             senderRouteId: '',
                    //           );
                    //         }
                    //         else if (item.addedByType == "Sales Executive") {
                    //           print("🔵 [DEBUG] Executive Type");
                    //           await driverProv.approveTransfer(item);
                    //
                    //           await driverProv.incrementReceiverStockDriver(
                    //             executiveId: item.addedBy,
                    //             from: "executive",
                    //             routeNumber: item.transferToRouteNumber,
                    //             transferToRouteNumber: item.transferToRouteNumber,
                    //             senderRouteId: '',
                    //             transferToExecutiveId: '',
                    //             senderDriverId: '',
                    //             regionId: item.regionId,
                    //             transferToRouteId: item.transferToRouteId,
                    //
                    //           );
                    //         }
                    //       }),
                    //       networkWatcher(), // fires immediately when net cuts
                    //     ]);
                    //
                    //     await connectSub.cancel();
                    //
                    //     print("🟢 [DEBUG] All operations completed successfully");
                    //
                    //     if (!context.mounted) return;
                    //
                    //     if (Navigator.of(context, rootNavigator: true).canPop()) {
                    //       Navigator.of(context, rootNavigator: true).pop();
                    //     }
                    //
                    //     HoverSnackbar.show(
                    //       "Transfer Success",
                    //       "Stock updated successfully.",
                    //       icon: Icons.check_circle_outline_rounded,
                    //       backgroundColor: Colors.green.shade700,
                    //       duration: const Duration(seconds: 3),
                    //     );
                    //
                    //   } catch (e, stackTrace) {
                    //     print("🔴 [DEBUG] ERROR CAUGHT IN onPressed: $e");
                    //     print("🔴 [DEBUG] StackTrace: $stackTrace");
                    //     driverProv.isApprovingDriverApp = false;
                    //     driverProv.transferCancelled = true;
                    //     driverProv.notifyListeners();
                    //
                    //     final isUnknownState = e.toString().contains("TIMEOUT_UNKNOWN_STATE");
                    //
                    //     if (!context.mounted) return;
                    //
                    //     if (Navigator.of(context, rootNavigator: true).canPop()) {
                    //       Navigator.of(context, rootNavigator: true).pop();
                    //     }
                    //
                    //     HoverSnackbar.show(
                    //       isUnknownState ? "Status Unclear" : "Transfer Failed",
                    //       isUnknownState
                    //           ? "Request timed out. Please pull to refresh and check stock before retrying."
                    //           : "Something went wrong or network lost. Please try again.",
                    //       icon: Icons.error_outline_rounded,
                    //       backgroundColor: isUnknownState ? Colors.orange.shade700 : Colors.red.shade700,
                    //       duration: const Duration(seconds: 4),
                    //     );
                    //
                    //     if (!isUnknownState) {
                    //       await Future.delayed(const Duration(milliseconds: 500));
                    //       await driverProv.ErorrTransfer(item);
                    //
                    //       if (!context.mounted) return;
                    //
                    //       if (Navigator.of(context, rootNavigator: true).canPop()) {
                    //         Navigator.of(context, rootNavigator: true).pop();
                    //       }
                    //     }
                    //
                    //   } finally {
                    //     print("🟡 [DEBUG] Finally block executed - Resetting loading state");
                    //     driverProv.isApprovingDriverApp = false;
                    //     driverProv.notifyListeners();
                    //   }
                    // },
                  ),
                ),

              ],
            );
          },
        ),
      ],
    ),
      )
  );
}

void showRejectionDialog(BuildContext context, StockTransferClass item) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => WillPopScope(
      onWillPop: () async => false,
      child: AlertDialog(
        backgroundColor: whiteFFFF,
        title: Text(
          "Reject Transfer",
          style: GoogleFonts.poppins(fontWeight: wt400),
        ),
        content: Text(
          "Do you want to reject this transfer?",
          style: GoogleFonts.poppins(color: Colors.black),
        ),
        actions: [
          Consumer2<DriverProvider, StoreManagerWebProvider>(
            builder: (context, driverProv, storeManagerProv, child) {

              return
                driverProv.isRejected?
                Center(
                        child: Image.asset(
                          'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                          scale: 5,
                        ),
                      ):
                Row(
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: "Cancel",
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Reject",
                      backgroundColor: red3B30,
                      onPressed: () async {
                        if(driverProv.isRejected) return;
                        print("Reject clicked for ${item.transferId} ${item.addedByType}");

                        if (item.addedByType == "Driver") {
                          await driverProv.rejectTransfer(item);
                        } else if (item.addedByType == "Store Operator" ||
                            item.addedByType == "Store Manager") {
                          await driverProv.rejectTransfer(item);
                        } else if (item.addedByType == "Sales Executive") {
                          await driverProv.rejectTransfer(item);
                        }

                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    ),
  );
}


class DropDownButton_Widget extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;
  final Function()? onTaped;


  const DropDownButton_Widget(
      {super.key,
        required this.items,
        this.fontSize,
        this.label,
        this.title,
        this.textColor,
        this.fontWeight,
        this.initialValue,
        this.onChanged,
        this.titleAlignment,
        this.itemStyle,
        this.showPrefixIcon = false,
        this.width,
        this.borderColor,
        this.borderRadius,
        this.height,this.onTaped});

  @override
  State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
}

class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 45,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 5,
                horizontal: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),
            value: selectedBuilding,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                onTap: widget.onTaped,
                value: value,
                child: Text(
                  value,
                  style: TextStyle(fontSize: font12),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}
