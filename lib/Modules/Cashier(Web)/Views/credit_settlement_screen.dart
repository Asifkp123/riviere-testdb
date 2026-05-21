import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../widgets/PaginationForSettlementWidget.dart';

// class CreditSettlementScreen extends StatelessWidget {
//   CreditSettlementScreen({super.key, this.regionid});
//   final selectedRouteNotifier = ValueNotifier<String?>(null);
//   ScrollController verticalScrollCT = ScrollController();
//   String? regionid;
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     // Add initState equivalent
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!context.read<CashierProvider>().isLoadingSettlements) {
//         context
//             .read<CashierProvider>()
//             .getCreditSettlementReport(regionid ?? '');
//       }
//     });
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: whiteFFFF,
//         leading: InkWell(
//             onTap: () {
//               Navigator.pop(context);
//             },
//             child: Icon(Icons.keyboard_arrow_left_sharp)),
//         title: Text(
//           "Credit Settlement",
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.w500,
//             fontSize: 18,
//             color: black1111,
//           ),
//         ),
//         toolbarHeight: 75,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 20),
//             child: PrimaryButton_Widget(
//               text: "New Settlement",
//               onPressed: () {
//                 showShiftLocationDialog(context, regionid!);
//               },
//             ),
//           )
//         ],
//       ),
//       backgroundColor: whiteF4F4,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
//         child: Column(
//           children: [
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//               height: 92,
//               decoration: BoxDecoration(
//                   color: whiteFFFF, borderRadius: BorderRadius.circular(15)),
//               child: Consumer<CashierProvider>(
//                 builder: (context, provider, _) {
//                   return Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // Search TextField
//                       Container(
//                         height: 40,
//                         width: width / 6,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: grey9B9B),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: TextField(
//                           controller: provider.creditSearchController,
//                           onChanged: (_) => provider.filterSettlements(),
//                           decoration: InputDecoration(
//                             hintText: "Search by Name, Route or ID",
//                             hintStyle: TextStyle(color: grey9B9B, fontSize: 14),
//                             filled: true,
//                             fillColor: Colors.white,
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(30),
//                               borderSide: BorderSide.none,
//                             ),
//                             prefixIcon: Icon(Icons.search, color: grey9B9B),
//                           ),
//                         ),
//                       ),
//
//                       // Date Range Picker
//                       Row(
//                         children: [
//                           ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               elevation: 0,
//                               backgroundColor: Colors.white,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                                 side: BorderSide(color: grey9B9B),
//                               ),
//                             ),
//                             onPressed: () async {
//                               DateTimeRange? dateRange =
//                                   await showDateRangePicker(
//                                 context: context,
//                                 firstDate: DateTime(2020),
//                                 lastDate: DateTime.now(),
//                                 initialDateRange:
//                                     provider.filterStartDate != null &&
//                                             provider.filterEndDate != null
//                                         ? DateTimeRange(
//                                             start: provider.filterStartDate!,
//                                             end: provider.filterEndDate!,
//                                           )
//                                         : null,
//                               );
//
//                               if (dateRange != null) {
//                                 provider.setDateFilter(
//                                     dateRange.start, dateRange.end);
//                               }
//                             },
//                             child: Container(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 16, vertical: 8),
//                               child: Row(
//                                 children: [
//                                   Icon(Icons.calendar_today,
//                                       color: grey5454, size: 18),
//                                   SizedBox(width: 8),
//                                   Text(
//                                     provider.filterStartDate != null
//                                         ? "${DateFormat('dd/MM/yyyy').format(provider.filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(provider.filterEndDate!)}"
//                                         : "Select Date Range",
//                                     style: GoogleFonts.poppins(
//                                       color: grey5454,
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           if (provider.filterStartDate != null ||
//                               provider.creditSearchController.text.isNotEmpty)
//                             IconButton(
//                               onPressed: () => provider.clearFilters(),
//                               icon: Icon(Icons.clear, color: grey5454),
//                               tooltip: "Clear Filters",
//                             ),
//                         ],
//                       ),
//                       Center(
//                         child: InkWell(
//                           onTap: () =>
//                               provider.downloadFilteredSettlementsAsPDF(),
//                           child: Container(
//                             width: 44,
//                             height: 44,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(8),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.2),
//                                   offset: Offset(0, 4),
//                                   blurRadius: 8,
//                                   spreadRadius: 0,
//                                 ),
//                               ],
//                             ),
//                             child: Center(
//                                 child: Image.asset(
//                               "assets/images/vscode-icons_file-type-pdf2.png",
//                               scale: 4,
//                             )),
//                           ),
//                         ),
//                       ),
//                       Center(
//                         child: InkWell(
//                           onTap: () {
//                             provider.downloadFilteredSettlementsAsExcel();
//                           },
//                           child: Container(
//                             width: 44,
//                             height: 44,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(8),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.2),
//                                   offset: Offset(0, 4),
//                                   blurRadius: 8,
//                                   spreadRadius: 0,
//                                 ),
//                               ],
//                             ),
//                             child: Center(
//                                 child: Image.asset(
//                               "assets/images/vscode-icons_file-type-excel.png",
//                               scale: 4,
//                             )),
//                           ),
//                         ),
//                       ),
//                       // Existing Total Cards
//                       Container(
//                         height: 60,
//                         width: width / 7.8,
//                         decoration: BoxDecoration(
//                             color: blueF3FF,
//                             borderRadius: BorderRadius.circular(4)),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Text_Widget(
//                               text: "Credit Amount (AED)",
//                               fontSize: 10,
//                               fontweight: wt400,
//                               color: grey5454,
//                             ),
//                             sizedBoxHT8,
//                             Text_Widget(
//                               text: NumberFormat("#,##0.00")
//                                   .format(provider.totalCreditAmount),
//                               fontSize: 14,
//                               fontweight: wt700,
//                               color: blue3F9D,
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         height: 60,
//                         width: width / 7.8,
//                         decoration: BoxDecoration(
//                             color: blueF3FF,
//                             borderRadius: BorderRadius.circular(4)),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Text_Widget(
//                               text: "Amount Paid (AED)",
//                               fontSize: 10,
//                               fontweight: wt400,
//                               color: grey5454,
//                             ),
//                             sizedBoxHT8,
//                             Text_Widget(
//                               text: NumberFormat("#,##0.00")
//                                   .format(provider.totalReceivedAmount),
//                               fontSize: 14,
//                               fontweight: wt700,
//                               color: blue3F9D,
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         height: 60,
//                         width: width / 7.8,
//                         decoration: BoxDecoration(
//                             color: blueF3FF,
//                             borderRadius: BorderRadius.circular(4)),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Text_Widget(
//                               text: "Credit Balance",
//                               fontSize: 10,
//                               fontweight: wt400,
//                               color: grey5454,
//                             ),
//                             sizedBoxHT8,
//                             Text_Widget(
//                               text: NumberFormat("#,##0.00")
//                                   .format(provider.totalPendingAmount),
//                               fontSize: 14,
//                               fontweight: wt700,
//                               color: blue3F9D,
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   );
//                 },
//               ),
//             ),
//             SizedBox(
//               height: 25,
//             ),
//             Flexible(
//               fit: FlexFit.tight,
//               child: Column(
//                 children: [
//                   Flexible(
//                     fit: FlexFit.tight,
//                     child:
//                         Consumer<MainProvider>(builder: (context, val, child) {
//                       return SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                   color: tableblue,
//                                   borderRadius: BorderRadius.circular(8)),
//                               height: 54,
//                               // width: width,
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   Container(
//                                     alignment: Alignment.centerLeft,
//                                     padding: EdgeInsets.only(left: 18),
//                                     width: width / 9,
//                                     child: Text(
//                                       "Date",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: width / 10,
//                                     child: Text(
//                                       "Time",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: width / 7,
//                                     child: Text(
//                                       "Cashier",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: width / 9,
//                                     child: Text(
//                                         style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: 12),
//                                         "Route"),
//                                   ),
//                                   SizedBox(
//                                     width: width / 7,
//                                     child: Text(
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: 12,
//                                         ),
//                                         "Salesman"),
//                                   ),
//                                   SizedBox(
//                                     width: width / 7,
//                                     child: Text(
//                                       "Credit Amount",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: width / 9,
//                                     child: Text(
//                                       "Amount Paid",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: width / 8,
//                                     child: Text(
//                                       "Credit Balance",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                   Scrollbar(
//                                     controller: verticalScrollCT,
//                                     scrollbarOrientation:
//                                         ScrollbarOrientation.right,
//                                     thumbVisibility: true,
//                                     thickness: 8,
//                                     child: SingleChildScrollView(
//                                       controller: verticalScrollCT,
//                                       physics: const BouncingScrollPhysics(),
//                                       padding: const EdgeInsets.only(left: 8),
//                                       scrollDirection: Axis.vertical,
//                                       child: child,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Flexible(
//                               fit: FlexFit.tight,
//                               child: SingleChildScrollView(
//                                   scrollDirection: Axis.vertical,
//                                   child: Consumer<CashierProvider>(
//                                     builder: (context, provider, _) {
//                                       if (provider.isLoadingSettlements) {
//                                         return Center(
//                                             child: CircularProgressIndicator(
//                                           color: blue3F9D,
//                                         ));
//                                       }
//
//                                       if (provider
//                                           .filteredSettlements.isEmpty) {
//                                         return Center(
//                                           child: Text(
//                                             "No settlements found",
//                                             style: GoogleFonts.poppins(
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.w500,
//                                             ),
//                                           ),
//                                         );
//                                       }
//
//                                       return Table(
//                                         columnWidths: {
//                                           0: FixedColumnWidth(width / 9),
//                                           1: FixedColumnWidth(width / 10),
//                                           2: FixedColumnWidth(width / 7),
//                                           3: FixedColumnWidth(width / 9),
//                                           4: FixedColumnWidth(width / 7),
//                                           5: FixedColumnWidth(width / 7),
//                                           6: FixedColumnWidth(width / 9),
//                                           7: FixedColumnWidth(width / 8),
//                                         },
//                                         children: provider.filteredSettlements
//                                             .map((settlement) {
//                                           bool isEven = provider
//                                               .filteredSettlements
//                                               .indexOf(settlement)
//                                               .isEven;
//                                           return TableRow(
//                                             decoration: BoxDecoration(
//                                               color: isEven
//                                                   ? Colors.white
//                                                   : whiteF4F4,
//                                             ),
//                                             children: [
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           left: 18),
//                                                   child: Text(
//                                                     DateFormat('dd/MM/yyyy')
//                                                         .format(settlement
//                                                             .settlementDate),
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   child: Text(
//                                                     DateFormat('hh:mm a')
//                                                         .format(settlement
//                                                             .settlementDate),
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   child: Text(
//                                                     settlement.addedByName,
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   child: Text(
//                                                     settlement.salesmanRoute,
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   child: Text(
//                                                     settlement.salesmanName,
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   child: Text(
//                                                     "${settlement.totalCredit.toStringAsFixed(2)} AED",
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   child: Text(
//                                                     "${settlement.receivedAmount.toStringAsFixed(2)} AED",
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                               TableCell(
//                                                 child: Container(
//                                                   alignment:
//                                                       Alignment.centerLeft,
//                                                   height: height / 15,
//                                                   child: Text(
//                                                     "${settlement.pendingAmount.toStringAsFixed(2)} AED",
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           );
//                                         }).toList(),
//                                       );
//                                     },
//                                   )),
//                             ),
//                           ],
//                         ),
//                       );
//                     }),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void showShiftLocationDialog(BuildContext context, String regionId) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Dialog(
//           insetPadding: EdgeInsets.symmetric(horizontal: 15),
//           backgroundColor: whiteF7F7,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Container(
//             width: width / 2.8,
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//             decoration: BoxDecoration(
//               color: whiteF7F7,
//               borderRadius: BorderRadius.circular(20.0),
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Consumer<CashierProvider>(
//                     builder: (context, provider, _) {
//                       return Stack(
//                         children: [
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 10),
//                             height: 80,
//                             width: width / 3,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(18),
//                               color: greyEBEB,
//                             ),
//                             child: Column(
//                               children: [
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: TextField(
//                                         controller: provider.searchController,
//                                         onChanged: (value) {},
//                                         decoration: InputDecoration(
//                                           border: InputBorder.none,
//                                           hintText:
//                                               "Search by Name, ID, or Phone",
//                                           hintStyle: GoogleFonts.poppins(
//                                             fontWeight: FontWeight.w400,
//                                             fontSize: 12,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(width: 30),
//                                     InkWell(
//                                       onTap: () {
//                                         provider.fetchSalesExecutives(
//
//                                             regionId,provider.searchController.text,);
//                                         print(regionId);
//                                       },
//                                       child: Container(
//                                         width: 100,
//                                         height: 40,
//                                         decoration: BoxDecoration(
//                                           color: blue3F9D,
//                                           borderRadius:
//                                               BorderRadius.circular(28),
//                                         ),
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.center,
//                                           children: [
//                                             if (provider.isLoadingSalesmen)
//                                               SizedBox(
//                                                 width: 20,
//                                                 height: 20,
//                                                 child:
//                                                     CircularProgressIndicator(
//                                                   color: Colors.white,
//                                                   strokeWidth: 2,
//                                                 ),
//                                               )
//                                             else ...[
//                                               Text_Widget(
//                                                 text: "Search",
//                                                 fontSize: 14,
//                                                 fontweight: wt500,
//                                                 color: Colors.white,
//                                               ),
//                                               sizedBoxWT5,
//                                               Icon(
//                                                 Icons.search,
//                                                 color: whiteFFFF,
//                                                 size: 18,
//                                               ),
//                                             ]
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                   sizedBoxHT20,
//                   Consumer<CashierProvider>(builder: (context, provider, _) {
//                     return Container(
//                       height: 58,
//                       width: width / 3,
//                       decoration: BoxDecoration(
//                         color: blue8ED0,
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(
//                             text: "Credit Amount",
//                             fontSize: 14,
//                             fontweight: wt400,
//                             color: Colors.white,
//                           ),
//                           Text_Widget(
//                             text:
//                                 "${NumberFormat('#,##0.00').format(provider.selectedSalesmanCredit)} AED",
//                             fontSize: 20,
//                             fontweight: wt600,
//                             color: Colors.white,
//                           ),
//                         ],
//                       ),
//                     );
//                   }),
//                   sizedBoxHT12,
//                   Text_Widget(
//                     text: "Credit Payment",
//                     fontSize: 20,
//                     fontweight: FontWeight.w500,
//                   ),
//                   sizedBoxHT12,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Consumer<CashierProvider>(
//                           builder: (context, provider, _) {
//                         return Container(
//                           padding: EdgeInsets.symmetric(
//                               horizontal: 13, vertical: 10),
//                           height: 100,
//                           width: width / 6.2,
//                           decoration: BoxDecoration(
//                             color: whiteF4F4,
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text_Widget(
//                                 text: "Receiving Amount",
//                                 fontSize: 14,
//                                 fontweight: wt500,
//                                 color: grey5454,
//                               ),
//                               TextField(
//                                 controller: provider.recivedAmountController,
//                                 style: GoogleFonts.poppins(
//                                   color: Colors.black,
//                                   fontSize: 20,
//                                   fontWeight: wt600,
//                                 ),
//                                 onChanged: (value) {
//                                   provider.calculatePendingAmount();
//                                 },
//                                 decoration: InputDecoration(
//                                   border: InputBorder.none,
//                                   hintText: "Enter amount",
//                                   hintStyle: GoogleFonts.poppins(
//                                     color: grey5454,
//                                     fontSize: 13,
//                                     fontWeight: wt600,
//                                   ),
//                                   suffixText: "AED",
//                                   suffixStyle: GoogleFonts.poppins(
//                                     color: grey5454,
//                                     fontSize: 13,
//                                     fontWeight: wt600,
//                                   ),
//                                 ),
//                                 keyboardType: TextInputType.number,
//                               ),
//                             ],
//                           ),
//                         );
//                       }),
//                       Consumer<CashierProvider>(
//                           builder: (context, provider, _) {
//                         return Container(
//                           padding: EdgeInsets.symmetric(
//                               horizontal: 13, vertical: 10),
//                           height: 74,
//                           width: width / 6.2,
//                           decoration: BoxDecoration(
//                             color: whiteF4F4,
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text_Widget(
//                                 text: "Pending Amount",
//                                 fontSize: 14,
//                                 fontweight: wt500,
//                                 color: grey5454,
//                               ),
//                               RichText(
//                                 text: TextSpan(
//                                   text: "${provider.pendingAmount}",
//                                   // "${(provider.selectedSalesmanCredit - (double.tryParse(provider.recivedAmountController.text) ?? 0.0)).toStringAsFixed(2)}",
//                                   style: GoogleFonts.poppins(
//                                     color: Colors.black,
//                                     fontSize: 20,
//                                     fontWeight: wt600,
//                                   ),
//                                   children: <TextSpan>[
//                                     TextSpan(
//                                       text: " AED",
//                                       style: GoogleFonts.poppins(
//                                         color: grey5454,
//                                         fontSize: 13,
//                                         fontWeight: wt600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       }),
//                     ],
//                   ),
//                   sizedBoxHT20,
//                   Consumer<CashierProvider>(builder: (context, provider, _) {
//                     return Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Expanded(
//                           child: SecondaryButton_Widget(
//                             text: 'Cancel',
//                             onPressed: () {
//                               Navigator.pop(context);
//                             },
//                             height: 45,
//                             width: width / 3.1,
//                           ),
//                         ),
//                         SizedBox(width: 10),
//                         Expanded(
//                           child: PrimaryButton_Widget(
//                             text: 'Submit',
//                             onPressed: () {
//                               provider.addCreditsettlementReport();
//                               provider.getCreditSettlementReport(regionId);
//                               // Handle submission logic here (e.g., save receiving amount)
//                               Navigator.pop(context);
//                             },
//                             height: 45,
//                             width: width / 3.1,
//                           ),
//                         ),
//                       ],
//                     );
//                   }),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

class CreditSettlementScreen extends StatelessWidget {
  CreditSettlementScreen({
    super.key,
    this.regionid,
    this.staffId,
    this.route,
    this.staffName,
    this.staffJobRole,
    this.routeList,
    required this.fromWhere,
    this.isSelectedStaff = false,
    this.autoOpenDialog = false,
  });
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT = ScrollController();
  String? staffId;
  String? route;
  String? staffName;
  String? staffJobRole;
  String fromWhere;
  String? routeList;
  final bool isSelectedStaff;
  final bool autoOpenDialog;

  String? regionid;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    if (autoOpenDialog && isSelectedStaff && staffId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final provider = Provider.of<CashierProvider>(context, listen: false);

        await provider.loadStaffCreditInfo(staffId ?? '');
        // await provider.calculateSalesmanCreditsForSelectedStaff(staffId ?? '',);

        if (context.mounted) {
          showStaffCreditSettlementDialog(
              context, staffId!, staffName!, route ?? "", staffJobRole ?? "");
        }
      });
    }

    // Add initState equivalent
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (!context.read<CashierProvider>().isLoadingSettlements) {
    //     context
    //         .read<CashierProvider>()
    //         .getCreditSettlementReport(regionid ?? '');
    //   }
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.read<CashierProvider>().isLoadingSettlements) {
        if (isSelectedStaff && staffId != null) {
          context
              .read<CashierProvider>()
              .getSelectedStaffCreditSettlementReport(
                staffId ?? '',
              );
        } else {
          context
              .read<CashierProvider>()
              .getCreditSettlementReport(regionid ?? '');
        }
      }
    });

    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.keyboard_arrow_left_sharp)),
        title: Text(
          "Credit Settlement",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 18,
            color: black1111,
          ),
        ),
        toolbarHeight: 75,
        actions: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: PrimaryButton_Widget(
                  text: "New Settlement",
                  // onPressed: () {
                  //   showShiftLocationDialog(context, regionid!);
                  // },
                  // onPressed: () {
                  //   if (isSelectedStaff && staffId != null) {
                  //     final provider = Provider.of<CashierProvider>(context, listen: false);
                  //     provider.loadStaffCreditInfo(staffId??'').then((_) {
                  //       provider.calculateSalesmanCreditsForSelectedStaff(staffId??'');
                  //       showStaffCreditSettlementDialog(context, staffId!);
                  //
                  //     });
                  //   } else {
                  //     showShiftLocationDialog(context, regionid!);
                  //   }
                  // },
                  onPressed: () async {
                    if (isSelectedStaff && staffId != null) {
                      final provider =
                          Provider.of<CashierProvider>(context, listen: false);

                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                      );

                      await provider.loadStaffCreditInfo(staffId ?? '');
                      // await provider.calculateSalesmanCreditsForSelectedStaff(staffId ?? '',);

                      Navigator.pop(context);
                      if (context.mounted) {
                        showStaffCreditSettlementDialog(context, staffId!,
                            staffName!, route ?? "", staffJobRole ?? "");
                      }
                    } else {
                      searchStaffCreditSettleDialog(context, regionid!);
                    }
                  },
                ),
              ),
              PrimaryButton_Widget(
                text: "Credit Sheet",
                onPressed: () {
                  callNext(
                      CreditSheet(
                        regionId: regionid ?? '',
                        from: '',
                      ),
                      context);
                },
              ),
              const SizedBox(width: 12),
            ],
          )
        ],
      ),
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              height: 92,
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(15)),
              child: Consumer<CashierProvider>(
                builder: (context58, provider, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Search TextField
                      fromWhere == "HOME"
                          ? Container(
                              height: 40,
                              width: width / 6,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: TextField(
                                controller: provider.creditSearchController,
                                onChanged: (_) => provider.filterSettlements(),
                                decoration: InputDecoration(
                                  hintText: "Search by Name, Route or ID",
                                  hintStyle:
                                      TextStyle(color: grey9B9B, fontSize: 14),
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),
                                  prefixIcon:
                                      Icon(Icons.search, color: grey9B9B),
                                ),
                              ),
                            )
                          : Text_Widget(
                              text: staffName!,
                              fontSize: 16,
                              fontweight: FontWeight.w600,
                            ),
                      // Date Range Picker
                      Row(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                                side: BorderSide(color: grey9B9B),
                              ),
                            ),
                            // onPressed: () async {
                            //   PickerDateRange? pickedRange;

                            //   await showDialog(
                            //     barrierDismissible: false,
                            //     context: context,
                            //     builder: (context) {
                            //       return StatefulBuilder(
                            //         builder: (context, setState) {
                            //           return AlertDialog(
                            //             title: const Text("Select Date Range"),
                            //             content: SizedBox(
                            //               width: 300,
                            //               height: 350,
                            //               child: SfDateRangePicker(
                            //                 headerStyle:
                            //                     DateRangePickerHeaderStyle(
                            //                   textStyle: GoogleFonts.poppins(
                            //                       fontWeight: FontWeight.w500),
                            //                 ),
                            //                 monthCellStyle:
                            //                     DateRangePickerMonthCellStyle(
                            //                   blackoutDateTextStyle:
                            //                       GoogleFonts.poppins(
                            //                           fontWeight:
                            //                               FontWeight.w500),
                            //                   disabledDatesTextStyle:
                            //                       GoogleFonts.poppins(
                            //                           fontWeight:
                            //                               FontWeight.w500),
                            //                   leadingDatesTextStyle:
                            //                       GoogleFonts.poppins(
                            //                           fontWeight:
                            //                               FontWeight.w500),
                            //                   textStyle: GoogleFonts.poppins(
                            //                       fontWeight: FontWeight.w500),
                            //                   weekendTextStyle:
                            //                       GoogleFonts.poppins(
                            //                           fontWeight:
                            //                               FontWeight.w500),
                            //                   todayTextStyle:
                            //                       GoogleFonts.poppins(
                            //                           fontWeight:
                            //                               FontWeight.w500),
                            //                   trailingDatesTextStyle:
                            //                       GoogleFonts.poppins(
                            //                           fontWeight:
                            //                               FontWeight.w500),
                            //                   specialDatesTextStyle:
                            //                       GoogleFonts.poppins(
                            //                           fontWeight:
                            //                               FontWeight.w500),
                            //                 ),

                            //                 rangeSelectionColor:
                            //                     blue3F9D.withOpacity(0.1),
                            //                 todayHighlightColor: blue3F9D,
                            //                 selectionColor: blue3F9D,
                            //                 startRangeSelectionColor: blue3F9D,
                            //                 endRangeSelectionColor: blue3F9D,
                            //                 rangeTextStyle: GoogleFonts.poppins(
                            //                     // color: Colors.white,
                            //                     fontWeight: FontWeight.w500),
                            //                 // backgroundColor: blue3F9D.withOpacity(0.1),
                            //                 selectionMode:
                            //                     DateRangePickerSelectionMode
                            //                         .range,
                            //                 initialSelectedRange: provider
                            //                                 .filterStartDate !=
                            //                             null &&
                            //                         provider.filterEndDate !=
                            //                             null
                            //                     ? PickerDateRange(
                            //                         provider.filterStartDate!,
                            //                         provider.filterEndDate!,
                            //                       )
                            //                     : null,
                            //                 minDate: DateTime(2020),
                            //                 maxDate: DateTime.now(),
                            //                 onSelectionChanged:
                            //                     (DateRangePickerSelectionChangedArgs
                            //                         args) {
                            //                   setState(() {
                            //                     pickedRange = args.value;
                            //                   });
                            //                 },
                            //               ),
                            //             ),
                            //             actions: [
                            //               TextButton(
                            //                 onPressed: () =>
                            //                     Navigator.pop(context),
                            //                 child: Text(
                            //                   "Cancel",
                            //                   style: GoogleFonts.poppins(
                            //                       color: blue3F9D),
                            //                 ),
                            //               ),
                            //               ElevatedButton(
                            //                 onPressed: (pickedRange != null &&
                            //                         pickedRange!.startDate !=
                            //                             null &&
                            //                         pickedRange!.endDate !=
                            //                             null)
                            //                     ? () {
                            //                         if (pickedRange != null) {
                            //                           provider.setDateFilter(
                            //                               pickedRange!
                            //                                   .startDate!,
                            //                               pickedRange!.endDate);
                            //                         }

                            //                         provider.notifyListeners();
                            //                         Navigator.pop(context);
                            //                       }
                            //                     : null, // Disable button
                            //                 child: Text(
                            //                   "OK",
                            //                   style: GoogleFonts.poppins(
                            //                       color: blue3F9D),
                            //                 ),
                            //               ),
                            //             ],
                            //           );
                            //         },
                            //       );
                            //     },
                            //   );

                            //   // // Show a custom dialog with constrained size
                            //   // DateTimeRange? dateRange =
                            //   //     await showDialog<DateTimeRange>(
                            //   //   context: context,
                            //   //   builder: (BuildContext context) {
                            //   //     return Dialog(
                            //   //       shape: RoundedRectangleBorder(
                            //   //         borderRadius: BorderRadius.circular(15),
                            //   //       ),
                            //   //       child: Container(
                            //   //         width: 600, // Set desired width
                            //   //         height: 600, // Set desired height
                            //   //         child: Column(
                            //   //           children: [
                            //   //             Expanded(
                            //   //               child: DateRangePickerDialog(
                            //   //                 firstDate: DateTime(2020),
                            //   //                 lastDate: DateTime.now(),
                            //   //                 initialDateRange: provider
                            //   //                                 .filterStartDate !=
                            //   //                             null &&
                            //   //                         provider.filterEndDate !=
                            //   //                             null
                            //   //                     ? DateTimeRange(
                            //   //                         start: provider
                            //   //                             .filterStartDate!,
                            //   //                         end: provider
                            //   //                             .filterEndDate!,
                            //   //                       )
                            //   //                     : null,
                            //   //               ),
                            //   //             ),
                            //   //           ],
                            //   //         ),
                            //   //       ),
                            //   //     );
                            //   //   },
                            //   // );
                            // },

                            onPressed: () async {
                              PickerDateRange? pickedRange;

                              final startController = TextEditingController(
                                text: provider.filterStartDate != null
                                    ? "${provider.filterStartDate!.day.toString().padLeft(2, '0')}/${provider.filterStartDate!.month.toString().padLeft(2, '0')}/${provider.filterStartDate!.year}"
                                    : "",
                              );
                              final endController = TextEditingController(
                                text: provider.filterEndDate != null
                                    ? "${provider.filterEndDate!.day.toString().padLeft(2, '0')}/${provider.filterEndDate!.month.toString().padLeft(2, '0')}/${provider.filterEndDate!.year}"
                                    : "",
                              );

                              await showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (context) {
                                  bool isManual = false;
                                  String? startError;
                                  String? endError;

                                  DateTime? parseDate(String text) {
                                    try {
                                      final parts = text.trim().split('/');
                                      if (parts.length != 3) return null;
                                      final day = int.parse(parts[0]);
                                      final month = int.parse(parts[1]);
                                      final year = int.parse(parts[2]);
                                      if (month < 1 || month > 12) return null;
                                      if (day < 1 || day > 31) return null;
                                      if (year < 2000 || year > 2100)
                                        return null;
                                      return DateTime(year, month, day);
                                    } catch (_) {
                                      return null;
                                    }
                                  }

                                  return StatefulBuilder(
                                    builder: (context, setState) {
                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        title: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              isManual
                                                  ? "Enter Dates"
                                                  : "Select Date Range",
                                              style: GoogleFonts.poppins(
                                                  fontSize: 16),
                                            ),
                                            IconButton(
                                              icon: Icon(
                                                isManual
                                                    ? Icons.calendar_month
                                                    : Icons.edit,
                                                color: blue3F9D,
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  isManual = !isManual;
                                                  startError = null;
                                                  endError = null;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                        content: SizedBox(
                                          width: 320,
                                          height: 300,
                                          child: isManual
                                              ? Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    const SizedBox(height: 20),

                                                    // From Date
                                                    TextField(
                                                      controller:
                                                          startController,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                        LengthLimitingTextInputFormatter(
                                                            8),
                                                        DateInputFormatter(),
                                                      ],
                                                      decoration:
                                                          InputDecoration(
                                                        labelText:
                                                            "From Date (DD/MM/YYYY)",
                                                        labelStyle: GoogleFonts
                                                            .poppins(),
                                                        hintText: "01/01/2025",
                                                        errorText: startError,
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                          borderSide:
                                                              BorderSide(
                                                                  color:
                                                                      blue3F9D),
                                                        ),
                                                      ),
                                                      onChanged: (_) {
                                                        setState(() =>
                                                            startError = null);
                                                      },
                                                    ),

                                                    const SizedBox(height: 20),

                                                    // To Date
                                                    TextField(
                                                      controller: endController,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                        LengthLimitingTextInputFormatter(
                                                            8),
                                                        DateInputFormatter(),
                                                      ],
                                                      decoration:
                                                          InputDecoration(
                                                        labelText:
                                                            "To Date (DD/MM/YYYY)",
                                                        labelStyle: GoogleFonts
                                                            .poppins(),
                                                        hintText: "30/01/2025",
                                                        errorText: endError,
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                          borderSide:
                                                              BorderSide(
                                                                  color:
                                                                      blue3F9D),
                                                        ),
                                                      ),
                                                      onChanged: (_) {
                                                        setState(() =>
                                                            endError = null);
                                                      },
                                                    ),
                                                  ],
                                                )
                                              : SfDateRangePicker(
                                                  headerStyle:
                                                      DateRangePickerHeaderStyle(
                                                    textStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  monthCellStyle:
                                                      DateRangePickerMonthCellStyle(
                                                    blackoutDateTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                    disabledDatesTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                    leadingDatesTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                    textStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                    weekendTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                    todayTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                    trailingDatesTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                    specialDatesTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  rangeSelectionColor:
                                                      blue3F9D.withOpacity(0.1),
                                                  todayHighlightColor: blue3F9D,
                                                  selectionColor: blue3F9D,
                                                  startRangeSelectionColor:
                                                      blue3F9D,
                                                  endRangeSelectionColor:
                                                      blue3F9D,
                                                  rangeTextStyle:
                                                      GoogleFonts.poppins(
                                                          fontWeight:
                                                              FontWeight.w500),
                                                  selectionMode:
                                                      DateRangePickerSelectionMode
                                                          .range,
                                                  initialSelectedRange:
                                                      provider.filterStartDate !=
                                                                  null &&
                                                              provider.filterEndDate !=
                                                                  null
                                                          ? PickerDateRange(
                                                              provider
                                                                  .filterStartDate!,
                                                              provider
                                                                  .filterEndDate!,
                                                            )
                                                          : null,
                                                  minDate: DateTime(2020),
                                                  maxDate: DateTime.now(),
                                                  onSelectionChanged:
                                                      (DateRangePickerSelectionChangedArgs
                                                          args) {
                                                    setState(() {
                                                      pickedRange = args.value;
                                                    });
                                                  },
                                                ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: Text(
                                              "Cancel",
                                              style: GoogleFonts.poppins(
                                                  color: blue3F9D),
                                            ),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              if (isManual) {
                                                // Manual validation
                                                final start = parseDate(
                                                    startController.text);
                                                final end = parseDate(
                                                    endController.text);
                                                bool hasError = false;

                                                if (start == null) {
                                                  setState(() => startError =
                                                      "Invalid date (DD/MM/YYYY)");
                                                  hasError = true;
                                                }
                                                if (end == null) {
                                                  setState(() => endError =
                                                      "Invalid date (DD/MM/YYYY)");
                                                  hasError = true;
                                                }
                                                if (!hasError &&
                                                    end!.isBefore(start!)) {
                                                  setState(() => endError =
                                                      "End date must be after start date");
                                                  hasError = true;
                                                }
                                                if (!hasError &&
                                                    start!.isAfter(
                                                        DateTime.now())) {
                                                  setState(() => startError =
                                                      "Start date cannot be future date");
                                                  hasError = true;
                                                }
                                                if (hasError) return;

                                                provider.setDateFilter(
                                                    start!, end);
                                                provider.notifyListeners();
                                                Navigator.pop(context);
                                              } else {
                                                // Picker validation
                                                if (pickedRange == null ||
                                                    pickedRange!.startDate ==
                                                        null ||
                                                    pickedRange!.endDate ==
                                                        null) return;

                                                provider.setDateFilter(
                                                    pickedRange!.startDate!,
                                                    pickedRange!.endDate);
                                                provider.notifyListeners();
                                                Navigator.pop(context);
                                              }
                                            },
                                            child: Text(
                                              "OK",
                                              style: GoogleFonts.poppins(
                                                  color: blue3F9D),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: Row(
                                children: [
                                  Icon(Icons.calendar_today,
                                      color: grey5454, size: 18),
                                  SizedBox(width: 8),
                                  Text(
                                    provider.filterStartDate != null
                                        ? "${DateFormat('dd/MM/yyyy').format(provider.filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(provider.filterEndDate!)}"
                                        : "Select Date Range",
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          // if (provider.filterStartDate != null ||
                          //     provider.creditSearchController.text.isNotEmpty)
                          IconButton(
                            onPressed: () => provider.clearFilters(),
                            icon: Icon(Icons.refresh, color: Colors.blue),
                            tooltip: "Clear Filters",
                          ),
                        ],
                      ),
                      Center(
                        child: InkWell(
                          onTap: () {
                            provider.downloadFilteredSettlementsAsPDF();
                          },
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Center(
                                child: Image.asset(
                              "assets/images/vscode-icons_file-type-pdf2.png",
                              scale: 4,
                            )),
                          ),
                        ),
                      ),
                      Center(
                        child: InkWell(
                          onTap: () {
                            provider.downloadFilteredSettlementsAsExcel();
                          },
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Center(
                                child: Image.asset(
                              "assets/images/vscode-icons_file-type-excel.png",
                              scale: 4,
                            )),
                          ),
                        ),
                      ),
                      // Existing Total Cards
                      Container(
                        height: 60,
                        width: width / 7.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(4)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Total Credit Amount (AED)",
                              fontSize: 10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: NumberFormat("#,##0.00")
                                  .format(provider.totalCreditAmount),
                              fontSize: 14,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 60,
                        width: width / 7.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(4)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Amount Paid (AED)",
                              fontSize: 10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: NumberFormat("#,##0.00")
                                  .format(provider.totalReceivedAmount),
                              fontSize: 14,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 60,
                        width: width / 7.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(4)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Total Credit Balance",
                              fontSize: 10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: NumberFormat("#,##0.00")
                                  .format(provider.totalPendingAmount),
                              fontSize: 14,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
            SizedBox(
              height: 25,
            ),
            Flexible(
              fit: FlexFit.tight,
              child: Column(
                children: [
                  Flexible(
                    fit: FlexFit.tight,
                    child:
                        Consumer<MainProvider>(builder: (context, val, child) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: tableblue,
                                  borderRadius: BorderRadius.circular(8)),
                              height: 54,
                              // width: width,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    width: width / 18,
                                    child: Text(
                                      "Sl No",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(left: 18),
                                    width: width / 9,
                                    child: Text(
                                      "Date",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 10,
                                    child: Text(
                                      "Time",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 7,
                                    child: Text(
                                      "Cashier",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                        style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12),
                                        "Route"),
                                  ),
                                  SizedBox(
                                    width: width / 7,
                                    child: Text(
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                        "Salesman"),
                                  ),
                                  SizedBox(
                                    width: width / 7,
                                    child: Text(
                                      "Credit Amount",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                      "Amount Paid",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                      "Excess Amount",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 8,
                                    child: Text(
                                      "Credit Balance",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Scrollbar(
                                    controller: verticalScrollCT,
                                    scrollbarOrientation:
                                        ScrollbarOrientation.right,
                                    thumbVisibility: true,
                                    thickness: 8,
                                    child: SingleChildScrollView(
                                      controller: verticalScrollCT,
                                      physics: const BouncingScrollPhysics(),
                                      padding: const EdgeInsets.only(left: 8),
                                      scrollDirection: Axis.vertical,
                                      child: child,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Flexible(
                              fit: FlexFit.tight,
                              child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Consumer<CashierProvider>(
                                    builder: (context, provider, _) {
                                      if (provider.isLoadingSettlements) {
                                        return Center(
                                            child: CircularProgressIndicator(
                                          color: blue3F9D,
                                        ));
                                      }

                                      if (provider
                                          .filteredSettlements.isEmpty) {
                                        return Center(
                                          child: Text(
                                            "No settlements found",
                                            style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        );
                                      }

                                      return Table(
                                        columnWidths: {
                                          0: FixedColumnWidth(width / 18),
                                          1: FixedColumnWidth(width / 9),
                                          2: FixedColumnWidth(width / 10),
                                          3: FixedColumnWidth(width / 7),
                                          4: FixedColumnWidth(width / 9),
                                          5: FixedColumnWidth(width / 7),
                                          6: FixedColumnWidth(width / 7),
                                          7: FixedColumnWidth(width / 9),
                                          8: FixedColumnWidth(width / 8),
                                          9: FixedColumnWidth(width / 8),
                                        },
                                        children: provider.paginatedSettlements
                                            .asMap()
                                            .map((index, settlement) {
                                              final actualIndex =
                                                  ((provider.currentPage - 1) *
                                                          provider
                                                              .itemsPerPage) +
                                                      index +
                                                      1;
                                              bool isEven = index.isEven;
                                              return MapEntry(
                                                index,
                                                TableRow(
                                                  decoration: BoxDecoration(
                                                    color: isEven
                                                        ? Colors.white
                                                        : whiteF4F4,
                                                  ),
                                                  children: [
                                                    TableCell(
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        height: height / 15,
                                                        child: Text(
                                                          "$actualIndex",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 18),
                                                        child: Text(
                                                          DateFormat(
                                                                  'dd/MM/yyyy')
                                                              .format(settlement
                                                                  .settlementDate),
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          DateFormat('hh:mm a')
                                                              .format(settlement
                                                                  .settlementDate),
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          settlement
                                                              .addedByName,
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          settlement
                                                              .salesmanRoute,
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          settlement
                                                              .salesmanName,
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "${settlement.totalCredit.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "${settlement.receivedAmount.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "${(settlement.excessAmount ?? 0.0).toStringAsFixed(2)} AED",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "${settlement.pendingAmount.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            })
                                            .values
                                            .toList(),
                                      );
                                    },
                                  )),
                            ),
                            Consumer<CashierProvider>(
                                builder: (context, provider, child) {
                              return PaginationWidget(
                                currentPage: provider.currentPage,
                                totalPages: provider.totalPages,
                                onPageChanged: (page) => provider.setPage(page),
                              );
                            }),
                          ],
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // void showShiftLocationDialog(BuildContext context, String regionId) {
  //   var height = MediaQuery.of(context).size.height;
  //   var width = MediaQuery.of(context).size.width;
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Dialog(
  //         insetPadding: EdgeInsets.symmetric(horizontal: 15),
  //         backgroundColor: whiteF7F7,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20),
  //         ),
  //         child: Container(
  //           width: width / 2.8,
  //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  //           decoration: BoxDecoration(
  //             color: whiteF7F7,
  //             borderRadius: BorderRadius.circular(20.0),
  //           ),
  //           child: SingleChildScrollView(
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.start,
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Consumer<CashierProvider>(
  //                   builder: (context, provider, _) {
  //                     return Stack(
  //                       children: [
  //                         Container(
  //                           padding: EdgeInsets.symmetric(
  //                               horizontal: 16, vertical: 10),
  //                           height: 80,
  //                           width: width / 3,
  //                           decoration: BoxDecoration(
  //                             borderRadius: BorderRadius.circular(18),
  //                             color: greyEBEB,
  //                           ),
  //                           child: Column(
  //                             children: [
  //                               Row(
  //                                 children: [
  //                                   Expanded(
  //                                     child: TextField(
  //                                       controller: provider.searchController,
  //                                       onChanged: (value) {},
  //                                       decoration: InputDecoration(
  //                                         border: InputBorder.none,
  //                                         hintText:
  //                                         "Search by Name, ID, or Phone",
  //                                         hintStyle: GoogleFonts.poppins(
  //                                           fontWeight: FontWeight.w400,
  //                                           fontSize: 12,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                   SizedBox(width: 30),
  //                                   InkWell(
  //                                     onTap: () {
  //                                       // provider.selectedSalesmanCredit =0.0;
  //                                       provider.fetchSalesExecutives(
  //                                         regionId,provider.searchController.text,);
  //                                       print(regionId);
  //                                     },
  //                                     child: Container(
  //                                       width: 100,
  //                                       height: 40,
  //                                       decoration: BoxDecoration(
  //                                         color: blue3F9D,
  //                                         borderRadius:
  //                                         BorderRadius.circular(28),
  //                                       ),
  //                                       child: Row(
  //                                         mainAxisAlignment:
  //                                         MainAxisAlignment.center,
  //                                         children: [
  //                                           if (provider.isLoadingSalesmen)
  //                                             SizedBox(
  //                                               width: 20,
  //                                               height: 20,
  //                                               child:
  //                                               CircularProgressIndicator(
  //                                                 color: Colors.white,
  //                                                 strokeWidth: 2,
  //                                               ),
  //                                             )
  //                                           else ...[
  //                                             Text_Widget(
  //                                               text: "Search",
  //                                               fontSize: 14,
  //                                               fontweight: wt500,
  //                                               color: Colors.white,
  //                                             ),
  //                                             sizedBoxWT5,
  //                                             Icon(
  //                                               Icons.search,
  //                                               color: whiteFFFF,
  //                                               size: 18,
  //                                             ),
  //                                           ]
  //                                         ],
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ],
  //                     );
  //                   },
  //                 ),
  //                 sizedBoxHT20,
  //                 Consumer<CashierProvider>(builder: (context, provider, _) {
  //                   return Container(
  //                     height: 58,
  //                     width: width / 3,
  //                     decoration: BoxDecoration(
  //                       color: blue8ED0,
  //                       borderRadius: BorderRadius.circular(9),
  //                     ),
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.center,
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children: [
  //                         Text_Widget(
  //                           text: "Credit Amount",
  //                           fontSize: 14,
  //                           fontweight: wt400,
  //                           color: Colors.white,
  //                         ),
  //                         Text_Widget(
  //                           text:
  //                           "${NumberFormat('#,##0.00').format(provider.selectedSalesmanCredit)} AED",
  //                           fontSize: 20,
  //                           fontweight: wt600,
  //                           color: Colors.white,
  //                         ),
  //                       ],
  //                     ),
  //                   );
  //                 }),
  //                 sizedBoxHT12,
  //                 Text_Widget(
  //                   text: "Credit Payment",
  //                   fontSize: 20,
  //                   fontweight: FontWeight.w500,
  //                 ),
  //                 sizedBoxHT12,
  //                 Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     Consumer<CashierProvider>(
  //                         builder: (context, provider, _) {
  //                           return Container(
  //                             padding: EdgeInsets.symmetric(
  //                                 horizontal: 13, vertical: 10),
  //                             height: 100,
  //                             width: width / 6.2,
  //                             decoration: BoxDecoration(
  //                               color: whiteF4F4,
  //                               borderRadius: BorderRadius.circular(10),
  //                             ),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               mainAxisAlignment: MainAxisAlignment.center,
  //                               children: [
  //                                 Text_Widget(
  //                                   text: "Receiving Amount",
  //                                   fontSize: 14,
  //                                   fontweight: wt500,
  //                                   color: grey5454,
  //                                 ),
  //                                 TextField(
  //                                   controller: provider.recivedAmountController,
  //                                   style: GoogleFonts.poppins(
  //                                     color: Colors.black,
  //                                     fontSize: 20,
  //                                     fontWeight: wt600,
  //                                   ),
  //                                   onChanged: (value) {
  //                                     provider.calculatePendingAmount();
  //                                   },
  //                                   decoration: InputDecoration(
  //                                     border: InputBorder.none,
  //                                     hintText: "Enter amount",
  //                                     hintStyle: GoogleFonts.poppins(
  //                                       color: grey5454,
  //                                       fontSize: 13,
  //                                       fontWeight: wt600,
  //                                     ),
  //                                     suffixText: "AED",
  //                                     suffixStyle: GoogleFonts.poppins(
  //                                       color: grey5454,
  //                                       fontSize: 13,
  //                                       fontWeight: wt600,
  //                                     ),
  //                                   ),
  //                                   keyboardType: TextInputType.number,
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }),
  //                     Consumer<CashierProvider>(
  //                         builder: (context, provider, _) {
  //                           return Container(
  //                             padding: EdgeInsets.symmetric(
  //                                 horizontal: 13, vertical: 10),
  //                             height: 74,
  //                             width: width / 6.2,
  //                             decoration: BoxDecoration(
  //                               color: whiteF4F4,
  //                               borderRadius: BorderRadius.circular(10),
  //                             ),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               mainAxisAlignment: MainAxisAlignment.center,
  //                               children: [
  //                                 Text_Widget(
  //                                   text: "Pending Amount",
  //                                   fontSize: 14,
  //                                   fontweight: wt500,
  //                                   color: grey5454,
  //                                 ),
  //                                 RichText(
  //                                   text: TextSpan(
  //                                     text: "${provider.pendingAmount}",
  //                                     // "${(provider.selectedSalesmanCredit - (double.tryParse(provider.recivedAmountController.text) ?? 0.0)).toStringAsFixed(2)}",
  //                                     style: GoogleFonts.poppins(
  //                                       color: Colors.black,
  //                                       fontSize: 20,
  //                                       fontWeight: wt600,
  //                                     ),
  //                                     children: <TextSpan>[
  //                                       TextSpan(
  //                                         text: " AED",
  //                                         style: GoogleFonts.poppins(
  //                                           color: grey5454,
  //                                           fontSize: 13,
  //                                           fontWeight: wt600,
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }),
  //                   ],
  //                 ),
  //                 sizedBoxHT20,
  //                 Consumer<CashierProvider>(builder: (context, provider, _) {
  //                   return Row(
  //                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                     children: [
  //                       Expanded(
  //                         child: SecondaryButton_Widget(
  //                           text: 'Cancel',
  //                           onPressed: () {
  //                             Navigator.pop(context);
  //                           },
  //                           height: 45,
  //                           width: width / 3.1,
  //                         ),
  //                       ),
  //                       SizedBox(width: 10),
  //                       Expanded(
  //                         child: PrimaryButton_Widget(
  //                           text: 'Submit',
  //                           onPressed: () {
  //                             // Added validation logic
  //                             if (provider.searchController.text.trim().isEmpty) {
  //                               ScaffoldMessenger.of(context).showSnackBar(
  //                                 SnackBar(
  //                                   content: Text('Search field is required'),
  //                                   backgroundColor: Colors.red,
  //                                   duration: Duration(seconds: 3),
  //                                 ),
  //                               );
  //                               return;
  //                             }
  //
  //                             if (provider.recivedAmountController.text.trim().isEmpty) {
  //                               ScaffoldMessenger.of(context).showSnackBar(
  //                                 SnackBar(
  //                                   content: Text('Received amount is required'),
  //                                   backgroundColor: Colors.red,
  //                                   duration: Duration(seconds: 3),
  //                                 ),
  //                               );
  //                               return;
  //                             }
  //
  //                             double receivedAmount = double.tryParse(provider.recivedAmountController.text.trim()) ?? 0.0;
  //                             if (receivedAmount > provider.selectedSalesmanCredit) {
  //                               ScaffoldMessenger.of(context).showSnackBar(
  //                                 SnackBar(
  //                                   content: Text('Received amount cannot exceed the credit amount'),
  //                                   backgroundColor: Colors.red,
  //                                   duration: Duration(seconds: 3),
  //                                 ),
  //                               );
  //                               return;
  //                             }
  //
  //                             provider.addCreditsettlementReport();
  //                             provider.getCreditSettlementReport(regionId);
  //                             provider.searchController.clear();
  //                             Navigator.pop(context);
  //                           },
  //                           height: 45,
  //                           width: width / 3.1,
  //                         ),
  //                       ),
  //                     ],
  //                   );
  //                 }),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  void searchStaffCreditSettleDialog(BuildContext context, String regionId) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: width / 2.8,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: whiteF7F7,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<CashierProvider>(
                    builder: (context, provider, _) {
                      return Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            height: 80,
                            width: width / 3,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: greyEBEB,
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Autocomplete<Map<String, dynamic>>(
                                        optionsBuilder: (TextEditingValue
                                            textEditingValue) {
                                          if (textEditingValue.text.isEmpty) {
                                            return provider.salesmanList;
                                          }
                                          return provider.salesmanList.where(
                                            (salesman) => salesman['name']
                                                .toString()
                                                .toLowerCase()
                                                .contains(textEditingValue.text
                                                    .toLowerCase()),
                                          );
                                        },
                                        displayStringForOption:
                                            (Map<String, dynamic> option) =>
                                                option['name'],
                                        fieldViewBuilder: (BuildContext context,
                                            TextEditingController
                                                textEditingController,
                                            FocusNode focusNode,
                                            VoidCallback onFieldSubmitted) {
                                          provider.searchController =
                                              textEditingController;
                                          return TextField(
                                            controller: textEditingController,
                                            focusNode: focusNode,
                                            onChanged: (value) {
                                              provider.fetchSalesExecutives(
                                                  regionId, value);
                                            },
                                            decoration: InputDecoration(
                                              border: InputBorder.none,
                                              hintText:
                                                  "Search by Name, ID, or Phone",
                                              hintStyle: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 12,
                                              ),
                                            ),
                                          );
                                        },
                                        optionsViewBuilder:
                                            (BuildContext context,
                                                AutocompleteOnSelected<
                                                        Map<String, dynamic>>
                                                    onSelected,
                                                Iterable<Map<String, dynamic>>
                                                    options) {
                                          return Align(
                                            alignment: Alignment.topLeft,
                                            child: Material(
                                              elevation: 4.0,
                                              child: Container(
                                                width: width / 3 - 32,
                                                constraints: BoxConstraints(
                                                    maxHeight: 200),
                                                child: ListView.builder(
                                                  padding: EdgeInsets.zero,
                                                  shrinkWrap: true,
                                                  itemCount: options.length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    final option = options
                                                        .elementAt(index);
                                                    return ListTile(
                                                      title: Text(
                                                        option['name'],
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                      subtitle: Text(
                                                        'ID: ${option['id']} | Route: ${option['route']}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: 12,
                                                          color: grey5454,
                                                        ),
                                                      ),
                                                      onTap: () {
                                                        print(
                                                            "ddddddddddddddddddddddddddddd " +
                                                                option['id']);
                                                        print(
                                                            "dddddddddddddddddddddd route " +
                                                                option[
                                                                    'route']);
                                                        print(
                                                            "dddddddddddddddddddddd jobRole" +
                                                                option[
                                                                    'jobRole']);
                                                        onSelected(option);
                                                        provider.selectedSalesmanId =
                                                            option['id'];
                                                        provider.selectedStaffJobRole =
                                                            option['jobRole'];
                                                        provider
                                                            .calculateSalesmanCredits(
                                                                option['id'],
                                                                option['route'],
                                                                option[
                                                                    'jobRole'],
                                                                regionid ?? "");
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                        onSelected:
                                            (Map<String, dynamic> selection) {
                                          // Update selected salesman
                                          provider.selectedSalesmanId =
                                              selection['id'];
                                          provider.selectedStaffJobRole =
                                              selection['jobRole'];
                                          provider.calculateSalesmanCredits(
                                              selection['id'],
                                              selection['route'],
                                              selection['jobRole'],
                                              regionid ?? "");
                                        },
                                      ),
                                    ),
                                    SizedBox(width: 30),
                                    InkWell(
                                      onTap: () {
                                        provider.fetchSalesExecutives(
                                          regionId,
                                          provider.searchController.text,
                                        );
                                        print(regionId);
                                      },
                                      child: Container(
                                        width: 100,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: blue3F9D,
                                          borderRadius:
                                              BorderRadius.circular(28),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            if (provider.isLoadingSalesmen)
                                              SizedBox(
                                                width: 20,
                                                height: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                  color: Colors.white,
                                                  strokeWidth: 2,
                                                ),
                                              )
                                            else ...[
                                              Text_Widget(
                                                text: "Search",
                                                fontSize: 14,
                                                fontweight: wt500,
                                                color: Colors.white,
                                              ),
                                              sizedBoxWT5,
                                              Icon(
                                                Icons.search,
                                                color: whiteFFFF,
                                                size: 18,
                                              ),
                                            ]
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  sizedBoxHT20,
                  Consumer<CashierProvider>(builder: (context, provider, _) {
                    return Container(
                      height: 58,
                      width: width / 3,
                      decoration: BoxDecoration(
                        color: blue8ED0,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Credit Amount",
                            fontSize: 14,
                            fontweight: wt400,
                            color: Colors.white,
                          ),
                          Text_Widget(
                            text:
                                "${NumberFormat('#,##0.00').format(provider.selectedSalesmanCredit)} AED",
                            fontSize: 20,
                            fontweight: wt600,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    );
                  }),
                  sizedBoxHT12,
                  const Text_Widget(
                    text: "Credit Payment ",
                    fontSize: 20,
                    fontweight: FontWeight.w500,
                  ),
                  sizedBoxHT12,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer<CashierProvider>(
                          builder: (context59, provider, _) {
                        return Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 13, vertical: 8),
                          // height: 74,
                          width: width / 6.2,
                          decoration: BoxDecoration(
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Received Amount",
                                fontSize: 14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                              TextField(
                                controller: provider.recivedAmountController,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: wt600,
                                ),
                                // onChanged: (value) {
                                //   provider.calculatePendingAmount();
                                // },
                                onChanged: (value) {
                                  if (value.trim().isEmpty) {
                                    provider.pendingAmount = 0.0;
                                    provider.notifyListeners();
                                  } else {
                                    provider.calculatePendingAmount();
                                  }
                                },
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Enter amount",
                                  hintStyle: GoogleFonts.poppins(
                                    color: grey5454,
                                    fontSize: 13,
                                    fontWeight: wt600,
                                  ),
                                  suffixText: "AED",
                                  suffixStyle: GoogleFonts.poppins(
                                    color: grey5454,
                                    fontSize: 13,
                                    fontWeight: wt600,
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                              ),
                            ],
                          ),
                        );
                      }),
                      Consumer<CashierProvider>(
                          builder: (context, provider, _) {
                        return Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 13, vertical: 10),
                          height: 74,
                          width: width / 6.2,
                          decoration: BoxDecoration(
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Pending Amount",
                                fontSize: 14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                              RichText(
                                text: TextSpan(
                                  text:
                                      "${provider.pendingAmount.toStringAsFixed(2)}",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: wt600,
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: " AED",
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontSize: 13,
                                        fontWeight: wt600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                  sizedBoxHT20,
                  Consumer<CashierProvider>(builder: (context, provider, _) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              provider.searchController.clear();
                              provider.recivedAmountController.clear();
                              provider.selectedSalesmanCredit = 0.0;
                              provider.pendingAmount = 0;
                              // provider.selectedSalesmanId = null;
                              Navigator.pop(context);
                            },
                            height: 45,
                            width: width / 3.1,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: 'Submit',
                            onPressed: () {
                              if (provider.searchController.text
                                  .trim()
                                  .isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Search field is required'),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                                return;
                              }

                              if (provider.recivedAmountController.text
                                  .trim()
                                  .isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text('Received amount is required'),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                                return;
                              }

                              double receivedAmount = double.tryParse(provider
                                      .recivedAmountController.text
                                      .trim()) ??
                                  0.0;
                              if (receivedAmount >
                                  provider.selectedSalesmanCredit) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Received amount cannot exceed the credit amount'),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                                return;
                              }

                              provider.addCreditsettlementReport(
                                  provider.selectedStaffJobRole);
                              provider.getCreditSettlementReport(regionId);
                              provider.searchController.clear();
                              Navigator.pop(context);
                            },
                            height: 45,
                            width: width / 3.1,
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // void showStaffCreditSettlementDialog(BuildContext context, String staffId) {
  //   var height = MediaQuery.of(context).size.height;
  //   var width = MediaQuery.of(context).size.width;
  //
  //   // Get the provider first to set the staffId
  //   final provider = Provider.of<CashierProvider>(context, listen: false);
  //   provider.selectedSalesmanId = staffId;
  //   provider.calculateSalesmanCredits();
  //
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Dialog(
  //         insetPadding: EdgeInsets.symmetric(horizontal: 15),
  //         backgroundColor: whiteF7F7,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20),
  //         ),
  //         child: Container(
  //           width: width / 2.8,
  //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  //           decoration: BoxDecoration(
  //             color: whiteF7F7,
  //             borderRadius: BorderRadius.circular(20.0),
  //           ),
  //           child: SingleChildScrollView(
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.start,
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 // Credit amount display
  //                 Consumer<CashierProvider>(builder: (context, provider, _) {
  //                   return Container(
  //                     height: 58,
  //                     width: width / 3,
  //                     decoration: BoxDecoration(
  //                       color: blue8ED0,
  //                       borderRadius: BorderRadius.circular(9),
  //                     ),
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.center,
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children: [
  //                         Text_Widget(
  //                           text: "Credit Amount",
  //                           fontSize: 14,
  //                           fontweight: wt400,
  //                           color: Colors.white,
  //                         ),
  //                         Text_Widget(
  //                           text: "${NumberFormat('#,##0.00').format(provider.selectedSalesmanCredit)} AED",
  //                           fontSize: 20,
  //                           fontweight: wt600,
  //                           color: Colors.white,
  //                         ),
  //                       ],
  //                     ),
  //                   );
  //                 }),
  //                 sizedBoxHT12,
  //                 Text_Widget(
  //                   text: "Credit Payment",
  //                   fontSize: 20,
  //                   fontweight: FontWeight.w500,
  //                 ),
  //                 sizedBoxHT12,
  //                 Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     Consumer<CashierProvider>(
  //                         builder: (context, provider, _) {
  //                           return Container(
  //                             padding: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
  //                             height: 100,
  //                             width: width / 6.2,
  //                             decoration: BoxDecoration(
  //                               color: whiteF4F4,
  //                               borderRadius: BorderRadius.circular(10),
  //                             ),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               mainAxisAlignment: MainAxisAlignment.center,
  //                               children: [
  //                                 Text_Widget(
  //                                   text: "Received Amount",
  //                                   fontSize: 14,
  //                                   fontweight: wt500,
  //                                   color: grey5454,
  //                                 ),
  //                                 TextField(
  //                                   controller: provider.recivedAmountController,
  //                                   style: GoogleFonts.poppins(
  //                                     color: Colors.black,
  //                                     fontSize: 20,
  //                                     fontWeight: wt600,
  //                                   ),
  //                                   onChanged: (value) {
  //                                     provider.calculatePendingAmount();
  //                                   },
  //                                   decoration: InputDecoration(
  //                                     border: InputBorder.none,
  //                                     hintText: "Enter amount",
  //                                     hintStyle: GoogleFonts.poppins(
  //                                       color: grey5454,
  //                                       fontSize: 13,
  //                                       fontWeight: wt600,
  //                                     ),
  //                                     suffixText: "AED",
  //                                     suffixStyle: GoogleFonts.poppins(
  //                                       color: grey5454,
  //                                       fontSize: 13,
  //                                       fontWeight: wt600,
  //                                     ),
  //                                   ),
  //                                   keyboardType: TextInputType.number,
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }
  //                     ),
  //                     Consumer<CashierProvider>(
  //                         builder: (context, provider, _) {
  //                           return Container(
  //                             padding: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
  //                             height: 74,
  //                             width: width / 6.2,
  //                             decoration: BoxDecoration(
  //                               color: whiteF4F4,
  //                               borderRadius: BorderRadius.circular(10),
  //                             ),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               mainAxisAlignment: MainAxisAlignment.center,
  //                               children: [
  //                                 Text_Widget(
  //                                   text: "Pending Amount",
  //                                   fontSize: 14,
  //                                   fontweight: wt500,
  //                                   color: grey5454,
  //                                 ),
  //                                 RichText(
  //                                   text: TextSpan(
  //                                     text: "${provider.pendingAmount}",
  //                                     style: GoogleFonts.poppins(
  //                                       color: Colors.black,
  //                                       fontSize: 20,
  //                                       fontWeight: wt600,
  //                                     ),
  //                                     children: <TextSpan>[
  //                                       TextSpan(
  //                                         text: " AED",
  //                                         style: GoogleFonts.poppins(
  //                                           color: grey5454,
  //                                           fontSize: 13,
  //                                           fontWeight: wt600,
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }
  //                     ),
  //                   ],
  //                 ),
  //                 sizedBoxHT20,
  //                 Consumer<CashierProvider>(
  //                     builder: (context, provider, _) {
  //                       return Row(
  //                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                         children: [
  //                           Expanded(
  //                             child: SecondaryButton_Widget(
  //                               text: 'Cancel',
  //                               onPressed: () {
  //                                 provider.recivedAmountController.clear();
  //                                 provider.selectedSalesmanCredit = 0.0;
  //                                 provider.pendingAmount = 0;
  //                                 Navigator.pop(context);
  //                               },
  //                               height: 45,
  //                               width: width / 3.1,
  //                             ),
  //                           ),
  //                           SizedBox(width: 10),
  //                           Expanded(
  //                             child: PrimaryButton_Widget(
  //                               text: 'Submit',
  //                               onPressed: ()async {
  //                                 if (provider.recivedAmountController.text.trim().isEmpty) {
  //                                   ScaffoldMessenger.of(context).showSnackBar(
  //                                     SnackBar(
  //                                       content: Text('Received amount is required'),
  //                                       backgroundColor: Colors.red,
  //                                       duration: Duration(seconds: 3),
  //                                     ),
  //                                   );
  //                                   return;
  //                                 }
  //
  //                                 double receivedAmount = double.tryParse(
  //                                     provider.recivedAmountController.text.trim()
  //                                 ) ?? 0.0;
  //
  //                                 if (receivedAmount > provider.selectedSalesmanCredit) {
  //                                   ScaffoldMessenger.of(context).showSnackBar(
  //                                     SnackBar(
  //                                       content: Text('Received amount cannot exceed the credit amount'),
  //                                       backgroundColor: Colors.red,
  //                                       duration: Duration(seconds: 3),
  //                                     ),
  //                                   );
  //                                   return;
  //                                 }
  //
  //                                 provider.addCreditsettlementReportForSe(routeList??'no route',staffName??'no name');
  //                                await provider.getSelectedStaffCreditSettlementReport(staffId?? '',);
  //
  //                                 Navigator.pop(context);
  //                               },
  //                               height: 45,
  //                               width: width / 3.1,
  //                             ),
  //                           ),
  //                         ],
  //                       );
  //                     }
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  void showStaffCreditSettlementDialog(BuildContext context, String staffId,
      String staffName, String staffRoute, String jobRole) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final provider = Provider.of<CashierProvider>(context, listen: false);
    provider.selectedSalesmanId = staffId;
    // provider.calculateSalesmanCredits(staffId,staffRoute,jobRole,regionid??"");

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: width / 2.8,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: whiteF7F7,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    height: 45,
                    width: width / 3,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: greyEBEB,
                    ),
                    child: Text(
                      staffName,
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: wt600,
                      ),
                    ),
                  ),
                  // Credit amount display
                  Consumer<CashierProvider>(builder: (context, provider, _) {
                    return Container(
                      height: 58,
                      width: width / 3,
                      decoration: BoxDecoration(
                        color: blue8ED0,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Credit Amount",
                            fontSize: 14,
                            fontweight: wt400,
                            color: Colors.white,
                          ),
                          Text_Widget(
                            text:
                                "${NumberFormat('#,##0.00').format(provider.selectedSalesmanCredit)} AED",
                            fontSize: 20,
                            fontweight: wt600,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    );
                  }),
                  sizedBoxHT12,
                  const Text_Widget(
                    text: "Credit Payment",
                    fontSize: 20,
                    fontweight: FontWeight.w500,
                  ),
                  sizedBoxHT12,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer<CashierProvider>(
                          builder: (context, provider, _) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 13, vertical: 8),
                          // height: 100,
                          width: width / 6.2,
                          decoration: BoxDecoration(
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Received Amount",
                                fontSize: 14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                              TextField(
                                controller: provider.recivedAmountController,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: wt600,
                                ),
                                onChanged: (value) {
                                  if (value.trim().isEmpty) {
                                    provider.pendingAmount =
                                        0.0; // Set pendingAmount to 0.0 if empty
                                    provider
                                        .notifyListeners(); // Notify UI to update
                                  } else {
                                    provider
                                        .calculatePendingAmount(); // Call existing method for non-empty input
                                  }
                                },
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Enter amount",
                                  hintStyle: GoogleFonts.poppins(
                                    color: grey5454,
                                    fontSize: 13,
                                    fontWeight: wt600,
                                  ),
                                  suffixText: "AED",
                                  suffixStyle: GoogleFonts.poppins(
                                    color: grey5454,
                                    fontSize: 13,
                                    fontWeight: wt600,
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                              ),
                            ],
                          ),
                        );
                      }),
                      Consumer<CashierProvider>(
                          builder: (context, provider, _) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 13, vertical: 10),
                          height: 74,
                          width: width / 6.2,
                          decoration: BoxDecoration(
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Pending Amount",
                                fontSize: 14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                              RichText(
                                text: TextSpan(
                                  text:
                                      "${provider.pendingAmount.toStringAsFixed(2)}",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: wt600,
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: " AED",
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontSize: 13,
                                        fontWeight: wt600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                  sizedBoxHT20,
                  Consumer<CashierProvider>(builder: (context, provider, _) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              provider.recivedAmountController.clear();
                              provider.selectedSalesmanCredit = 0.0;
                              provider.pendingAmount = 0;
                              Navigator.pop(context);
                            },
                            height: 45,
                            width: width / 3.1,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: 'Submit',
                            onPressed: () async {
                              if (provider.recivedAmountController.text
                                  .trim()
                                  .isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text('Received amount is required'),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                                return;
                              }

                              double receivedAmount = double.tryParse(provider
                                      .recivedAmountController.text
                                      .trim()) ??
                                  0.0;

                              if (receivedAmount >
                                  provider.selectedSalesmanCredit) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'Received amount cannot exceed the credit amount'),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                                return;
                              }

                              // Show loading indicator
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (BuildContext ctx) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                },
                              );

                              try {
                                // First add the settlement report
                                await provider.addCreditsettlementReportForSe(
                                    routeList ?? 'no route',
                                    staffName ?? 'no name',
                                    staffJobRole ?? "");

                                // Then fetch the updated data to refresh the UI
                                await provider
                                    .getSelectedStaffCreditSettlementReport(
                                        staffId ?? '');

                                // Close loading dialog
                                Navigator.of(context).pop();

                                // Close the settlement dialog
                                Navigator.of(context).pop();

                                // Show success message
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Credit Settlement added successfully'),
                                    backgroundColor: Colors.green,
                                    duration: Duration(seconds: 3),
                                  ),
                                );

                                // Force refresh the parent screen
                                if (context.mounted) {
                                  Provider.of<CashierProvider>(context,
                                          listen: false)
                                      .notifyListeners();
                                }
                              } catch (e) {
                                // Close loading dialog
                                Navigator.of(context).pop();

                                // Show error message
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Error: ${e.toString()}'),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                              }
                            },
                            height: 45,
                            width: width / 3.1,
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class CreditSheet extends StatefulWidget {
  final String regionId;
  final String from;
  const CreditSheet({super.key, required this.regionId, required this.from});

  @override
  State<CreditSheet> createState() => _CreditSheetState();
}

class _CreditSheetState extends State<CreditSheet> {
  DateTime? fromDate;
  DateTime? toDate;

  @override
  void initState() {
    super.initState();
    fromDate = null;
    toDate = null;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    if (widget.regionId.isNotEmpty && mounted) {
      await context.read<CashierProvider>().fetchCreditSheetData(
            widget.regionId,
            fromDate,
            toDate,
          );
    }
  }

  Future<void> _selectDateRange(BuildContext context) async {
    PickerDateRange? pickedRange;

    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                "Select Date Range",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                ),
              ),
              content: SizedBox(
                width: 300,
                height: 350,
                child: SfDateRangePicker(
                  headerStyle: DateRangePickerHeaderStyle(
                    textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  monthCellStyle: DateRangePickerMonthCellStyle(
                    blackoutDateTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    disabledDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    leadingDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    weekendTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    todayTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    trailingDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    specialDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  rangeSelectionColor: blue3F9D.withOpacity(0.1),
                  todayHighlightColor: blue3F9D,
                  selectionColor: blue3F9D,
                  startRangeSelectionColor: blue3F9D,
                  endRangeSelectionColor: blue3F9D,
                  rangeTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  selectionMode: DateRangePickerSelectionMode.range,
                  initialSelectedRange: fromDate != null && toDate != null
                      ? PickerDateRange(fromDate!, toDate!)
                      : null,
                  minDate: DateTime(2020),
                  maxDate: DateTime.now(),
                  onSelectionChanged:
                      (DateRangePickerSelectionChangedArgs args) {
                    setDialogState(() {
                      pickedRange = args.value;
                    });
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(
                    "Cancel",
                    style: GoogleFonts.poppins(color: blue3F9D),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue3F9D,
                  ),
                  onPressed: (pickedRange != null &&
                          pickedRange!.startDate != null &&
                          pickedRange!.endDate != null)
                      ? () {
                          if (pickedRange != null) {
                            final selectedStart = pickedRange!.startDate!;
                            final selectedEnd =
                                pickedRange!.endDate ?? pickedRange!.startDate!;

                            Navigator.pop(dialogContext);

                            setState(() {
                              fromDate = selectedStart;
                              toDate = selectedEnd;
                            });

                            _loadData();
                          }
                        }
                      : null,
                  child: Text(
                    "OK",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HeadCashierDashboardScreenProvider>(
        builder: (context22, value, child) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFF,
          leading: InkWell(
            onTap: () {
              widget.from == "hc" ? value.backcredit() : back(context);
            },
            child: const Icon(Icons.keyboard_arrow_left_sharp),
          ),
          title: Text(
            "Credit Sheet",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: black1111,
            ),
          ),
          toolbarHeight: 75,
          actions: [
            Consumer<CashierProvider>(builder: (context, provider, _) {
              return GestureDetector(
                onTap: provider.isDownloadingPdf
                    ? null
                    : () {
                        context
                            .read<CashierProvider>()
                            .downloadCreditSheetAsPDF(
                                context, fromDate, toDate);
                      },
                child: provider.isDownloadingPdf
                    ? CircularProgressIndicator(
                        color: Colors.blue,
                      )
                    : Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              offset: Offset(0, 4),
                              blurRadius: 8,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                            child: Image.asset(
                          "assets/images/vscode-icons_file-type-pdf2.png",
                          scale: 4,
                        )),
                      ),
              );
            }),
            const SizedBox(width: 25),
            Consumer<CashierProvider>(builder: (context, provider, child) {
              return GestureDetector(
                onTap: context.watch<CashierProvider>().isDownloadingExcel
                    ? null
                    : () {
                        context
                            .read<CashierProvider>()
                            .downloadCreditSheetAsExcel(
                                context, fromDate, toDate);
                      },
                child: provider.isDownloadingExcel
                    ? CircularProgressIndicator(
                        color: Colors.blue,
                      )
                    : Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              offset: Offset(0, 4),
                              blurRadius: 8,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                            child: Image.asset(
                          "assets/images/vscode-icons_file-type-excel.png",
                          scale: 4,
                        )),
                      ),
              );
            }),
            SizedBox(width: 25),
            // Date Range Picker Button
            InkWell(
              onTap: () => _selectDateRange(context),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[400]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.date_range, size: 18, color: black1111),
                    const SizedBox(width: 8),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fromDate != null && toDate != null
                              ? '${DateFormat('dd/MM/yy').format(fromDate!)} - ${DateFormat('dd/MM/yy').format(toDate!)}'
                              : 'Overall History',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Refresh Button
            IconButton(
              icon: const Icon(Icons.refresh, color: black1111),
              onPressed: () async {
                setState(() {
                  fromDate = null;
                  toDate = null;
                });
                await _loadData();
              },
              tooltip: 'Refresh',
            ),
            const SizedBox(width: 12),
          ],
        ),
        backgroundColor: whiteF4F4,
        body: Consumer<CashierProvider>(
          builder: (context, provider, child) {
            if (provider.isLoadingCreditSheet &&
                provider.creditSheetList.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(
                      'Loading credit sheet...',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              );
            }

            if (provider.creditSheetList.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No credit data available',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (fromDate != null && toDate != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'from ${DateFormat('dd/MM/yyyy').format(fromDate!)} to ${DateFormat('dd/MM/yyyy').format(toDate!)}',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: _loadData,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 2),
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          // Header Row
                          Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom:
                                    BorderSide(color: Colors.black, width: 2),
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildHeaderCell('SL\nNO', flex: 1),
                                _buildHeaderCell('ROUTE', flex: 2),
                                _buildHeaderCell('NAME', flex: 5),
                                _buildHeaderCell('AMOUNT', flex: 3),
                              ],
                            ),
                          ),

                          // Data Rows
                          Expanded(
                            child: ListView.builder(
                              itemCount: provider.creditSheetList.length,
                              itemBuilder: (context, index) {
                                final item = provider.creditSheetList[index];
                                return Container(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors.black,
                                        width: index ==
                                                provider.creditSheetList
                                                        .length -
                                                    1
                                            ? 2
                                            : 1,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      _buildDataCell(
                                        (index + 1).toString(),
                                        flex: 1,
                                        isNumber: true,
                                      ),
                                      _buildDataCell(
                                        item.routes,
                                        flex: 2,
                                        isNumber: true,
                                      ),
                                      _buildDataCell(
                                        item.staffName.toUpperCase(),
                                        flex: 5,
                                        isName: true,
                                      ),
                                      _buildDataCell(
                                        item.amount > 0
                                            ? 'AED                ${item.amount.toStringAsFixed(2)}'
                                            : 'AED                         -',
                                        flex: 3,
                                        isAmount: true,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          // Total Row
                          Container(
                            decoration: const BoxDecoration(
                              color: Color(0xFFD9E7F3), // Light blue
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 8,
                                  child: Center(
                                    child: Text(
                                      'Total',
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Text(
                                      'AED     ${provider.getTotalCreditAmount().toStringAsFixed(2)}',
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Loading overlay
                  if (provider.isLoadingCreditSheet &&
                      provider.creditSheetList.isNotEmpty)
                    Container(
                      color: Colors.black.withOpacity(0.3),
                      child: const Center(
                        child: Card(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircularProgressIndicator(),
                                SizedBox(height: 12),
                                Text('Refreshing...'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildHeaderCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: const BoxDecoration(
          border: Border(
            right: BorderSide(color: Colors.black, width: 1),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildDataCell(
    String text, {
    int flex = 1,
    bool isNumber = false,
    bool isName = false,
    bool isAmount = false,
  }) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: const BoxDecoration(
          border: Border(
            right: BorderSide(color: Colors.black, width: 1),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: Colors.black,
            fontWeight: isName ? FontWeight.w600 : FontWeight.w400,
            fontStyle: isName ? FontStyle.italic : FontStyle.normal,
          ),
          textAlign: isNumber ? TextAlign.center : TextAlign.left,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const PaginationWidget({
    Key? key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (totalPages <= 1) {
      return SizedBox();
    }

    List<int> pageNumbers = [];
    pageNumbers.add(1);

    for (int i = currentPage - 1; i <= currentPage + 1; i++) {
      if (i > 1 && i < totalPages) {
        pageNumbers.add(i);
      }
    }

    if (totalPages > 1) {
      pageNumbers.add(totalPages);
    }
    pageNumbers = pageNumbers.toSet().toList()..sort();

    List<Widget> paginationItems = [];

    paginationItems.add(
      IconButton(
        icon: Icon(Icons.chevron_left),
        onPressed:
            currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
        color: currentPage > 1 ? blue3F9D : grey9B9B,
      ),
    );

    int? lastPage;
    for (int pageNum in pageNumbers) {
      if (lastPage != null && pageNum > lastPage + 1) {
        paginationItems.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text('...', style: TextStyle(color: grey5454)),
          ),
        );
      }

      paginationItems.add(
        InkWell(
          onTap: () => onPageChanged(pageNum),
          child: Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            // decoration: BoxDecoration(
            //   color: pageNum == currentPage ? blue3F9D : Colors.transparent,
            //   borderRadius: BorderRadius.circular(4),
            // ),
            child: Text(
              pageNum.toString(),
              style: TextStyle(
                color: pageNum == currentPage ? Colors.red : grey5454,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      );

      lastPage = pageNum;
    }

    // Next button
    paginationItems.add(
      IconButton(
        icon: Icon(
          Icons.chevron_right,
          color: Colors.black.withOpacity(0.23),
        ),
        onPressed: currentPage < totalPages
            ? () => onPageChanged(currentPage + 1)
            : null,
        // color: currentPage < totalPages ? blue3F9D : grey9B9B,
      ),
    );

    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: paginationItems,
      ),
    );
  }
}
