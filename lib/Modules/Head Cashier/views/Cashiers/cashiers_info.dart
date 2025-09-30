import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../Controllers/HeadCashierMainProvider.dart';

// class CashiersDetailsScreen extends StatelessWidget {
//   StaffDetailsClass? staff;
//   CashiersDetailsScreen({super.key,required this.staff});
//   final GlobalKey _dropdownKey = GlobalKey();
//
//   List<String> names = ["Total Routes", "Completed", "Pending Routes"];
//   List<String> count = ["60", "62", "2"];
//   List<String> gridcount = [
//     "Total Sales Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//     "Total Recieved Amount",
//   ];
//   List<String> gridname = [
//     "13,360 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//     "10,460 AED",
//   ];
//   List<String> headimage = [
//     "",
//     "",
//     "assets/images/cash Icon.png",
//     "assets/images/credit-card-svgrepo-com (1) 1.png",
//     // "assets/images/mobile_off_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
//     // "assets/images/smartphone_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
//     // "assets/images/credit_card_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
//     "assets/images/credit red.png",
//     "assets/images/credit green.png",
//     "assets/images/company-enterprise-icon 1.png",
//     // "assets/finantialManager/maintenancecharge.png",
//     // "assets/images/lsicon_coupon-outline.png",
//   ];
//
//   List<String> headname = [
//     "",
//     "",
//     "Sales By Cash",
//     // "Sales By Credit",
//     // "Sales By Offline Coupon",
//     // "Sales By Online Coupon",
//     "Sales By Card",
//     "Bottle Loss",
//     // "Company Adjustment",
//     "Corporate Customers",
//     // "Maintenance Charge",
//     // "Coupon Book Sale",
//   ];
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
//     final value = Provider.of<HeadCashierMainProvider>(context, listen: false);
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
//       child: SingleChildScrollView(
//         child: Container(
//           decoration: BoxDecoration(
//             color: whiteFFFF,
//             boxShadow: [
//               BoxShadow(
//                 offset: const Offset(0, 100),
//                 blurRadius: 100,
//                 spreadRadius: -100,
//                 color: Colors.black.withOpacity(0.1),
//               ),
//               BoxShadow(
//                 offset: const Offset(0, 400),
//                 blurRadius: 400,
//                 spreadRadius: -200,
//                 color: Colors.black.withOpacity(0.2),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               const SizedBox(
//                 height: 20,
//               ),
//               Row(
//                 children: [
//                   InkWell(
//                       onTap: () {
//                         provider.backToPreviousHeadCashierTabSubScreen();
//                         value.clearDropdownData();
//                       },
//                       child: const Icon(
//                         Icons.arrow_back_ios_new,
//                         color: grey4F4F,
//                         size: 18,
//                       )),
//                   SizedBox(
//                     width: width / 21,
//                   ),
//                   Container(
//
//                     decoration:
//                         BoxDecoration(borderRadius: BorderRadius.circular(10)),
//                     child: staff?.staffImage != null && staff!.staffImage.isNotEmpty
//                         ? Image.network(
//                       "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff?.staffImage}",
//                       width: 50,
//                       height: 50,
//                       fit: BoxFit.cover,
//                       errorBuilder: (context, error, stackTrace) {
//                         return Image.asset(
//                           "assets/person.png",
//                           width: 50,
//                           height: 50,
//                           fit: BoxFit.cover,
//                         );
//                       },
//                       loadingBuilder: (context, child, loadingProgress) {
//                         if (loadingProgress == null) return child;
//                         return Center(
//                           child: CircularProgressIndicator(
//                             value: loadingProgress.expectedTotalBytes != null
//                                 ? loadingProgress.cumulativeBytesLoaded /
//                                 loadingProgress.expectedTotalBytes!
//                                 : null,
//                           ),
//                         );
//                       },
//                     )
//                         : Image.asset(
//                       "assets/person.png",
//                       width: 50,
//                       height: 50,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   sizedBoxWT8,
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: staff?.staffName ?? 'No Name',
//                         fontSize: 14,
//                         fontweight: FontWeight.w500,
//                         color: Colors.black,
//                       ),
//                       sizedBoxHT5,
//                       Text_Widget(
//                         text: "EMP ID :${staff?.staffEmployeeId ?? 'No EMP ID'}",
//                         fontSize: 10,
//                         fontweight: FontWeight.w400,
//                         color: grey5454,
//                       )
//                     ],
//                   ),
//                   SizedBox(
//                     width: width / 24,
//                   ),
//
//                   // First dropdown
//                   Expanded(
//                     child: InkWell(
//                       onTap: () {
//                         showMenu(
//                           context: context,
//                           position: RelativeRect.fromLTRB(
//                             width / 2,
//                             height / 8,
//                             width / 2,
//                             0,
//                           ),
//                           items: [
//                             const PopupMenuItem<String>(
//                               value: "Executive",
//                               child: Text(
//                                 "Executive",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                             const PopupMenuItem<String>(
//                               value: "Salesman",
//                               child: Text(
//                                 "Salesman",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                             const PopupMenuItem<String>(
//                               value: "Driver",
//                               child: Text(
//                                 "Driver",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ).then((String? selectedValue) async {
//                           if (selectedValue != null) {
//                             value.setSearchMode(selectedValue, null);
//                             value.setHasSearched(true);
//
//                             value.setLoadingState(true);
//                             await value.getStaff(staff!.staffId, selectedValue);
//                             value.setLoadingState(false);
//
//                             if (value.staffList.isEmpty) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text("No Staff"),
//                                   duration: Duration(seconds: 2),
//                                 ),
//                               );
//                             }
//                           }
//                         });
//                       },
//                       child: Container(
//                         width: width / 6.2,
//                         height: height / 17,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: const Color(0xFF9B9B9B)),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(30),
//                           ),
//                           child: Row(
//                             children: [
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: Text(
//                                   value.hasSearched
//                                       ? (value.isSearchingExecutive
//                                       ? "Executive"
//                                       : (value.isSearchingDriver ? "Driver" : "Salesman"))
//                                       : "Select type",
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: width / 125,
//                                   ),
//                                 ),
//                               ),
//                               Icon(
//                                 Icons.arrow_drop_down,
//                                 color: const Color(0xFF9B9B9B),
//                                 size: width / 70,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 10),
//
//                   // Second Dropdown
//                   Expanded(
//                     child: Theme(
//                       data: Theme.of(context).copyWith(
//                         canvasColor: Colors.white,
//                         shadowColor: Colors.transparent,
//                         highlightColor: Colors.white,
//                         hoverColor: Colors.white,
//                         focusColor: Colors.white,
//                       ),
//                       child: Container(
//                         height: height / 17,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: const Color(0xFF9B9B9B)),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(30),
//                           ),
//                           child: DropdownButtonHideUnderline(
//                             child: DropdownButton<String>(
//                               padding: EdgeInsets.zero,
//                               isExpanded: true,
//                               icon: Icon(
//                                 Icons.arrow_drop_down,
//                                 color: value.hasSearched
//                                     ? const Color(0xFF9B9B9B)
//                                     : Colors.grey.shade300,
//                                 size: width / 70,
//                               ),
//                               hint: Text(
//                                 value.selectedStaffName?.isNotEmpty == true
//                                     ? value.selectedStaffName!
//                                     : "Select Staff...",
//                                 style: TextStyle(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: width / 125,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                               value: value.selectedStaffName?.isNotEmpty == true ? value.selectedStaffName : null,
//                               onChanged: value.hasSearched && value.staffList.isNotEmpty
//                                   ? (newValue) {
//                                 final selectedStaff = value.staffList.firstWhere(
//                                       (item) => item.staffName == newValue,
//                                 );
//
//                                 if (selectedStaff != null) {
//                                   value.setSelectedStaff(selectedStaff.staffName, selectedStaff.staffId);
//                                   final from = value.isSearchingExecutive
//                                       ? "Executive"
//                                       : (value.isSearchingDriver ? "Driver" : "Salesman");
//
//                                   if (context.findAncestorWidgetOfExactType<Consumer<CashierProvider>>() != null) {
//                                     final cashierPro = Provider.of<CashierProvider>(context, listen: false);
//                                     List<dynamic> routeNumber = selectedStaff.staffRoute.isNotEmpty
//                                         ? selectedStaff.staffRoute
//                                         : [];
//                                     cashierPro.setSearchStaffDetailsForHeadCashier(
//                                         selectedStaff.staffName, from, routeNumber, selectedStaff.creditLimit);
//                                   }
//
//                                   value.setSelectedStaffAndCashier(selectedStaff.staffId, staff!.staffId);
//                                   value.getCashierSettlementData(selectedStaff.staffId, staff!.staffId, from);
//                                 }
//                               }
//                                   : null,
//                               dropdownColor: Colors.white,
//                               selectedItemBuilder: (BuildContext context) {
//                                 return value.staffList.map<Widget>((staffItem) {
//                                   return Container(
//                                     alignment: Alignment.centerLeft,
//                                     padding: const EdgeInsets.only(left: 0),
//                                     child: Text(
//                                       staffItem.staffName,
//                                       style: const TextStyle(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   );
//                                 }).toList();
//                               },
//                               items: value.hasSearched && value.staffList.isNotEmpty
//                                   ? value.staffList.map<DropdownMenuItem<String>>((staffItem) {
//                                 return DropdownMenuItem<String>(
//                                   value: staffItem.staffName,
//                                   child: Container(
//                                     color: Colors.white,
//                                     child: Text(
//                                       staffItem.staffName,
//                                       style: const TextStyle(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                 );
//                               }).toList()
//                                   : [],
//                               style: const TextStyle(
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.bold,
//                                 backgroundColor: Colors.white,
//                               ),
//                               menuMaxHeight: 200,
//                               alignment: AlignmentDirectional.centerStart,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//
//
//                   SizedBox(
//                     width: width / 98,
//                   ),
//                   // ElevatedButton(
//                   //   style: ElevatedButton.styleFrom(
//                   //     elevation: 0,
//                   //     padding: EdgeInsets.zero,
//                   //     shape: RoundedRectangleBorder(
//                   //       borderRadius: BorderRadius.circular(30),
//                   //     ),
//                   //   ),
//                   //   onPressed: () {},
//                   //   child: Container(
//                   //     width: width / 10.5,
//                   //     height: height / 17,
//                   //     decoration: BoxDecoration(
//                   //       color: blue3F9D,
//                   //       borderRadius: BorderRadius.circular(28),
//                   //       boxShadow: [
//                   //         BoxShadow(
//                   //           color: Colors.black.withOpacity(0.1),
//                   //           blurRadius: 4,
//                   //           offset: const Offset(0, 2),
//                   //         ),
//                   //         BoxShadow(
//                   //           color: Colors.black.withOpacity(0.2),
//                   //           blurRadius: 6,
//                   //           spreadRadius: -0.25,
//                   //           offset: const Offset(0, 4),
//                   //         ),
//                   //       ],
//                   //     ),
//                   //     child: Row(
//                   //       mainAxisAlignment: MainAxisAlignment.center,
//                   //       children: [
//                   //         Text_Widget(
//                   //           text: "Search",
//                   //           fontSize: width / 118,
//                   //           fontweight: wt500,
//                   //           color: Colors.white,
//                   //         ),
//                   //         // sizedBoxWT5,
//                   //         // Icon(
//                   //         //   Icons.search,
//                   //         //   color: whiteFFFF,
//                   //         //   size: width / 50,
//                   //         // ),
//                   //       ],
//                   //     ),
//                   //   ),
//                   // ),
//                   SizedBox(
//                     width: width / 98,
//                   ),
//                   Consumer<HeadCashierMainProvider>(builder: (context, value, child) {
//                     return ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         padding: EdgeInsets.zero,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       onPressed: () {
//                         value.selectCusFromDateForCash(context);
//                       },
//                       child: Container(
//                         width: width / 9.3,
//                         height: height / 17,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Color(0xFF9B9B9B)),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text_Widget(
//                               text: "${value.displayDate} |",
//                               fontSize: width / 118,
//                               fontweight: FontWeight.w500,
//                             ),
//                             SizedBox(width: 8),
//                             Icon(Icons.calendar_month_outlined,
//                                 color: Colors.black, size: width / 70),
//                           ],
//                         ),
//                       ),
//                     );
//                   }),
//                   SizedBox(
//                     width: width / 98,
//                   ),
//
//                   Center(
//                     child: InkWell(
//                       onTap: () {
//                         if (value.selectedStaffName?.isNotEmpty ?? false) {
//                           value.downloadSettlementPDF(context);
//                         } else {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text("Please select a staff member first"),
//                               duration: Duration(seconds: 2),
//                             ),
//                           );
//                         }
//                       },
//                       child: Container(
//                         width: 44,
//                         height: 44,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(8),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               offset: Offset(0, 4),
//                               blurRadius: 8,
//                               spreadRadius: 0,
//                             ),
//                           ],
//                         ),
//                         child: Center(
//                             child: Image.asset(
//                               "assets/images/vscode-icons_file-type-pdf2.png",
//                               scale: 4,
//                             )
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: width / 98,
//                   ),
//                   Center(
//                     child: InkWell(
//                       onTap: () {
//                         if (value.selectedStaffName?.isNotEmpty ?? false) {
//                           value.downloadSettlementExcel(context);
//                         } else {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text("Please select a staff member first"),
//                               duration: Duration(seconds: 2),
//                             ),
//                           );
//                         }
//                       },
//                       child: Container(
//                         width: 44,
//                         height: 44,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(8),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               offset: Offset(0, 4),
//                               blurRadius: 8,
//                               spreadRadius: 0,
//                             ),
//                           ],
//                         ),
//                         child: Center(
//                             child: Image.asset(
//                               "assets/images/vscode-icons_file-type-excel.png",
//                               scale: 4,
//                             )
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//              sizedBoxHT20,
//               // Consumer2<HeadCashierMainProvider,CashierProvider>(
//               //     builder: (context, value,cashierPro,child) {
//               //       bool hasSelectedStaff = value.selectedStaffName?.isNotEmpty ?? false;
//               //       return hasSelectedStaff
//               //           ? GridView.builder(
//               //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               //           // childAspectRatio: 3.5,
//               //           crossAxisSpacing: 14,
//               //           crossAxisCount: 3,
//               //           mainAxisSpacing: 14,
//               //           mainAxisExtent: 140),
//               //       physics: const NeverScrollableScrollPhysics(),
//               //       itemCount: headname.length,
//               //       shrinkWrap: true,
//               //       itemBuilder: (BuildContext context58, int index) {
//               //         return InkWell(
//               //           // onTap: () async {
//               //           //   if (index == 0) {
//               //           //     await cashierPro.fetchTotalProductsFromTotalSales(value.selectedStaffId!);
//               //           //     provider.showHeadCashierTotalSales();
//               //           //   } else if (index == 1) {
//               //           //     DateTime day = value.selectedDateForCashier;
//               //           //     DateTime startDate = DateTime(day.year, day.month, day.day);
//               //           //     DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
//               //           //     await cashierPro.fetchCustomersByCashReceived(value.selectedStaffId!,startDate,endDate);
//               //           //     provider.showHeadCashierTotalReceived();
//               //           //   } else if (index == 2) {
//               //           //     await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'CASH');
//               //           //     provider.showSalesByCashScreenHC();
//               //           //   } else if (index == 3) {
//               //           //     await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'CARD');
//               //           //     provider.showSalesByCardScreenHC();
//               //           //   } else if (index == 4) {
//               //           //     await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'LOST');
//               //           //     provider.showPenaltyScreenHC();
//               //           //     // provider.showOfflineCouponScreenHC();
//               //           //   } else if (index == 5) {
//               //           //     await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'CREDIT');
//               //           //     provider.showCorporateCustomersScreenHC();
//               //           //     // provider.showOnlineCouponScreenHC();
//               //           //   } else if (index == 6) {
//               //           //     provider.showSalesByCardScreenHC();
//               //           //   } else if (index == 7) {
//               //           //
//               //           //   } else if (index == 8) {
//               //           //     provider.showCompanyAdjustmentScreenHC();
//               //           //   } else if (index == 9) {
//               //           //
//               //           //   } else if (index == 10) {
//               //           //     provider.showMaintenanceChargeScreenHC();
//               //           //   } else if (index == 11) {
//               //           //     provider.showCouponBookSaleScreenHC();
//               //           //   }
//               //           //   // gridcount[index]==0?callNext(const TotalSalesAmountForHeadCashiers(), context):null;
//               //           //   // print('dnfdkjdf'+gridcount[index]);
//               //           // },
//               //           onTap: () async {
//               //             if (index == 0) {
//               //               await cashierPro.fetchTotalProductsFromTotalSales(value.selectedStaffId!);
//               //               provider.showHeadCashierTotalSales();
//               //             } else if (index == 1) {
//               //               DateTime day = value.selectedDateForCashier;
//               //               DateTime startDate = DateTime(day.year, day.month, day.day);
//               //               DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
//               //               await cashierPro.fetchCustomersByCashReceived(value.selectedStaffId!, startDate, endDate);
//               //               provider.showHeadCashierTotalReceived();
//               //             } else if (index == 2) {
//               //               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'CASH');
//               //               provider.showSalesByCashScreenHC();
//               //             } else if (index == 3) {
//               //               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'CARD');
//               //               provider.showSalesByCardScreenHC();
//               //             } else if (index == 4) {
//               //               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'LOST');
//               //               provider.showPenaltyScreenHC();
//               //             } else if (index == 5) {
//               //               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'CREDIT');
//               //               provider.showCorporateCustomersScreenHC();
//               //             } else if (index == 6) {
//               //               // This is handled by index 3 now
//               //             } else if (index == 7) {
//               //               // Future implementation
//               //             } else if (index == 8) {
//               //               provider.showCompanyAdjustmentScreenHC();
//               //             } else if (index == 9) {
//               //               // This is handled by index 5 now
//               //             } else if (index == 10) {
//               //               provider.showMaintenanceChargeScreenHC();
//               //             } else if (index == 11) {
//               //               provider.showCouponBookSaleScreenHC();
//               //             }
//               //           },
//               //           child: Container(
//               //               padding: const EdgeInsets.symmetric(
//               //                   horizontal: 8, vertical: 10),
//               //               decoration: BoxDecoration(
//               //                 borderRadius: BorderRadius.circular(18),
//               //                 boxShadow: [
//               //                   BoxShadow(
//               //                     color: Colors.grey.withOpacity(0.2),
//               //                     spreadRadius: 2,
//               //                     blurRadius: 13.5,
//               //                     offset: const Offset(0, 3),
//               //                   ),
//               //                 ],
//               //                 image: const DecorationImage(
//               //                     image: AssetImage(
//               //                       "assets/images/bachgroundmain.png",
//               //                     ),
//               //                     fit: BoxFit.fill),
//               //               ),
//               //               child: index == 0 || index == 1
//               //                   ? Column(
//               //                 mainAxisAlignment: MainAxisAlignment.center,
//               //                 crossAxisAlignment: CrossAxisAlignment.center,
//               //                 children: [
//               //                   Text_Widget(
//               //                       text: index == 0
//               //                           ? "${value.totalSaleAmount} AED"
//               //                           : "${value.cashReceived} AED",
//               //                       fontSize: 32,
//               //                       fontweight: wt800,
//               //                       color: index == 0
//               //                           ? blue3F9D
//               //                           : index == 1
//               //                           ? greenC346
//               //                           : Colors.black),
//               //                   sizedBoxHT8,
//               //                   Text_Widget(
//               //                       text: gridcount[index],
//               //                       fontSize: 12,
//               //                       fontweight: wt500,
//               //                       color: index == 2
//               //                           ? Colors.red
//               //                           : Colors.black),
//               //                 ],
//               //               )
//               //                   : Column(
//               //                       crossAxisAlignment: CrossAxisAlignment.start,
//               //                       children: [
//               //                         Container(
//               //                           padding: EdgeInsets.symmetric(
//               //                               horizontal: 10, vertical: 5),
//               //                           decoration: BoxDecoration(
//               //                             color: whiteEBEB,
//               //                             borderRadius: BorderRadius.circular(20),
//               //                           ),
//               //                           child: Row(
//               //                             mainAxisSize: MainAxisSize.min,
//               //                             children: [
//               //                               Image.asset(
//               //                                 headimage[index],
//               //                                 scale: 3.8,
//               //                               ),
//               //                               SizedBox(width: 5), // Adjust spacing
//               //                               Text_Widget(
//               //                                 text: headname[index],
//               //                                 fontSize: 14,
//               //                                 fontweight: wt600,
//               //                               ),
//               //                             ],
//               //                           ),
//               //                         ),
//               //                         sizedBoxHT28,
//               //                         Row(
//               //                           children: [
//               //                             Column(
//               //                               crossAxisAlignment:
//               //                                   CrossAxisAlignment.start,
//               //                               children: [
//               //                                 Text_Widget(
//               //                                     // text: index == 2 // Sales By Cash
//               //                                     //     ? "${value.salesByCashCount ?? 0}"
//               //                                     //     : index == 3 // Sales By Credit
//               //                                     //     ? "${value.salesByCreditCount ?? 0}"
//               //                                     //     : index == 4 // Sales By Offline Coupon
//               //                                     //     ? "${value.salesByOfflineCouponCount ?? 0}"
//               //                                     //     : index == 5 // Sales By Online Coupon
//               //                                     //     ? "${value.salesByOnlineCouponCount ?? 0}"
//               //                                     //     : index == 6 // Sales By Card
//               //                                     //     ? "${value.salesByCardCount ?? 0}"
//               //                                     //     : index == 7 // Penalty
//               //                                     //     ? "${value.penaltyCount ?? 0}"
//               //                                     //     : index == 8 // Company Adjustment
//               //                                     //     ? "${value.companyAdjustmentCount ?? 0}"
//               //                                     //     : index == 9 // Corporate Customers
//               //                                     //     ? "${value.corporateCustomerCount ?? 0}"
//               //                                     //     : index == 10 // Maintenance Charge
//               //                                     //     ? "${value.maintenanceChargeCount ?? 0}"
//               //                                     //     : index == 11 // Coupon Book Sale
//               //                                     //     ? "${value.couponBookSaleCount ?? 0}"
//               //                                     //     : "0",
//               //                                     text: index == 2 // Sales By Cash
//               //                                         ? "${value.salesByCashCount ?? 0}"
//               //                                         : index == 3 // Sales By Card
//               //                                         ? "${value.salesByCardCount ?? 0}"
//               //                                         : index == 4 // Penalty
//               //                                         ? "${value.penaltyCount ?? 0}"
//               //                                         : index == 5 // Corporate Customers
//               //                                         ? "${value.corporateCustomerCount ?? 0}"
//               //                                         : index == 6 // Sales By Card (duplicate, using correct value)
//               //                                         ? "${value.salesByCardCount ?? 0}"
//               //                                         : index == 7 // Reserved for future use
//               //                                         ? "0"
//               //                                         : index == 8 // Company Adjustment
//               //                                         ? "${value.companyAdjustmentCount ?? 0}"
//               //                                         : index == 9 // Corporate Customers (duplicate, using correct value)
//               //                                         ? "${value.corporateCustomerCount ?? 0}"
//               //                                         : index == 10 // Maintenance Charge
//               //                                         ? "${value.maintenanceChargeCount ?? 0}"
//               //                                         : index == 11 // Coupon Book Sale
//               //                                         ? "${value.couponBookSaleCount ?? 0}"
//               //                                         : "0",
//               //                                     fontSize: 24,
//               //                                     fontweight: wt600,
//               //                                     color: index == 0
//               //                                         ? orange770A
//               //                                         : index == 1
//               //                                         ? blueAFC2
//               //                                         : index == 2
//               //                                         ? orange770A
//               //                                         : index == 3
//               //                                         ? blueAFC2
//               //                                         : index == 4
//               //                                         ? blue51C2
//               //                                         : index == 5
//               //                                         ? green500
//               //                                         : index == 6
//               //                                         ? green71000
//               //                                         : index == 7
//               //                                         ? red70000
//               //                                         : index == 8
//               //                                         ? greenC5000
//               //                                         : index == 9
//               //                                         ? blue8ED0
//               //                                         : index == 10
//               //                                         ? greenA500
//               //                                         : index == 11
//               //                                         ? violet13A2
//               //                                         : blue51C2
//               //                                 ),
//               //                                 Text_Widget(
//               //                                   text: "Count",
//               //                                   fontSize: 12,
//               //                                   fontweight: wt500,
//               //                                   color: grey5454,
//               //                                 ),
//               //                               ],
//               //                             ),
//               //                             SizedBox(
//               //                               width: width / 16,
//               //                             ),
//               //                             Column(
//               //                               crossAxisAlignment:
//               //                                   CrossAxisAlignment.start,
//               //                               children: [
//               //                                 Row(
//               //                                   children: [
//               //                                     Text_Widget(
//               //                                         // text: index == 2 // Sales By Cash
//               //                                         //     ? "${value.salesByCash?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 3 // Sales By Credit
//               //                                         //     ? "${value.salesByCredit?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 4 // Sales By Offline Coupon
//               //                                         //     ? "${value.salesByOfflineCoupon?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 5 // Sales By Online Coupon
//               //                                         //     ? "${value.salesByOnlineCoupon?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 6 // Sales By Card
//               //                                         //     ? "${value.salesByCard?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 7 // Penalty
//               //                                         //     ? "${value.penalty?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 8 // Company Adjustment
//               //                                         //     ? "${value.companyAdjustment?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 9 // Corporate Customers
//               //                                         //     ? "${value.corporateCustomerAmount?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 10 // Maintenance Charge
//               //                                         //     ? "${value.maintenanceChargeAmount?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : index == 11 // Coupon Book Sale
//               //                                         //     ? "${value.couponBookSaleAmount?.toStringAsFixed(0) ?? '0'}"
//               //                                         //     : "0",
//               //                                         text: index == 2 // Sales By Cash
//               //                                             ? "${value.salesByCash?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 3 // Sales By Card
//               //                                             ? "${value.salesByCard?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 4 // Penalty
//               //                                             ? "${value.penalty?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 5 // Corporate Customers
//               //                                             ? "${value.corporateCustomerAmount?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 6 // Sales By Card (duplicate, using correct value)
//               //                                             ? "${value.salesByCard?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 7 // Reserved for future use
//               //                                             ? "0"
//               //                                             : index == 8 // Company Adjustment
//               //                                             ? "${value.companyAdjustment?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 9 // Corporate Customers (duplicate, using correct value)
//               //                                             ? "${value.corporateCustomerAmount?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 10 // Maintenance Charge
//               //                                             ? "${value.maintenanceChargeAmount?.toStringAsFixed(0) ?? '0'}"
//               //                                             : index == 11 // Coupon Book Sale
//               //                                             ? "${value.couponBookSaleAmount?.toStringAsFixed(0) ?? '0'}"
//               //                                             : "0",
//               //                                         fontSize: 24,
//               //                                         fontweight: wt600,
//               //                                         color: index == 0
//               //                                             ? orange770A
//               //                                             : index == 1
//               //                                             ? blueAFC2
//               //                                             : index == 2
//               //                                             ? orange770A
//               //                                             : index == 3
//               //                                             ? blueAFC2
//               //                                             : index == 4
//               //                                             ? blue51C2
//               //                                             : index == 5
//               //                                             ? green500
//               //                                             : index == 6
//               //                                             ? green71000
//               //                                             : index == 7
//               //                                             ? red70000
//               //                                             : index == 8
//               //                                             ? greenC5000
//               //                                             : index == 9
//               //                                             ? blue8ED0
//               //                                             : index == 10
//               //                                             ? greenA500
//               //                                             : index == 11
//               //                                             ? violet13A2
//               //                                             : blue51C2
//               //                                     ),
//               //                                     Text_Widget(
//               //                                         text: "AED",
//               //                                         fontSize: 16,
//               //                                         fontweight: wt600,
//               //                                         color: grey5454
//               //                                     ),
//               //                                   ],
//               //                                 ),
//               //                                 Text_Widget(
//               //                                   text: "Payments",
//               //                                   fontSize: 12,
//               //                                   fontweight: wt500,
//               //                                   color: grey5454,
//               //                                 ),
//               //                               ],
//               //                             ),
//               //                           ],
//               //                         ),
//               //                       ],
//               //                     )),
//               //         );
//               //       },
//               //     ):Center(
//               //           child: Text(
//               //           "Select staff",
//               //           style: TextStyle(
//               //           fontSize: 15,
//               //           fontWeight: wt400,
//               //           color: Colors.black,
//               //       ),
//               //       )
//               //       );
//               //   }
//               // ),
//               Consumer2<HeadCashierMainProvider,CashierProvider>(
//                   builder: (context, value,cashierPro,child) {
//                     bool hasSelectedStaff = value.selectedStaffName?.isNotEmpty ?? false;
//                     return hasSelectedStaff
//                         ? GridView.builder(
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         // childAspectRatio: 3.5,
//                           crossAxisSpacing: 14,
//                           crossAxisCount: 3,
//                           mainAxisSpacing: 14,
//                           mainAxisExtent: 140),
//                       physics: const NeverScrollableScrollPhysics(),
//                       itemCount: headname.length,
//                       shrinkWrap: true,
//                       itemBuilder: (BuildContext context58, int index) {
//                         return InkWell(
//                           onTap: () async {
//                             if (index == 0) {
//                               await cashierPro.fetchTotalProductsFromTotalSales(value.selectedStaffId!);
//                               provider.showHeadCashierTotalSales();
//                             } else if (index == 1) {
//                               DateTime day = value.selectedDateForCashier;
//                               DateTime startDate = DateTime(day.year, day.month, day.day);
//                               DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
//                               await cashierPro.fetchCustomersByCashReceived(value.selectedStaffId!,startDate,endDate);
//                               provider.showHeadCashierTotalReceived();
//                             } else if (index == 2) {
//                               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'CASH');
//                               provider.showSalesByCashScreenHC();
//                             } else if (index == 3) {
//                               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'CARD');
//                               provider.showSalesByCardScreenHC();
//                             } else if (index == 4) {
//                               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'LOST');
//                               provider.showPenaltyScreenHC();
//                               // provider.showOfflineCouponScreenHC();
//                             } else if (index == 5) {
//                               await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!,'CREDIT');
//                               provider.showCorporateCustomersScreenHC();
//                               // provider.showOnlineCouponScreenHC();
//                             } else if (index == 6) {
//                               provider.showSalesByCardScreenHC();
//                             } else if (index == 7) {
//
//                             } else if (index == 8) {
//                               provider.showCompanyAdjustmentScreenHC();
//                             } else if (index == 9) {
//
//                             } else if (index == 10) {
//                               provider.showMaintenanceChargeScreenHC();
//                             } else if (index == 11) {
//                               provider.showCouponBookSaleScreenHC();
//                             }
//                             // gridcount[index]==0?callNext(const TotalSalesAmountForHeadCashiers(), context):null;
//                             // print('dnfdkjdf'+gridcount[index]);
//                           },
//                           child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 8, vertical: 10),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(18),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.grey.withOpacity(0.2),
//                                     spreadRadius: 2,
//                                     blurRadius: 13.5,
//                                     offset: const Offset(0, 3),
//                                   ),
//                                 ],
//                                 image: const DecorationImage(
//                                     image: AssetImage(
//                                       "assets/images/bachgroundmain.png",
//                                     ),
//                                     fit: BoxFit.fill),
//                               ),
//                               child: index == 0 || index == 1
//                                   ? Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Text_Widget(
//                                       text: index == 0
//                                           ? "${value.totalSaleAmount} AED"
//                                           : "${value.cashReceived} AED",
//                                       fontSize: 32,
//                                       fontweight: wt800,
//                                       color: index == 0
//                                           ? blue3F9D
//                                           : index == 1
//                                           ? greenC346
//                                           : Colors.black),
//                                   sizedBoxHT8,
//                                   Text_Widget(
//                                       text: gridcount[index],
//                                       fontSize: 12,
//                                       fontweight: wt500,
//                                       color: index == 2
//                                           ? Colors.red
//                                           : Colors.black),
//                                 ],
//                               )
//                                   : Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Container(
//                                     padding: EdgeInsets.symmetric(
//                                         horizontal: 10, vertical: 5),
//                                     decoration: BoxDecoration(
//                                       color: whiteEBEB,
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Image.asset(
//                                           headimage[index],
//                                           scale: 3.8,
//                                         ),
//                                         SizedBox(width: 5), // Adjust spacing
//                                         Text_Widget(
//                                           text: headname[index],
//                                           fontSize: 14,
//                                           fontweight: wt600,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   sizedBoxHT28,
//                                   Row(
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                         children: [
//                                           Text_Widget(
//                                               text: index == 2 // Sales By Cash
//                                                   ? "${value.salesByCashCount ?? 0}"
//                                                   : index == 3 // Sales By Credit
//                                                   ? "${value.salesByCardCount ?? 0}"
//                                                   : index == 4 // Sales By Offline Coupon
//                                                   ? "${value.salesByOfflineCouponCount ?? 0}"
//                                                   : index == 5 // Sales By Online Coupon
//                                                   ? "${value.corporateCustomerCount ?? 0}"
//                                                   : index == 6 // Sales By Card
//                                                   ? "${value.salesByCardCount ?? 0}"
//                                                   : index == 7 // Penalty
//                                                   ? "${value.penaltyCount ?? 0}"
//                                                   : index == 8 // Company Adjustment
//                                                   ? "${value.companyAdjustmentCount ?? 0}"
//                                                   : index == 9 // Corporate Customers
//                                                   ? "${value.corporateCustomerCount ?? 0}"
//                                                   : index == 10 // Maintenance Charge
//                                                   ? "${value.maintenanceChargeCount ?? 0}"
//                                                   : index == 11 // Coupon Book Sale
//                                                   ? "${value.couponBookSaleCount ?? 0}"
//                                                   : "0",
//                                               fontSize: 24,
//                                               fontweight: wt600,
//                                               color: index == 0
//                                                   ? orange770A
//                                                   : index == 1
//                                                   ? blueAFC2
//                                                   : index == 2
//                                                   ? orange770A
//                                                   : index == 3
//                                                   ? blueAFC2
//                                                   : index == 4
//                                                   ? blue51C2
//                                                   : index == 5
//                                                   ? green500
//                                                   : index == 6
//                                                   ? green71000
//                                                   : index == 7
//                                                   ? red70000
//                                                   : index == 8
//                                                   ? greenC5000
//                                                   : index == 9
//                                                   ? blue8ED0
//                                                   : index == 10
//                                                   ? greenA500
//                                                   : index == 11
//                                                   ? violet13A2
//                                                   : blue51C2
//                                           ),
//                                           Text_Widget(
//                                             text: "Count",
//                                             fontSize: 12,
//                                             fontweight: wt500,
//                                             color: grey5454,
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         width: width / 16,
//                                       ),
//                                       Column(
//                                         crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Text_Widget(
//                                                   text: index == 2 // Sales By Cash
//                                                       ? "${value.salesByCash?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 3 // Sales By Credit
//                                                       ? "${value.salesByCard?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 4 // Sales By Offline Coupon
//                                                       ? "${value.salesByOfflineCoupon?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 5 // Sales By Online Coupon
//                                                       ? "${value.corporateCustomerAmount?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 6 // Sales By Card
//                                                       ? "${value.salesByCard?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 7 // Penalty
//                                                       ? "${value.penalty?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 8 // Company Adjustment
//                                                       ? "${value.companyAdjustment?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 9 // Corporate Customers
//                                                       ? "${value.corporateCustomerAmount?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 10 // Maintenance Charge
//                                                       ? "${value.maintenanceChargeAmount?.toStringAsFixed(0) ?? '0'}"
//                                                       : index == 11 // Coupon Book Sale
//                                                       ? "${value.couponBookSaleAmount?.toStringAsFixed(0) ?? '0'}"
//                                                       : "0",
//                                                   fontSize: 24,
//                                                   fontweight: wt600,
//                                                   color: index == 0
//                                                       ? orange770A
//                                                       : index == 1
//                                                       ? blueAFC2
//                                                       : index == 2
//                                                       ? orange770A
//                                                       : index == 3
//                                                       ? blueAFC2
//                                                       : index == 4
//                                                       ? blue51C2
//                                                       : index == 5
//                                                       ? green500
//                                                       : index == 6
//                                                       ? green71000
//                                                       : index == 7
//                                                       ? red70000
//                                                       : index == 8
//                                                       ? greenC5000
//                                                       : index == 9
//                                                       ? blue8ED0
//                                                       : index == 10
//                                                       ? greenA500
//                                                       : index == 11
//                                                       ? violet13A2
//                                                       : blue51C2
//                                               ),
//                                               Text_Widget(
//                                                   text: "AED",
//                                                   fontSize: 16,
//                                                   fontweight: wt600,
//                                                   color: grey5454
//                                               ),
//                                               Text_Widget(
//                                                   text: "AED",
//                                                   fontSize: 16,
//                                                   fontweight: wt600,
//                                                   color: grey5454),
//                                             ],
//                                           ),
//                                           Text_Widget(
//                                             text: "Payments",
//                                             fontSize: 12,
//                                             fontweight: wt500,
//                                             color: grey5454,
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               )),
//                         );
//                       },
//                     ):Center(
//                         child: Text(
//                           "Select staff",
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: wt400,
//                             color: Colors.black,
//                           ),
//                         )
//                     );
//                   }
//               ),
//               sizedBoxHT12,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
class CashiersDetailsScreen extends StatelessWidget {
  StaffDetailsClass? staff;
  CashiersDetailsScreen({super.key, required this.staff});
  final GlobalKey _dropdownKey = GlobalKey();

  List<String> names = ["Total Routes", "Completed", "Pending Routes"];
  List<String> count = ["60", "62", "2"];
  List<String> gridcount = [
    "Total Sales Amount",
    "Total Recieved Amount",
    "Sales By Cash",
    "Sales By Card",
    "Bottle Loss",
    "Corporate Customers",
  ];
  List<String> gridname = [
    "13,360 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
  ];
  List<String> headimage = [
    "",
    "",
    "assets/images/cash Icon.png",
    "assets/images/credit-card-svgrepo-com (1) 1.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
  ];

  List<String> headname = [
    "",
    "",
    "Sales By Cash",
    "Sales By Card",
    "Bottle Loss",
    "Corporate Customers",
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final value = Provider.of<HeadCashierMainProvider>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;


    List<String> filteredHeadname = value.isSearchingExecutive
        ? headname.asMap().entries.where((entry) => entry.key != 4).map((entry) => entry.value).toList()
        : headname;
    List<String> filteredHeadimage = value.isSearchingExecutive
        ? headimage.asMap().entries.where((entry) => entry.key != 4).map((entry) => entry.value).toList()
        : headimage;
    List<String> filteredGridcount = value.isSearchingExecutive
        ? gridcount.asMap().entries.where((entry) => entry.key != 4).map((entry) => entry.value).toList()
        : gridcount;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 100),
                blurRadius: 100,
                spreadRadius: -100,
                color: Colors.black.withOpacity(0.1),
              ),
              BoxShadow(
                offset: const Offset(0, 400),
                blurRadius: 400,
                spreadRadius: -200,
                color: Colors.black.withOpacity(0.2),
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousHeadCashierTabSubScreen();
                      value.clearDropdownData();
                    },
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: grey4F4F,
                      size: 18,
                    ),
                  ),
                  SizedBox(width: width / 21),
                  Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                    child: staff?.staffImage != null && staff!.staffImage.isNotEmpty
                        ? Image.network(
                      "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff?.staffImage}",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          "assets/person.png",
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    )
                        : Image.asset(
                      "assets/person.png",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  sizedBoxWT8,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: staff?.staffName ?? 'No Name',
                        fontSize: 14,
                        fontweight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      sizedBoxHT5,
                      Text_Widget(
                          text: "EMP ID :${staff?.staffEmployeeId ?? 'No EMP ID'}",
                        fontSize: 10,
                        fontweight: FontWeight.w400,
                        color: grey5454,
                      ),
                    ],
                  ),
                  SizedBox(width: width / 24),
                  // First dropdown
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        showMenu(
                          context: context,
                          position: RelativeRect.fromLTRB(
                            width / 2,
                            height / 8,
                            width / 2,
                            0,
                          ),
                          items: [
                            const PopupMenuItem<String>(
                              value: "Executive",
                              child: Text(
                                "Executive",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            const PopupMenuItem<String>(
                              value: "Salesman",
                              child: Text(
                                "Salesman",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            const PopupMenuItem<String>(
                              value: "Driver",
                              child: Text(
                                "Driver",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ).then((String? selectedValue) async {
                          if (selectedValue != null) {
                            value.setSearchMode(selectedValue, null);
                            value.setHasSearched(true);
                            value.setLoadingState(true);
                            await value.getStaff(staff!.staffId, selectedValue);
                            value.setLoadingState(false);
                            if (value.staffList.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Your staff did not close the account today."),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          }
                        });
                      },
                      child: Container(
                        width: width / 6.2,
                        height: height / 17,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: const Color(0xFF9B9B9B)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              spreadRadius: -0.25,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  value.hasSearched
                                      ? (value.isSearchingExecutive
                                      ? "Executive"
                                      : (value.isSearchingDriver ? "Driver" : "Salesman"))
                                      : "Select type",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: width / 125,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.arrow_drop_down,
                                color: const Color(0xFF9B9B9B),
                                size: width / 70,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  // Second Dropdown
                  Expanded(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        canvasColor: Colors.white,
                        shadowColor: Colors.transparent,
                        highlightColor: Colors.white,
                        hoverColor: Colors.white,
                        focusColor: Colors.white,
                      ),
                      child: Container(
                        height: height / 17,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: const Color(0xFF9B9B9B)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              spreadRadius: -0.25,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              padding: EdgeInsets.zero,
                              isExpanded: true,
                              icon: Icon(
                                Icons.arrow_drop_down,
                                color: value.hasSearched ? const Color(0xFF9B9B9B) : Colors.grey.shade300,
                                size: width / 70,
                              ),
                              hint: Text(
                                value.selectedStaffName?.isNotEmpty == true
                                    ? value.selectedStaffName!
                                    : "Select Staff...",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: width / 125,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              value: value.selectedStaffName?.isNotEmpty == true ? value.selectedStaffName : null,
                              onChanged: value.hasSearched && value.staffList.isNotEmpty
                                  ? (newValue) {
                                final selectedStaff = value.staffList.firstWhere(
                                      (item) => item.staffName == newValue,
                                );
                                if (selectedStaff != null) {
                                  value.setSelectedStaff(selectedStaff.staffName, selectedStaff.staffId);
                                  final from = value.isSearchingExecutive
                                      ? "Executive"
                                      : (value.isSearchingDriver ? "Driver" : "Salesman");
                                  if (context.findAncestorWidgetOfExactType<Consumer<CashierProvider>>() !=
                                      null) {
                                    final cashierPro = Provider.of<CashierProvider>(context, listen: false);
                                    List<dynamic> routeNumber =
                                    selectedStaff.staffRoute.isNotEmpty ? selectedStaff.staffRoute : [];
                                    cashierPro.setSearchStaffDetailsForHeadCashier(
                                        selectedStaff.staffName, from, routeNumber, selectedStaff.creditLimit);
                                  }
                                  value.setSelectedStaffAndCashier(selectedStaff.staffId, staff!.staffId);
                                  value.getCashierSettlementData(selectedStaff.staffId, staff!.staffId, from);
                                }
                              }
                                  : null,
                              dropdownColor: Colors.white,
                              selectedItemBuilder: (BuildContext context) {
                                return value.staffList.map<Widget>((staffItem) {
                                  return Container(
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.only(left: 0),
                                    child: Text(
                                      staffItem.staffName,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  );
                                }).toList();
                              },
                              items: value.hasSearched && value.staffList.isNotEmpty
                                  ? value.staffList.map<DropdownMenuItem<String>>((staffItem) {
                                return DropdownMenuItem<String>(
                                  value: staffItem.staffName,
                                  child: Container(
                                    color: Colors.white,
                                    child: Text(
                                      staffItem.staffName,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                );
                              }).toList()
                                  : [],
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                backgroundColor: Colors.white,
                              ),
                              menuMaxHeight: 200,
                              alignment: AlignmentDirectional.centerStart,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width / 98),
                  Consumer<HeadCashierMainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          value.selectCusFromDateForCash(context);
                        },
                        child: Container(
                          width: width / 9.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Color(0xFF9B9B9B)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "${value.displayDate} |",
                                fontSize: width / 118,
                                fontweight: FontWeight.w500,
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: width / 98),
                  Center(
                    child: InkWell(
                      onTap: () {
                        if (value.selectedStaffName?.isNotEmpty ?? false) {
                          value.downloadSettlementPDF(context);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Please select a staff member first"),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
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
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width / 98),
                  Center(
                    child: InkWell(
                      onTap: () {
                        if (value.selectedStaffName?.isNotEmpty ?? false) {
                          value.downloadSettlementExcel(context);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Please select a staff member first"),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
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
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT20,
              Consumer2<HeadCashierMainProvider, CashierProvider>(
                builder: (context, value, cashierPro, child) {
                  bool hasSelectedStaff = value.selectedStaffName?.isNotEmpty ?? false;
                  return hasSelectedStaff
                      ? GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 14,
                      crossAxisCount: 3,
                      mainAxisSpacing: 14,
                      mainAxisExtent: 140,
                    ),
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredHeadname.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context58, int index) {
                      return InkWell(
                        onTap: () async {
                          int originalIndex = value.isSearchingExecutive
                              ? (index < 4 ? index : index + 1)
                              : index;
                          DateTime day = value.selectedDateForCashier ?? DateTime.now();
                          DateTime startDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                          print("Selected date for fetch: $startDate to $endDate");
                          if (originalIndex == 0) {
                            await cashierPro.fetchTotalProductsFromTotalSales(value.selectedStaffId!,);
                            provider.showHeadCashierTotalSales();
                          } else if (originalIndex == 1) {
                            DateTime day = value.selectedDateForCashier;
                            DateTime startDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                            await cashierPro.fetchCustomersByCashReceived(value.selectedStaffId!, startDate, endDate);
                            provider.showHeadCashierTotalReceived();
                          } else if (originalIndex == 2) {
                            await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'CASH');
                            provider.showSalesByCashScreenHC();
                          } else if (originalIndex == 3) {
                            await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'CARD');
                            provider.showSalesByCardScreenHC();
                          } else if (originalIndex == 4 && !value.isSearchingExecutive) {
                            await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'LOST');
                            provider.showPenaltyScreenHC();
                          } else if (originalIndex == 5) {
                            await cashierPro.fetchCustomersByPaymentType(value.selectedStaffId!, 'CREDIT');
                            provider.showCorporateCustomersScreenHC();
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 13.5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                            image: const DecorationImage(
                              image: AssetImage("assets/images/bachgroundmain.png"),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: index == 0 || index == 1
                              ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: index == 0
                                    ? "${value.totalSaleAmount} AED"
                                    : "${value.cashReceived} AED",
                                fontSize: 32,
                                fontweight: wt800,
                                color: index == 0 ? blue3F9D : greenC346,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: filteredGridcount[index],
                                fontSize: 12,
                                fontweight: wt500,
                                color: Colors.black,
                              ),
                            ],
                          )
                              : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: whiteEBEB,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset(
                                      filteredHeadimage[index],
                                      scale: 3.8,
                                    ),
                                    SizedBox(width: 5),
                                    Text_Widget(
                                      text: filteredHeadname[index],
                                      fontSize: 14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxHT28,
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: index == 2
                                            ? "${value.salesByCashCount ?? 0}"
                                            : index == 3
                                            ? "${value.salesByCardCount ?? 0}"
                                            : index == 4
                                            ? "${value.isSearchingExecutive ? (value.corporateCustomerCount ?? 0) : (value.penaltyCount ?? 0)}"
                                            : index == 5
                                            ? "${value.corporateCustomerCount ?? 0}"
                                            : "0",
                                        fontSize: 24,
                                        fontweight: wt600,
                                        color: index == 2
                                            ? orange770A
                                            : index == 3
                                            ? blueAFC2
                                            : index == 4
                                            ? (value.isSearchingExecutive ? green500 : blue51C2)
                                            : index == 5
                                            ? green500
                                            : blue51C2,
                                      ),
                                      Text_Widget(
                                        text: "Count",
                                        fontSize: 12,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: width / 16),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text_Widget(
                                            text: index == 2
                                                ? "${value.salesByCash?.toStringAsFixed(1) ?? '0'}"
                                                : index == 3
                                                ? "${value.salesByCard?.toStringAsFixed(1) ?? '0'}"
                                                : index == 4
                                                ? "${value.isSearchingExecutive ? (value.corporateCustomerAmount?.toStringAsFixed(1) ?? '0') : (value.penalty?.toStringAsFixed(0) ?? '0')}"
                                                : index == 5
                                                ? "${value.corporateCustomerAmount?.toStringAsFixed(1) ?? '0'}"
                                                : "0",
                                            fontSize: 24,
                                            fontweight: wt600,
                                            color: index == 2
                                                ? orange770A
                                                : index == 3
                                                ? blueAFC2
                                                : index == 4
                                                ? (value.isSearchingExecutive ? green500 : blue51C2)
                                                : index == 5
                                                ? green500
                                                : blue51C2,
                                          ),
                                          Text_Widget(
                                            text: "AED",
                                            fontSize: 16,
                                            fontweight: wt600,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                      Text_Widget(
                                        text: "Payments",
                                        fontSize: 12,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                      : Center(
                    child: Text(
                      "Select staff",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: wt400,
                        color: Colors.black,
                      ),
                    ),
                  );
                },
              ),
              sizedBoxHT12,
            ],
          ),
        ),
      ),
    );
  }
}
class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: TextStyle(
                  fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
          sizedBoxHT10,
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Center(
                  child: Image.asset(
                    'assets/icons/coupan.png',
                    scale: 4,
                    color: Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9913A2))),
            ],
          ),
        ],
      ),
    );
  }
}

class CouponCardSection extends StatelessWidget {
  const CouponCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        CouponCard(couponCode: '375', count: '180'),
        CouponCard(couponCode: '380', count: '180'),
        CouponCard(couponCode: '385', count: '180'),
        CouponCard(couponCode: '390', count: '180'),
      ],
    );
  }
}
