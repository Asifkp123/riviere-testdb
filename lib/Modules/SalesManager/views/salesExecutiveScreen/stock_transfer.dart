
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';


class StockTransferexecutive_SalesManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRoute;
  StockTransferexecutive_SalesManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.userRoute});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return ChangeNotifierProvider(
      create: (_) => SalesManagerMainProvider(),
      child: DefaultTabController(
        length: 2,
        child: Consumer<SalesManagerMainProvider>(
            builder: (context1,value1,child) {
              return Scaffold(
                backgroundColor: whiteF4F4,
                appBar: Appbar_Widget(
                  title: "Stock Transfer",
                  fontSize: 16,
                  fontWeight: wt600,
                ),
                body: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Column(
                      // mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        // Search bar and Transfer button
                        SizedBox(
                          height: 45,
                          child: Row(
                            children: [
                              SearchBar_Widget(
                                length: width / 1.63,
                                label: "Search",
                                onChanged: (value) {

                                  value1.searchStockTransfers(value);
                                },
                              ),
                              sizedBoxWT5, // Replace with your sized box widget
                              // Expanded(
                              //   flex: 1,
                              //   child: FittedBox(
                              //     child: InkWell(
                              //       onTap: () {
                              //         Navigator.push(
                              //           context,
                              //           MaterialPageRoute(
                              //               builder: (context) => Transfer(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRoute: userRoute,)),
                              //         );
                              //       },
                              //       child: PrimaryButtonWithIcon_Widget(
                              //         onPressed: () {},
                              //         text: 'Transfer',
                              //       ),
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                        // TabBar Section
                        Consumer<SalesManagerMainProvider>(
                          builder: (context, provider, _) {
                            return Container(
                              width: 250,
                              alignment: Alignment
                                  .topLeft,
                              child: TabBar(
                                onTap: (index) {
                                  provider.setTabIndex(index);


                                  if (index == 0) {


                                  } else if (index == 1) {

                                    // provider.getStockTransferApproved();
                                  }
                                },

                                isScrollable: false,
                                labelColor: Colors.black,
                                unselectedLabelColor: Colors.grey,
                                labelStyle: TextStyle(
                                  fontSize: font22,
                                  fontWeight: FontWeight.w500,
                                ),
                                unselectedLabelStyle: TextStyle(
                                  fontSize: font14,
                                  fontWeight: FontWeight.w400,
                                ),
                                indicator: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: blue8ED0,
                                      width: 3,
                                    ),
                                  ),
                                ),
                                dividerColor: transparent,
                                tabs: const [
                                  Tab(text: 'Pending'),
                                  Tab(text: 'Approved'),
                                ],
                              ),
                            );
                          },
                        ),
                        sizedBoxHT20, // Replace with your sized box widget
                        // Tab Content based on selected tab index
                        Consumer<SalesManagerMainProvider>(
                          builder: (context, provider, _) {
                            return IndexedStack(
                              index: provider.currentTabIndex,
                              children: [
                                StockTransferPendingScreenForSalseManager(),
                                // StockTransferApprovedScreenForSalseManager(),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
        ),
      ),
    );
  }
}



// class StockTransferApprovedScreenForSalseManager extends StatelessWidget {
//   const StockTransferApprovedScreenForSalseManager(
//       {super.key,
//         this.warehouseBackground,
//         this.warehouseinnerCardBackground,
//         this.routBackground,
//         this.routinnerCardBackground});
//   final Color? warehouseBackground;
//   final Color? warehouseinnerCardBackground;
//   final Color? routBackground;
//   final Color? routinnerCardBackground;
//   @override
//
//
//   Widget build(BuildContext context) {
//
//
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Consumer<DriverProvider>(builder: (context1, value1, child) {
//       return SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               // margin: EdgeInsets.symmetric(
//               //   horizontal: 16,
//               // ),
//               // padding: EdgeInsets.symmetric(vertical: 16),
//               decoration: BoxDecoration(
//                 color: whiteFFFF,
//                 borderRadius: BorderRadius.circular(22),
//                 boxShadow: [
//                   BoxShadow(
//                     color: grey.withOpacity(0.1),
//                     spreadRadius: 0,
//                     blurRadius: 2,
//                     offset: const Offset(0, 0),
//                   ),
//                 ],
//               ),
//               child: HorizontalCalendar(
//                 onDateSelected: (selectedDate)async {
//                   if (selectedDate == null) {
//
//                     Future.microtask(() {
//                       value1.getStockTransferApproved();
//                     });
//                   } else {
//
//                     Future.microtask(() {
//                       value1.filterApprovedListsByDate(selectedDate);
//                     });
//                   }
//                 },
//               ),
//             ),
//             sizedBoxHT16,
//             SizedBox(
//               height: 45,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: Container(
//                       height: height / 16,
//                       padding: EdgeInsets.symmetric(vertical: 12),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(6),
//                         color: whiteFFFF,
//                         boxShadow: [
//                           BoxShadow(
//                             color: grey.withOpacity(0.1),
//                             spreadRadius: 0,
//                             blurRadius: 2,
//                             offset: const Offset(0, 0),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 backgroundColor: yellowFFEB,
//                                 radius: 7,
//                               ),
//                               sizedBoxWT5,
//                               Text_Widget(text: 'Warehouse', fontSize: font12),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 backgroundColor: blueF3FF,
//                                 radius: 7,
//                               ),
//                               sizedBoxWT5,
//                               Text_Widget(text:"Route or Executive", fontSize: font12),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Container(
//                       width: width / 3,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(6),
//                         color: whiteFFFF,
//                         boxShadow: [
//                           BoxShadow(
//                             color: grey.withOpacity(0.1),
//                             spreadRadius: 0,
//                             blurRadius: 2,
//                             offset: Offset(0, 0),
//                           ),
//                         ],
//                       ),
//                       child: DropDownButton_Widget(
//                         items: ["All", 'Warehouse', "Route or Executive"],
//                         label: 'All',
//                         fontSize: 14,
//                         textColor: black1111,
//                         fontWeight: FontWeight.w400,
//                         onChanged: (value) {
//                           value1.filterApprovedStockTransfersBySource(
//                               value ?? "All");
//                         },
//                       )),
//                 ],
//               ),
//             ),
//             sizedBoxHT10,
//             // loaded list..........
//             sizedBoxHT15,
//             value1.approvedLoadedList.isEmpty &&
//                 value1.approvedUnloadedList.isEmpty &&
//                 value1.approvedLoadedAndUnloadedList.isEmpty
//                 ? Center(child: Text("Approve list empty"))
//                 : ListView.separated(
//               // physics: ScrollPhysics(),
//               physics: NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               itemCount: value1.filteredApprovedLoadedList.length,
//               itemBuilder: (context, index) {
//                 var item = value1.filteredApprovedLoadedList[index];
//
//                 bool isReceivingDriver = value1.currentStaffDetails?.
//                 staffRoute.contains(item.transferToRouteNumber) ?? false;
//                 bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
//                     item.addedByType == "Store Manager");
//                 bool isPendingTransfer = item.transferStatus == "Pending";
//
//                 final bool isApproving =
//                 value1.isItemBeingApproved(item.id ?? "");
//
//                 DateTime addedDate =
//                 value1.getFormattedDateTime(item.addedDate);
//                 String formattedDate = value1.formatDateForUI(addedDate);
//                 String formattedTime = value1.formatTimeForUI(addedDate);
//                 return Container(
//                   padding: const EdgeInsets.symmetric(
//                       vertical: 16, horizontal: 8),
//                   decoration: BoxDecoration(
//                     color: item.addedByType == "Store Operator"
//                         ? yellowFFEB
//                         : const Color(0xFFDBF3FF),
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: grey.withOpacity(0.1),
//                         spreadRadius: 0.8,
//                         blurRadius: 1.8,
//                         offset: const Offset(0, 1),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(
//                             child: Column(
//                               crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       CupertinoIcons.arrow_up_circle_fill,
//                                       color: Colors.green,
//                                       size: 20,
//                                     ),
//                                     sizedBoxWT5,
//                                     Text_Widget(
//                                       text: item.addedByType == "Driver"
//                                           ? (isReceivingDriver
//                                           ? "Transfer From: Route ${item.routeNumber ?? ''}"
//                                           : (item.transferTo == "Sales Executive"
//                                           ? "Transfer To: ${item.executiveName ?? 'Executive'}"
//                                           : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
//                                           : (item.transferTo == "Sales Executive"
//                                           ? "Transfer To: ${item.executiveName ?? 'Executive'}"
//                                           : "Transfer To: Route ${item.routeNumber ?? ''}"),
//                                       fontSize: font15,
//                                       fontweight: wt500,
//                                     ),
//                                   ],
//                                 ),
//                                 Text_Widget(
//                                   text: formattedDate,
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text_Widget(
//                                   text:
//                                   item.transferStatus ?? 'no status',
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: red30000,
//                                 ),
//                                 Text_Widget(
//                                   text: formattedTime,
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: grey5454,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       StockTransferContainer_Widget(
//                         title: 'Loaded',
//                         filledCount: item.fiveGallonBottle ?? 0,
//                         emptyCount: item.emptyFiveGallonBottle ?? 0,
//                         items: item.otherProducts != null
//                             ? item.otherProducts!.entries
//                             .map<Map<String, String>>((entry) {
//                           // Get the product data from the Map value
//                           var product = entry.value;
//                           return {
//                             'label':
//                             product['productName'] ?? "Unknown",
//                             'count': product['quantity'].toString(),
//                           };
//                         }).toList()
//                             : [],
//                         icon: CupertinoIcons.arrow_up_circle_fill,
//                         color: greenA140,
//                         backgroundColor:
//                         warehouseinnerCardBackground ?? greenFFCC,
//                       ),
//                       sizedBoxHT10,
//                       // PrimaryButton_Widget(
//                       //   text: isApproving ? 'Approved' : 'Approve',
//                       //   backgroundColor: blue8ED0,
//                       //   width: width / 1,
//                       //   height: height / 18,
//                       //   onPressed: () {
//                       //     value1.approveTransfer(item);
//                       //   },
//                       // ),
//                     ],
//                   ),
//                 );
//               },
//               separatorBuilder: (context, index) {
//                 return sizedBoxHT10;
//               },
//             ),
//
//             // loaded and unloaded at same time ............
//
//             sizedBoxHT20,
//             value1.filteredApprovedLoadedAndUnloadedList.isNotEmpty
//                 ? ListView.separated(
//               // physics: ScrollPhysics(),
//               physics: NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               itemCount:
//               value1.filteredApprovedLoadedAndUnloadedList.length ~/
//                   2,
//               itemBuilder: (context, index) {
//                 var loadedItem = value1
//                     .filteredApprovedLoadedAndUnloadedList
//                     .firstWhere(
//                       (item) =>
//                   item.transferType == "LOADED" &&
//                       item.transferId ==
//                           value1
//                               .filteredApprovedLoadedAndUnloadedList[
//                           index * 2]
//                               .transferId,
//                   orElse: () => value1
//                       .filteredApprovedLoadedAndUnloadedList[index * 2],
//                 );
//
//                 // Get the second document (should be the unloaded one)
//                 var unloadedItem = value1
//                     .filteredApprovedLoadedAndUnloadedList
//                     .firstWhere(
//                       (item) =>
//                   item.transferType == "UNLOADED" &&
//                       item.transferId ==
//                           value1
//                               .filteredApprovedLoadedAndUnloadedList[
//                           index * 2]
//                               .transferId,
//                   orElse: () =>
//                   value1.filteredApprovedLoadedAndUnloadedList[
//                   index * 2 + 1],
//                 );
//
//                 var item =
//                 value1.filteredApprovedLoadedAndUnloadedList[index];
//                 final bool isApproving =
//                 value1.isItemBeingApproved(item.id ?? "");
//                 bool isReceivingDriver = value1.currentStaffDetails?.
//                 staffRoute.contains(item.transferToRouteNumber) ?? false;
//                 bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
//                     item.addedByType == "Store Manager");
//                 bool isPendingTransfer = item.transferStatus == "Pending";
//
//                 DateTime addedDate =
//                 value1.getFormattedDateTime(item.addedDate);
//                 String formattedDate = value1.formatDateForUI(addedDate);
//                 String formattedTime = value1.formatTimeForUI(addedDate);
//                 return Container(
//                   padding: const EdgeInsets.symmetric(
//                       vertical: 16, horizontal: 8),
//                   decoration: BoxDecoration(
//                     color: item.addedByType == "Store Operator"
//                         ? yellowFFEB
//                         : const Color(0xFFDBF3FF),
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: grey.withOpacity(0.1),
//                         spreadRadius: 0.8,
//                         blurRadius: 1.8,
//                         offset: const Offset(0, 1),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(
//                             child: Column(
//                               crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       CupertinoIcons.arrow_up_circle_fill,
//                                       color: Colors.green,
//                                       size: 20,
//                                     ),
//                                     sizedBoxWT5,
//                                     Text_Widget(
//                                       text: item.addedByType == "Driver"
//                                           ? (isReceivingDriver
//                                           ? "Transfer From: Route ${item.routeNumber ?? ''}"
//                                           : (item.transferTo == "Sales Executive"
//                                           ? "Transfer To: ${item.executiveName ?? 'Executive'}"
//                                           : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
//                                           : (item.transferTo == "Sales Executive"
//                                           ? "Transfer To: ${item.executiveName ?? 'Executive'}"
//                                           : "Transfer To: Route ${item.routeNumber ?? ''}"),
//                                       fontSize: font15,
//                                       fontweight: wt500,
//                                     ),
//                                   ],
//                                 ),
//                                 Text_Widget(
//                                   text: formattedDate,
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text_Widget(
//                                   text:
//                                   item.transferStatus ?? 'no Status',
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: red30000,
//                                 ),
//                                 Text_Widget(
//                                   text: formattedTime,
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: grey5454,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       StockTransferContainer_Widget(
//                         title: 'Loaded',
//                         filledCount: loadedItem.fiveGallonBottle ?? 0,
//                         emptyCount: loadedItem.emptyFiveGallonBottle ?? 0,
//                         items: loadedItem.otherProducts != null
//                             ? loadedItem.otherProducts!.entries
//                             .map<Map<String, String>>((entry) {
//                           var product = entry.value;
//                           return {
//                             'label':
//                             product['productName'] ?? "Unknown",
//                             'count': product['quantity'].toString(),
//                           };
//                         }).toList()
//                             : [],
//                         icon: CupertinoIcons.arrow_up_circle_fill,
//                         color: greenA140,
//                         backgroundColor:
//                         warehouseinnerCardBackground ?? greenFFCC,
//                       ),
//                       // Unloaded container with unloadedItem data
//                       StockTransferContainer_Widget(
//                         title: 'Unloaded',
//                         filledCount: unloadedItem.fiveGallonBottle ?? 0,
//                         emptyCount:
//                         unloadedItem.emptyFiveGallonBottle ?? 0,
//                         items: unloadedItem.otherProducts != null
//                             ? unloadedItem.otherProducts!.entries
//                             .map<Map<String, String>>((entry) {
//                           var product = entry.value;
//                           return {
//                             'label':
//                             product['productName'] ?? "Unknown",
//                             'count': product['quantity'].toString(),
//                           };
//                         }).toList()
//                             : [],
//                         icon: CupertinoIcons.arrow_down_circle_fill,
//                         backgroundColor:
//                         warehouseinnerCardBackground ?? redE4E0,
//                       ),
//                       sizedBoxHT10,
//                       // PrimaryButton_Widget(
//                       //   text: isApproving ? 'Approved' : 'Approve',
//                       //   backgroundColor: blue8ED0,
//                       //   width: width / 1,
//                       //   height: height / 18,
//                       //   onPressed: () {
//                       //     value1.approveTransfer(item);
//                       //   },
//                       // ),
//                     ],
//                   ),
//                 );
//               },
//               separatorBuilder: (context, index) {
//                 return sizedBoxHT10;
//               },
//             )
//                 : SizedBox(),
//
//             // unloaded List......
//             sizedBoxHT20,
//             value1.filteredApprovedUnloadedList.isNotEmpty
//                 ? ListView.separated(
//               // physics: ScrollPhysics(),
//               physics: NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               itemCount: value1.filteredApprovedUnloadedList.length,
//               itemBuilder: (context, index) {
//                 var item = value1.filteredApprovedUnloadedList[index];
//
//                 bool isReceivingDriver = value1.currentStaffDetails?.
//                 staffRoute.contains(item.transferToRouteNumber) ?? false;
//                 bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
//                     item.addedByType == "Store Manager");
//                 bool isPendingTransfer = item.transferStatus == "Pending";
//
//                 DateTime addedDate =
//                 value1.getFormattedDateTime(item.addedDate);
//                 String formattedDate = value1.formatDateForUI(addedDate);
//                 String formattedTime = value1.formatTimeForUI(addedDate);
//                 return Container(
//                   padding: const EdgeInsets.symmetric(
//                       vertical: 16, horizontal: 8),
//                   decoration: BoxDecoration(
//                     color: item.addedByType == "Store Operator"
//                         ? yellowFFEB
//                         : const Color(0xFFDBF3FF),
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: grey.withOpacity(0.1),
//                         spreadRadius: 0.8,
//                         blurRadius: 1.8,
//                         offset: const Offset(0, 1),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(
//                             child: Column(
//                               crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       CupertinoIcons.arrow_up_circle_fill,
//                                       color: Colors.green,
//                                       size: 20,
//                                     ),
//                                     sizedBoxWT5,
//                                     Text_Widget(
//                                       text: item.addedByType == "Driver"
//                                           ? (isReceivingDriver
//                                           ? "Transfer From: Route ${item.routeNumber ?? ''}"
//                                           : (item.transferTo == "Sales Executive"
//                                           ? "Transfer To: ${item.executiveName ?? 'Executive'}"
//                                           : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
//                                           : (item.transferTo == "Sales Executive"
//                                           ? "Transfer To: ${item.executiveName ?? 'Executive'}"
//                                           : "Transfer To: Route ${item.routeNumber ?? ''}"),
//                                       fontSize: font15,
//                                       fontweight: wt500,
//                                     ),
//                                   ],
//                                 ),
//                                 Text_Widget(
//                                   text: formattedDate,
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text_Widget(
//                                   text:
//                                   item.transferStatus ?? 'no Status',
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: red30000,
//                                 ),
//                                 Text_Widget(
//                                   text: formattedTime,
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: grey5454,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       StockTransferContainer_Widget(
//                         title: 'Unloaded',
//                         filledCount: item.fiveGallonBottle ?? 0,
//                         emptyCount: item.emptyFiveGallonBottle ?? 0,
//                         items: item.otherProducts != null
//                             ? item.otherProducts!.entries
//                             .map<Map<String, String>>((entry) {
//                           var product = entry.value;
//                           return {
//                             'label':
//                             product['productName'] ?? "Unknown",
//                             'count': product['quantity'].toString(),
//                           };
//                         }).toList()
//                             : [],
//                         icon: CupertinoIcons.arrow_down_circle_fill,
//                         backgroundColor:
//                         warehouseinnerCardBackground ?? redE4E0,
//                       ),
//                       sizedBoxHT10,
//                       // PrimaryButton_Widget(
//                       //   text: 'Approve',
//                       //   backgroundColor: blue8ED0,
//                       //   width: width / 1,
//                       //   height: height / 18,
//                       //   onPressed: () {
//                       //     print("approve button clicked ");
//                       //   },
//                       // ),
//                     ],
//                   ),
//                 );
//               },
//               separatorBuilder: (context, index) {
//                 return sizedBoxHT10;
//               },
//             )
//                 : SizedBox(),
//
//             if (value1.searchQuery.isNotEmpty &&
//                 value1.filteredApprovedLoadedList.isEmpty &&
//                 value1.filteredApprovedUnloadedList.isEmpty &&
//                 value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
//               Padding(
//                 padding: const EdgeInsets.only(top: 20.0),
//                 child: Center(child: Text("No search results found")),
//               )
//             else if (value1.searchQuery.isEmpty &&
//                 value1.currentSourceFilterForApprove != "All" &&
//                 value1.filteredApprovedLoadedList.isEmpty &&
//                 value1.filteredApprovedUnloadedList.isEmpty &&
//                 value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
//               Padding(
//                 padding: const EdgeInsets.only(top: 20.0),
//                 child: Center(
//                   child: Text(
//                       value1.currentSourceFilterForApprove == "Warehouse"
//                           ? "No warehouse items found"
//                           : "No route items found"),
//                 ),
//               )
//             else if (value1.filteredApprovedLoadedList.isEmpty &&
//                   value1.filteredApprovedUnloadedList.isEmpty &&
//                   value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 20.0),
//                   child: Center(
//                     child: Text("No stock transfers found for this date"),
//                   ),
//                 )
//             // else if (value1.filteredApprovedLoadedList.isEmpty &&
//             //     value1.filteredApprovedLoadedList.isEmpty &&
//             //     value1.filteredApprovedLoadedAndUnloadedList.isEmpty)
//             //   Padding(
//             //     padding: const EdgeInsets.only(top: 20.0),
//             //     child: Center(child: Text("Pending list empty")),
//             //   ),
//           ],
//         ),
//       );
//     });
//   }
// }

class StockTransferPendingScreenForSalseManager extends StatelessWidget {
  const StockTransferPendingScreenForSalseManager(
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

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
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

              sizedBoxHT15,
              value1.loadedOnlyList.isEmpty && value1.unloadedOnlyList.isEmpty && value1.loadedAndUnloadedList.isEmpty
                  ? Center(child: Text("Pending list empty"))
                  :
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: value1.filteredLoadedOnlyList.length,
                itemBuilder: (context, index) {
                  var item = value1.filteredLoadedOnlyList[index];
                  final bool isApproving = value1.isItemBeingApproved(item.id??"");

                  // bool isReceivingDriver = value1.currentStaffDetails?.
                  // staffRoute.contains(item.transferToRouteNumber) ?? false;
                  // bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
                  //     item.addedByType == "Store Manager");
                  // bool isPendingTransfer = item.transferStatus == "Pending";
                  //

                  DateTime addedDate = value1.getFormattedDateTime(item.addedDate);
                  String formattedDate = value1.formatDateForUI(addedDate);
                  String formattedTime = value1.formatTimeForUI(addedDate);

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 12 ),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: item.addedByType == "Store Operator"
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
                                      // Text_Widget(
                                      //   text: item.addedByType == "Driver"
                                      //       ? (isReceivingDriver
                                      //       ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                      //       : (item.transferTo == "Sales Executive"
                                      //       ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                      //       : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                      //       : (item.transferTo == "Sales Executive"
                                      //       ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                      //       : "Transfer To: Route ${item.routeNumber ?? ''}"),
                                      //   fontSize: font15,
                                      //   fontweight: wt500,
                                      // ),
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
                        value1.isItemLoading(item.id??'')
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
                            // value1.approveTransfer(item);
                          },
                        )
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return sizedBoxHT10;
                },
              ),


              // loaded and unloaded at same time ............

              sizedBoxHT20,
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
                  //
                  // bool isReceivingDriver = value1.currentStaffDetails?.
                  // staffRoute.contains(item.transferToRouteNumber) ?? false;
                  // bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
                  //     item.addedByType == "Store Manager");
                  // bool isPendingTransfer = item.transferStatus == "Pending";

                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: item.addedByType == "Store Operator"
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
                                      // Text_Widget(
                                      //   text: item.addedByType == "Driver"
                                      //       ? (isReceivingDriver
                                      //       ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                      //       : (item.transferTo == "Sales Executive"
                                      //       ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                      //       : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                      //       : (item.transferTo == "Sales Executive"
                                      //       ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                      //       : "Transfer To: Route ${item.routeNumber ?? ''}"),
                                      //   fontSize: font15,
                                      //   fontweight: wt500,
                                      // ),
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

                  // bool isReceivingDriver = value1.currentStaffDetails?.
                  // staffRoute.contains(item.transferToRouteNumber) ?? false;
                  // bool isStoreOperatorOrManager = (item.addedByType == "Store Operator"||
                  //     item.addedByType == "Store Manager");
                  // bool isPendingTransfer = item.transferStatus == "Pending";

                  return Container(
                    padding:  EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: item.addedByType == "Store Operator"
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
                                      // Text_Widget(
                                      //   text: item.addedByType == "Driver"
                                      //       ? (isReceivingDriver
                                      //       ? "Transfer From: Route ${item.routeNumber ?? ''}"
                                      //       : (item.transferTo == "Sales Executive"
                                      //       ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                      //       : "Transfer To: Route ${item.transferToRouteNumber ?? ''}"))
                                      //       : (item.transferTo == "Sales Executive"
                                      //       ? "Transfer To: ${item.executiveName ?? 'Executive'}"
                                      //       : "Transfer To: Route ${item.routeNumber ?? ''}"),
                                      //   fontSize: font15,
                                      //   fontweight: wt500,
                                      // ),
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
                        // sizedBoxHT10,
                        // (isReceivingDriver || isStoreOperatorOrManager) && isPendingTransfer?
                        // PrimaryButton_Widget(
                        //
                        //   text: isApproving ? 'Approved' : 'Approve',
                        //   backgroundColor: blue8ED0,
                        //   width: width / 1,
                        //   height: height / 18,
                        //   onPressed: () {
                        //     value1.approveTransfer(item);
                        //   },
                        // ):SizedBox()
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return sizedBoxHT10;
                },
              ):SizedBox(),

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


              SizedBox(height: 40,)

            ],
          );
        }
    );
  }
}

// // class HorizontalCalendar extends StatefulWidget {
// //   final Function(DateTime?)? onDateSelected;
// //
// //   const HorizontalCalendar({
// //     super.key,
// //     this.onDateSelected,
// //   });
// //
// //   @override
// //   _HorizontalCalendarState createState() => _HorizontalCalendarState();
// // }
//
// class _HorizontalCalendarState extends State<HorizontalCalendar> {
//   DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
//   final ScrollController _scrollController = ScrollController();
//   DateTime? selectedDate = DateTime.now();
//
//   List<DateTime> generateDateList(DateTime month) {
//     int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
//     DateTime today = DateTime.now();
//
//     // If it's a past month, show all days
//     if (month.year < today.year || (month.year == today.year && month.month < today.month)) {
//       return List<DateTime>.generate(daysInMonth, (index) {
//         return DateTime(month.year, month.month, index + 1);
//       });
//     }
//
//     // If it's the current month, only show days up to today
//     return List<DateTime>.generate(today.day, (index) {
//       return DateTime(month.year, month.month, index + 1);
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _scrollToCurrentDate();
//
//       // Fetch initial data for today's date
//       if (selectedDate != null) {
//         _fetchDataForSelectedDate(selectedDate!);
//
//         // Also call the parent's callback if provided
//         if (widget.onDateSelected != null) {
//           widget.onDateSelected!(selectedDate);
//         }
//       }
//     });
//   }
//
//   // Helper method to fetch all required data for a selected date
//   Future<void> _fetchDataForSelectedDate(DateTime date) async {
//     final managerProvider = Provider.of<SalesManagerMainProvider>(context, listen: false);
//     String routeNumber = managerProvider.routeNumber.isNotEmpty
//         ? managerProvider.routeNumber[0]
//         : '';
//
//     if (routeNumber.isEmpty) return;
//
//     try {
//       // Perform all data fetching operations
//       await managerProvider.getTodaysOverViewCountsOnly(routeNumber, date);
//       await managerProvider.getProgressBarCount(routeNumber, date);
//
//
//       // Set the selected date in the provider
//       managerProvider.setSelectedDate(date);
//     } catch (e) {
//       print('Error fetching data for date ${date.toString()}: $e');
//       // You could show an error message to the user here if needed
//     }
//   }
//
//   void _scrollToCurrentDate() {
//     List<DateTime> dateList = generateDateList(currentMonth);
//     DateTime today = DateTime.now();
//     int currentIndex = dateList.indexWhere((date) => date.day == today.day);
//
//     if (currentIndex != -1) {
//       double scrollTo = (currentIndex * 60.0) - (MediaQuery.of(context).size.width / 2) + 30;
//       _scrollController.jumpTo(scrollTo.clamp(0, _scrollController.position.maxScrollExtent));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     List<DateTime> dateList = generateDateList(currentMonth);
//
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.arrow_back_ios, size: 12),
//                 onPressed: () {
//                   setState(() {
//                     currentMonth = DateTime(
//                       currentMonth.year,
//                       currentMonth.month - 1,
//                     );
//                   });
//                   WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToCurrentDate());
//                 },
//               ),
//               Text_Widget(
//                 text: DateFormat.yMMMM().format(currentMonth),
//                 fontSize: font14,
//                 fontweight: wt600,
//               ),
//               IconButton(
//                 icon: const Icon(Icons.arrow_forward_ios, size: 12),
//                 onPressed: () {
//                   // Only allow going forward to current month
//                   DateTime now = DateTime.now();
//                   if (currentMonth.year < now.year ||
//                       (currentMonth.year == now.year && currentMonth.month < now.month)) {
//                     setState(() {
//                       currentMonth = DateTime(
//                         currentMonth.year,
//                         currentMonth.month + 1,
//                       );
//                     });
//                     WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToCurrentDate());
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//         SizedBox(
//           height: 65,
//           child: ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: dateList.length,
//             itemBuilder: (context, index) {
//               DateTime date = dateList[index];
//               bool isSelected = selectedDate != null &&
//                   date.day == selectedDate!.day &&
//                   date.month == selectedDate!.month &&
//                   date.year == selectedDate!.year;
//               bool isToday = isSameDay(date, DateTime.now());
//               bool isPastOrToday = !date.isAfter(DateTime.now());
//               bool isFuture = date.isAfter(DateTime.now());
//
//               return InkWell(  // Changed from GestureDetector to InkWell for better touch feedback
//                 onTap: isPastOrToday
//                     ? () async {
//                   setState(() {
//                     selectedDate = date;
//                   });
//
//                   // Show loading indicator if needed
//                   // You can uncomment this if you want to show a loading indicator
//                   // ScaffoldMessenger.of(context).showSnackBar(
//                   //   SnackBar(content: Text("Loading data for ${DateFormat('dd-MM-yyyy').format(date)}..."))
//                   // );
//
//                   // Fetch data for the selected date
//                   await _fetchDataForSelectedDate(date);
//
//                   // Notify parent when date is selected
//                   if (widget.onDateSelected != null) {
//                     widget.onDateSelected!(date);
//                   }
//                 }
//                     : null,
//                 child: Container(
//                   width: 60,
//                   margin: const EdgeInsets.symmetric(horizontal: 5),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: isSelected
//                           ? [blueE9FF, blueFAFC, whiteFFFF]
//                           : isToday
//                           ? [Colors.grey.withOpacity(0.2), Colors.grey.withOpacity(0.1), whiteFFFF]
//                           : [transparent, transparent],
//                       begin: FractionalOffset.bottomCenter,
//                       end: FractionalOffset.topCenter,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         DateFormat.d().format(date),
//                         style: TextStyle(
//                           fontSize: font16,
//                           color: isSelected
//                               ? blue3F9D
//                               : isToday
//                               ? Colors.black
//                               : isFuture
//                               ? Colors.grey.withOpacity(0.5)
//                               : Colors.black,
//                           fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal,
//                         ),
//                       ),
//                       Text(
//                         DateFormat.E().format(date),
//                         style: TextStyle(
//                           fontSize: font16,
//                           color: isSelected
//                               ? blue3F9D
//                               : isToday
//                               ? Colors.black
//                               : isFuture
//                               ? Colors.grey.withOpacity(0.5)
//                               : Colors.black,
//                         ),
//                       ),
//
//                       if (isToday && !isSelected)
//                         Container(
//                           margin: const EdgeInsets.only(top: 4),
//                           width: 6,
//                           height: 6,
//                           decoration: const BoxDecoration(
//                             color: Colors.grey,
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//
//                       if (isSelected)
//                         Container(
//                           margin: const EdgeInsets.only(top: 4),
//                           width: 6,
//                           height: 6,
//                           decoration: const BoxDecoration(
//                             color: blue3F9D,
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Helper function to check if two dates are the same day
//   bool isSameDay(DateTime a, DateTime b) {
//     return a.year == b.year && a.month == b.month && a.day == b.day;
//   }
//
//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }
// }


// class SearchBar_Widget extends StatelessWidget {
//   final double? length;
//   final double? boxHeight;
//   final Color? iconColor;
//   final String? label;
//   final String? hintText;
//   final Color? textColor;
//   final TextEditingController? controller;
//   final void Function()? onTap;
//   final void Function(String)? onSubmitted;
//   final void Function(String)? onChanged;
//   final void Function(String)? onClear;
//   final Widget? suffixIcon;
//   final String? selectedContainer; // New parameter
//   final Widget? containerWidget;
//   final Color? borderColor;
//   final double? borderRadius;
//   final double? iconSize;
//   final double? fontSize;
//   final bool? readOnly;
//
//   const SearchBar_Widget({
//     super.key,
//     this.length,
//     this.boxHeight,
//     this.iconColor,
//     this.label,
//     this.textColor,
//     this.hintText,
//     this.suffixIcon,
//     this.controller,
//     this.onChanged,
//     this.selectedContainer,
//     this.containerWidget,
//     this.borderRadius,
//     this.borderColor,
//     this.iconSize,
//     this.fontSize,
//     this.onTap,
//     this.onSubmitted,
//     this.readOnly,
//     this.onClear,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return SizedBox(
//         height: boxHeight ?? 50,
//         width: length ?? width / 1,
//         child: TextField(
//           onSubmitted: onSubmitted,
//           readOnly: readOnly ?? false,
//           onTap: onTap,
//           controller: controller,
//           onChanged: onChanged,
//           decoration: InputDecoration(
//             contentPadding: const EdgeInsets.only(bottom: 11),
//             filled: true,
//             fillColor: whiteFFFF,
//             hintText: label,
//             hintStyle: GoogleFonts.poppins(
//               textStyle: TextStyle(
//                 fontSize: fontSize ?? font14,
//                 fontWeight: wt400,
//                 color: textColor ?? grey5454,
//               ),
//             ),
//             prefixIcon: containerWidget ??
//                 Icon(
//                   Icons.search,
//                   color: iconColor ?? black0000,
//                   size: iconSize,
//                 ),
//             suffixIcon: suffixIcon,
//             border: OutlineInputBorder(
//               borderSide: BorderSide(
//                 color: borderColor ?? greyDEDEDE,
//                 width: 1.0,
//               ),
//               borderRadius: BorderRadius.circular(
//                 (borderRadius ?? 12),
//               ),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderSide: BorderSide(
//                 color: borderColor ?? greyDEDEDE,
//                 width: 1.0,
//               ),
//               borderRadius: BorderRadius.circular(
//                 (borderRadius ?? 12),
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(borderRadius ?? 12),
//               borderSide: BorderSide(
//                 color: borderColor ?? greyDEDEDE,
//                 width: 1,
//               ),
//             ),
//           ),
//         ));
//   }
// }