import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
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
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';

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
    return SingleChildScrollView(
      child: Consumer<DriverProvider>(builder: (context1, value1, child) {
        return Column(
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
              child: HorizontalCalendar(
                onDateSelected: (selectedDate) async {
                  if (selectedDate == null) {
                    Future.microtask(() {
                      value1.getStockTransferApproved();
                    });
                  } else {
                    Future.microtask(() {
                      value1.filterApprovedListsByDate(selectedDate);
                    });
                  }
                },
              ),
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
                              Text_Widget(
                                  text: "Route or Executive", fontSize: font12),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  Container(
                      width: width / 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.1),
                            spreadRadius: 0,
                            blurRadius: 2,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: DropDownButton_Widget(
                        items: ["All", 'Warehouse', "Route or Executive"],
                        label: 'All',
                        fontSize: 14,
                        textColor: black1111,
                        fontWeight: FontWeight.w400,
                        onChanged: (value) {
                          value1.filterApprovedStockTransfersBySource(
                              value ?? "All");
                        },
                      )),
                ],
              ),
            ),
            sizedBoxHT10,
            // loaded list..........
            sizedBoxHT20,
            value1.filteredApprovedLoadedAndUnloadedList.isEmpty
                ? Center(child: Text("Approve list empty"))
                : ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: value1.filteredApprovedLoadedAndUnloadedList.length,
                    itemBuilder: (context, index) {
                      var item = value1.filteredApprovedLoadedAndUnloadedList[index];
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
                              color: Colors.grey.withOpacity(0.1),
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

            // // loaded and unloaded at same time ............
            // sizedBoxHT20,
            // value1.filteredApprovedLoadedAndUnloadedList.isNotEmpty
            //     ? ListView.separated(
            //         // physics: ScrollPhysics(),
            //         physics: NeverScrollableScrollPhysics(),
            //         shrinkWrap: true,
            //         itemCount:
            //             value1.filteredApprovedLoadedAndUnloadedList.length ~/
            //                 2,
            //         itemBuilder: (context, index) {
            //           var loadedItem = value1
            //               .filteredApprovedLoadedAndUnloadedList
            //               .firstWhere(
            //             (item) =>
            //                 item.transferType == "LOADED" &&
            //                 item.transferId ==
            //                     value1
            //                         .filteredApprovedLoadedAndUnloadedList[
            //                             index * 2]
            //                         .transferId,
            //             orElse: () => value1
            //                 .filteredApprovedLoadedAndUnloadedList[index * 2],
            //           );
            //
            //           // Get the second document (should be the unloaded one)
            //           var unloadedItem = value1
            //               .filteredApprovedLoadedAndUnloadedList
            //               .firstWhere(
            //             (item) =>
            //                 item.transferType == "UNLOADED" &&
            //                 item.transferId ==
            //                     value1
            //                         .filteredApprovedLoadedAndUnloadedList[
            //                             index * 2]
            //                         .transferId,
            //             orElse: () =>
            //                 value1.filteredApprovedLoadedAndUnloadedList[
            //                     index * 2 + 1],
            //           );
            //
            //           var item =
            //               value1.filteredApprovedLoadedAndUnloadedList[index];
            //           final bool isApproving =
            //               value1.isItemBeingApproved(item.id ?? "");
            //           bool isReceivingDriver = value1.currentStaffDetails?.
            //           staffRoute.contains(item.transferToRouteNumber) ?? false;
            //           bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
            //               item.addedByType == "Store Manager");
            //           bool isPendingTransfer = item.transferStatus == "Pending";
            //
            //           DateTime addedDate =
            //               value1.getFormattedDateTime(item.addedDate);
            //           String formattedDate = value1.formatDateForUI(addedDate);
            //           String formattedTime = value1.formatTimeForUI(addedDate);
            //           return Container(
            //             padding: const EdgeInsets.symmetric(
            //                 vertical: 16, horizontal: 8),
            //             decoration: BoxDecoration(
            //               color: item.addedByType == "Store Operator"||item.addedByType == "Store Manager"
            //                   ? yellowFFEB
            //                   : const Color(0xFFDBF3FF),
            //               borderRadius: BorderRadius.circular(16),
            //               boxShadow: [
            //                 BoxShadow(
            //                   color: grey.withOpacity(0.1),
            //                   spreadRadius: 0.8,
            //                   blurRadius: 1.8,
            //                   offset: const Offset(0, 1),
            //                 ),
            //               ],
            //             ),
            //             child: Column(
            //               children: [
            //                 Row(
            //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //                   children: [
            //                     SizedBox(
            //                       child: Column(
            //                         crossAxisAlignment:
            //                             CrossAxisAlignment.start,
            //                         children: [
            //                           Row(
            //                             children: [
            //                               Icon(
            //                                 CupertinoIcons.arrow_up_circle_fill,
            //                                 color: Colors.green,
            //                                 size: 20,
            //                               ),
            //                               sizedBoxWT3,
            //                               Text_Widget(
            //                                 text: item.addedByType == "Driver"
            //                                     ? (isReceivingDriver
            //                                     ? "Transfer From: Route ${item.routeNumber ?? ''}"
            //                                     : (item.transferTo == "Sales Executive"
            //                                     ? "Transfer To: ${item.executiveName ?? 'Executive'}"
            //                                     : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
            //                                     : (item.addedByType == "Store Manager" || item.addedByType == "Store Operator")
            //                                     ? "Transfer From: Warehouse"
            //                                     : (item.addedByType == "Sales Executive"
            //                                     ? "Transfer From: ${item.addedByType ?? 'Executive'}"
            //                                     : (item.transferTo == "Sales Executive"
            //                                     ? "Transfer To: ${item.executiveName ?? 'Executive'}"
            //                                     : "Transfer To: Route ${item.transferToRouteNumber ?? ''}")),
            //
            //                                 fontSize: font15,
            //                                 fontweight: wt500,
            //                               ),
            //                             ],
            //                           ),
            //                           Text_Widget(
            //                             text: formattedDate,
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
            //                             text:
            //                                 item.transferStatus ?? 'no Status',
            //                             fontSize: font14,
            //                             fontweight: wt400,
            //                             color: Colors.green,
            //                           ),
            //                           Text_Widget(
            //                             text: formattedTime,
            //                             fontSize: font14,
            //                             fontweight: wt400,
            //                             color: grey5454,
            //                           ),
            //                         ],
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //                 StockTransferContainer_Widget(
            //                   title: 'Loaded',
            //                   filledCount: loadedItem.fiveGallonBottle ?? 0,
            //                   emptyCount: loadedItem.emptyFiveGallonBottle ?? 0,
            //                   items: loadedItem.otherProducts != null
            //                       ? loadedItem.otherProducts!.entries
            //                           .map<Map<String, String>>((entry) {
            //                           var product = entry.value;
            //                           return {
            //                             'label':
            //                                 product['productName'] ?? "Unknown",
            //                             'count': product['quantity'].toString(),
            //                           };
            //                         }).toList()
            //                       : [],
            //                   icon: CupertinoIcons.arrow_up_circle_fill,
            //                   color: greenA140,
            //                   backgroundColor:
            //                       warehouseinnerCardBackground ?? greenFFCC,
            //                 ),
            //                 // Unloaded container with unloadedItem data
            //                 StockTransferContainer_Widget(
            //                   title: 'Unloaded',
            //                   filledCount: unloadedItem.fiveGallonBottle ?? 0,
            //                   emptyCount:
            //                       unloadedItem.emptyFiveGallonBottle ?? 0,
            //                   items: unloadedItem.otherProducts != null
            //                       ? unloadedItem.otherProducts!.entries
            //                           .map<Map<String, String>>((entry) {
            //                           var product = entry.value;
            //                           return {
            //                             'label':
            //                                 product['productName'] ?? "Unknown",
            //                             'count': product['quantity'].toString(),
            //                           };
            //                         }).toList()
            //                       : [],
            //                   icon: CupertinoIcons.arrow_down_circle_fill,
            //                   backgroundColor:
            //                       warehouseinnerCardBackground ?? redE4E0,
            //                 ),
            //                 sizedBoxHT10,
            //                 // PrimaryButton_Widget(
            //                 //   text: isApproving ? 'Approved' : 'Approve',
            //                 //   backgroundColor: blue8ED0,
            //                 //   width: width / 1,
            //                 //   height: height / 18,
            //                 //   onPressed: () {
            //                 //     value1.approveTransfer(item);
            //                 //   },
            //                 // ),
            //               ],
            //             ),
            //           );
            //         },
            //         separatorBuilder: (context, index) {
            //           return sizedBoxHT10;
            //         },
            //       )
            //     : SizedBox.shrink(),

            // unloaded List......
            // sizedBoxHT20,
            // value1.filteredApprovedUnloadedList.isNotEmpty
            //     ? ListView.separated(
            //         // physics: ScrollPhysics(),
            //         physics: NeverScrollableScrollPhysics(),
            //         shrinkWrap: true,
            //         itemCount: value1.filteredApprovedUnloadedList.length,
            //         itemBuilder: (context, index) {
            //           var item = value1.filteredApprovedUnloadedList[index];
            //
            //           bool isReceivingDriver = value1.currentStaffDetails?.
            //           staffRoute.contains(item.transferToRouteNumber) ?? false;
            //           bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
            //               item.addedByType == "Store Manager");
            //           bool isPendingTransfer = item.transferStatus == "Pending";
            //
            //           DateTime addedDate =
            //               value1.getFormattedDateTime(item.addedDate);
            //           String formattedDate = value1.formatDateForUI(addedDate);
            //           String formattedTime = value1.formatTimeForUI(addedDate);
            //           return Container(
            //             padding: const EdgeInsets.symmetric(
            //                 vertical: 16, horizontal: 8),
            //             decoration: BoxDecoration(
            //               color: item.addedByType == "Store Operator"||item.addedByType == "Store Manager"
            //                   ? yellowFFEB
            //                   : const Color(0xFFDBF3FF),
            //               borderRadius: BorderRadius.circular(16),
            //               boxShadow: [
            //                 BoxShadow(
            //                   color: grey.withOpacity(0.1),
            //                   spreadRadius: 0.8,
            //                   blurRadius: 1.8,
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
            //                         crossAxisAlignment:
            //                             CrossAxisAlignment.start,
            //                         children: [
            //                           Row(
            //                             children: [
            //                               Icon(
            //                                 CupertinoIcons.arrow_up_circle_fill,
            //                                 color: Colors.green,
            //                                 size: 20,
            //                               ),
            //                               sizedBoxWT5,
            //                               Text_Widget(
            //                                 text: item.addedByType == "Driver"
            //                                     ? (isReceivingDriver
            //                                     ? "Transfer From: Route ${item.routeNumber ?? ''}"
            //                                     : (item.transferTo == "Sales Executive"
            //                                     ? "Transfer To: ${item.executiveName ?? 'Executive'}"
            //                                     : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
            //                                     : (item.addedByType == "Store Manager" || item.addedByType == "Store Operator")
            //                                     ? "Transfer From: Warehouse"
            //                                     : (item.addedByType == "Sales Executive"
            //                                     ? "Transfer From: ${item.addedByType ?? 'Executive'}"
            //                                     : (item.transferTo == "Sales Executive"
            //                                     ? "Transfer To: ${item.executiveName ?? 'Executive'}"
            //                                     : "Transfer To: Route ${item.transferToRouteNumber ?? ''}")),
            //
            //                                 fontSize: font15,
            //                                 fontweight: wt500,
            //                               ),
            //                             ],
            //                           ),
            //                           Text_Widget(
            //                             text: formattedDate,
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
            //                             text:
            //                                 item.transferStatus ?? 'no Status',
            //                             fontSize: font14,
            //                             fontweight: wt500,
            //                             color: Colors.green,
            //                           ),
            //                           Text_Widget(
            //                             text: formattedTime,
            //                             fontSize: font14,
            //                             fontweight: wt500,
            //                             color: grey5454,
            //                           ),
            //                         ],
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //                 StockTransferContainer_Widget(
            //                   title: 'Unloaded',
            //                   filledCount: item.fiveGallonBottle ?? 0,
            //                   emptyCount: item.emptyFiveGallonBottle ?? 0,
            //                   items: item.otherProducts != null
            //                       ? item.otherProducts!.entries
            //                           .map<Map<String, String>>((entry) {
            //                           var product = entry.value;
            //                           return {
            //                             'label':
            //                                 product['productName'] ?? "Unknown",
            //                             'count': product['quantity'].toString(),
            //                           };
            //                         }).toList()
            //                       : [],
            //                   icon: CupertinoIcons.arrow_down_circle_fill,
            //                   backgroundColor:
            //                       warehouseinnerCardBackground ?? redE4E0,
            //                 ),
            //                 sizedBoxHT10,
            //                 // PrimaryButton_Widget(
            //                 //   text: 'Approve',
            //                 //   backgroundColor: blue8ED0,
            //                 //   width: width / 1,
            //                 //   height: height / 18,
            //                 //   onPressed: () {
            //                 //     print("approve button clicked ");
            //                 //   },
            //                 // ),
            //               ],
            //             ),
            //           );
            //         },
            //         separatorBuilder: (context, index) {
            //           return sizedBoxHT10;
            //         },
            //       )
            //     : SizedBox.shrink(),

            if (value1.searchQuery.isNotEmpty &&
                value1.filteredApprovedLoadedList.isEmpty &&
                value1.filteredApprovedUnloadedList.isEmpty &&
                value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Center(child: Text("No search results found")),
              )
            else if (value1.searchQuery.isEmpty &&
                value1.currentSourceFilterForApprove != "All" &&
                value1.filteredApprovedLoadedList.isEmpty &&
                value1.filteredApprovedUnloadedList.isEmpty &&
                value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Center(
                  child: Text(
                      value1.currentSourceFilterForApprove == "Warehouse"
                          ? "No warehouse items found"
                          : "No route items found"),
                ),
              )
            else if (value1.filteredApprovedLoadedList.isEmpty &&
                value1.filteredApprovedUnloadedList.isEmpty &&
                value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Center(
                  child: Text("No stock transfers found for this date"),
                ),
              )
            // else if (value1.filteredApprovedLoadedList.isEmpty &&
            //     value1.filteredApprovedLoadedList.isEmpty &&
            //     value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
            //   Padding(
            //     padding: const EdgeInsets.only(top: 20.0),
            //     child: Center(child: Text("Pending list empty")),
            //   ),
          ],
        );
      }),
    );
  }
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
      this.height,
      this.onTaped});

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

// callender.....

class HorizontalCalendar extends StatefulWidget {
  final Function(DateTime?)? onDateSelected;

  const HorizontalCalendar({
    super.key,
    this.onDateSelected,
  });

  @override
  _HorizontalCalendarState createState() => _HorizontalCalendarState();
}

class _HorizontalCalendarState extends State<HorizontalCalendar> {
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  final ScrollController _scrollController = ScrollController();
  DateTime? selectedDate = DateTime.now();

  List<DateTime> generateDateList(DateTime month) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    DateTime today = DateTime.now();

    // If it's a past month, show all days
    if (month.year < today.year ||
        (month.year == today.year && month.month < today.month)) {
      return List<DateTime>.generate(daysInMonth, (index) {
        return DateTime(month.year, month.month, index + 1);
      });
    }

    // If it's the current month, only show days up to today
    return List<DateTime>.generate(today.day, (index) {
      return DateTime(month.year, month.month, index + 1);
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentDate();

      // Fetch initial data for today's date
      if (selectedDate != null) {
        _fetchDataForSelectedDate(selectedDate!);

        // Also call the parent's callback if provided
        if (widget.onDateSelected != null) {
          widget.onDateSelected!(selectedDate);
        }
      }
    });
  }

  // Helper method to fetch all required data for a selected date
  Future<void> _fetchDataForSelectedDate(DateTime date) async {
    final managerProvider =
        Provider.of<SalesManagerMainProvider>(context, listen: false);
    String routeNumber = managerProvider.routeNumber.isNotEmpty
        ? managerProvider.routeNumber[0]
        : '';

    if (routeNumber.isEmpty) return;

    try {
      // Perform all data fetching operations
      // await managerProvider.getTodaysOverViewCountsOnly(routeNumber, date);
      // await managerProvider.getProgressBarCount(routeNumber, date);

      // Set the selected date in the provider
      managerProvider.setSelectedDate(date);
    } catch (e) {
      print('Error fetching data for date ${date.toString()}: $e');
      // You could show an error message to the user here if needed
    }
  }

  void _scrollToCurrentDate() {
    List<DateTime> dateList = generateDateList(currentMonth);
    DateTime today = DateTime.now();
    int currentIndex = dateList.indexWhere((date) => date.day == today.day);

    if (currentIndex != -1) {
      double scrollTo =
          (currentIndex * 60.0) - (MediaQuery.of(context).size.width / 2) + 30;
      _scrollController.jumpTo(
          scrollTo.clamp(0, _scrollController.position.maxScrollExtent));
    }
  }

  @override
  Widget build(BuildContext context) {
    List<DateTime> dateList = generateDateList(currentMonth);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 12),
                onPressed: () {
                  setState(() {
                    currentMonth = DateTime(
                      currentMonth.year,
                      currentMonth.month - 1,
                    );
                  });
                  WidgetsBinding.instance
                      .addPostFrameCallback((_) => _scrollToCurrentDate());
                },
              ),
              Text_Widget(
                text: DateFormat.yMMMM().format(currentMonth),
                fontSize: font14,
                fontweight: wt600,
              ),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios, size: 12),
                onPressed: () {
                  // Only allow going forward to current month
                  DateTime now = DateTime.now();
                  if (currentMonth.year < now.year ||
                      (currentMonth.year == now.year &&
                          currentMonth.month < now.month)) {
                    setState(() {
                      currentMonth = DateTime(
                        currentMonth.year,
                        currentMonth.month + 1,
                      );
                    });
                    WidgetsBinding.instance
                        .addPostFrameCallback((_) => _scrollToCurrentDate());
                  }
                },
              ),
            ],
          ),
        ),
        SizedBox(
          height: 65,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: dateList.length,
            itemBuilder: (context, index) {
              DateTime date = dateList[index];
              bool isSelected = selectedDate != null &&
                  date.day == selectedDate!.day &&
                  date.month == selectedDate!.month &&
                  date.year == selectedDate!.year;
              bool isToday = isSameDay(date, DateTime.now());
              bool isPastOrToday = !date.isAfter(DateTime.now());
              bool isFuture = date.isAfter(DateTime.now());

              return InkWell(
                // Changed from GestureDetector to InkWell for better touch feedback
                onTap: isPastOrToday
                    ? () async {
                        setState(() {
                          selectedDate = date;
                        });

                        // Show loading indicator if needed
                        // You can uncomment this if you want to show a loading indicator
                        // ScaffoldMessenger.of(context).showSnackBar(
                        //   SnackBar(content: Text("Loading data for ${DateFormat('dd-MM-yyyy').format(date)}..."))
                        // );

                        // Fetch data for the selected date
                        await _fetchDataForSelectedDate(date);

                        // Notify parent when date is selected
                        if (widget.onDateSelected != null) {
                          widget.onDateSelected!(date);
                        }
                      }
                    : null,
                child: Container(
                  width: 60,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isSelected
                          ? [blueE9FF, blueFAFC, whiteFFFF]
                          : isToday
                              ? [
                                  Colors.grey.withOpacity(0.2),
                                  Colors.grey.withOpacity(0.1),
                                  whiteFFFF
                                ]
                              : [transparent, transparent],
                      begin: FractionalOffset.bottomCenter,
                      end: FractionalOffset.topCenter,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat.d().format(date),
                        style: TextStyle(
                          fontSize: font16,
                          color: isSelected
                              ? blue3F9D
                              : isToday
                                  ? Colors.black
                                  : isFuture
                                      ? Colors.grey.withOpacity(0.5)
                                      : Colors.black,
                          fontWeight: isSelected || isToday
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      Text(
                        DateFormat.E().format(date),
                        style: TextStyle(
                          fontSize: font16,
                          color: isSelected
                              ? blue3F9D
                              : isToday
                                  ? Colors.black
                                  : isFuture
                                      ? Colors.grey.withOpacity(0.5)
                                      : Colors.black,
                        ),
                      ),
                      if (isToday && !isSelected)
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                      if (isSelected)
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: blue3F9D,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Helper function to check if two dates are the same day
  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
