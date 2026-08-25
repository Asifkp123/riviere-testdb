// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Constants/report_section_widgets.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
// import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// import '../../../../Constants/SizedBox.dart';
// import '../../../../Providers/MainProvider.dart';
// import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
// import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
// import '../../../SalesManager/modelsScreen/percentage_Model.dart';
// import '../../../Salesman/controllers/customerDetailScreenController.dart';
// import '../../controllers/admin_web_controller.dart';
// import '../../models/adminModels.dart';
// import '../../widgets/custom_dropdown_widget.dart';
// import '../customersScreen/customerScreen.dart';
// import '../customersScreen/view_exisiting_customer_details.dart';
// import '../reportsScreen/serviceAgreementReportScreen.dart';

// class ServiceRequestScreen extends StatelessWidget {
//   final String adminName;
//   final String adminPhone;

//   const ServiceRequestScreen(
//       {super.key, required this.adminName, required this.adminPhone});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.5),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Consumer<AdminProvider>(
//         builder: (context46, adminPro, child) {
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               buildSpareRequestHeader(context, adminPro),
//               const SizedBox(height: 16),
//               buildCustomerFiltersRow(context),
//               const SizedBox(height: 16),
//               buildTableHeader(),
//               const SizedBox(height: 16),
//               Expanded(
//                 child: buildCustomersList(context, adminPro),
//               ),
//               const SizedBox(height: 16),
//               Align(
//                 alignment: Alignment.bottomCenter,
//                 child: Consumer<AdminProvider>(builder: (context, va, child) {
//                   return Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: va.isLoadingSpareRequests
//                         ? const SizedBox(
//                             width: 24,
//                             height: 24,
//                             child: CircularProgressIndicator(
//                               color: blue0DED,
//                             ),
//                           )
//                         : PaginationSpareRequestWidget(),
//                   );
//                 }),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   Widget buildCustomerFiltersRow(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     return Consumer2<AdminProvider, AdminWebProvider>(
//       builder: (context, dbProvider, adminController, child) {
//         List<RegionModel> regions = [
//           RegionModel('all', 'All', dbProvider.selectedCity == 'All'),
//           ...dbProvider.regionModelList.map((r) => RegionModel(r.regionId,
//               r.regionName, dbProvider.selectedCity == r.regionName)),
//         ];

//         return Container(
//           alignment: Alignment.centerLeft,
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//           decoration: BoxDecoration(
//             color: whiteFFFF,
//             boxShadow: [
//               BoxShadow(
//                 color: cl000000.withOpacity(0.10),
//                 spreadRadius: 0,
//                 blurRadius: 15,
//                 offset: const Offset(1, 4),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               Wrap(
//                 spacing: 14,
//                 runSpacing: 8,
//                 crossAxisAlignment: WrapCrossAlignment.center,
//                 children: [
//                   ...regions.map((region) {
//                     final isSelected =
//                         dbProvider.selectedCity == region.regionName;
//                     return ChoiceChip(
//                       showCheckmark: false,
//                       padding: const EdgeInsets.all(11),
//                       label: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             region.regionName,
//                             style: GoogleFonts.poppins(
//                               fontSize: 14,
//                               color: isSelected
//                                   ? clFFFFFF
//                                   : (region.regionName == "All"
//                                       ? black1111
//                                       : grey5454),
//                             ),
//                           ),
//                           if (isSelected) const SizedBox(width: 5),
//                         ],
//                       ),
//                       selected: isSelected,
//                       onSelected: (_) async {
//                         dbProvider.setSelectedCity(region.regionName);
//                       },
//                       selectedColor: const Color(0xff2C3F9D),
//                       backgroundColor: clFFFFFF,
//                       elevation: 4,
//                       shadowColor:
//                           const Color(0xff0C0C0D).withOpacity(0.15),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                         side: BorderSide(
//                           width: 1,
//                           color:
//                               isSelected ? const Color(0xff2C3F9D) : grey9B9B,
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                   CustomDropdownButton(
//                     height: 40,
//                     width: 150,
//                     key: ValueKey(dbProvider.selectedCity),
//                     onChanged: (v) => dbProvider
//                         .setSelectedRouteForCustomerReport(v ?? 'Route'),
//                     hintText: "Route",
//                     options: dbProvider.getRoutesByRegion(
//                       context,
//                       dbProvider.selectedCity,
//                     ),
//                     onSelected: (String? selection) async {
//                       if (selection != null) {
//                         dbProvider.setSelectedRouteForCustomerReport(selection);
//                       }
//                     },
//                   ),
//                   Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           adminController.selectFromDate(context);
//                         },
//                         child: Container(
//                           width: width / 8,
//                           height: 40,
//                           padding: EdgeInsets.symmetric(horizontal: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(30),
//                             border: Border.all(color: grey9B9B, width: 1),
//                             boxShadow: const [
//                               BoxShadow(
//                                 color: Color(0x1A000000),
//                                 offset: Offset(0, 4),
//                                 blurRadius: 10,
//                                 spreadRadius: -2,
//                               ),
//                               BoxShadow(
//                                 color: Color(0x33000000),
//                                 offset: Offset(0, 4),
//                                 blurRadius: 10,
//                                 spreadRadius: -2,
//                               ),
//                             ],
//                             color: Colors.white,
//                           ),
//                           child: Center(
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text_Widget(
//                                   text: adminController.fromEnquiryDate != null
//                                       ? DateFormat('dd/MM/yyyy').format(
//                                           adminController.fromEnquiryDate!)
//                                       : 'From Date',
//                                   fontSize: 14,
//                                   fontweight: wt400,
//                                   color: grey5454,
//                                 ),
//                                 sizedBoxWT10,
//                                 Icon(
//                                   Icons.calendar_month,
//                                   size: 20,
//                                   color: black1111,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       sizedBoxWT10,
//                       GestureDetector(
//                         onTap: () {
//                           adminController.selectToDate(context);
//                         },
//                         child: Container(
//                           width: width / 8,
//                           height: 40,
//                           padding: EdgeInsets.symmetric(horizontal: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(30),
//                             border: Border.all(color: grey9B9B, width: 1),
//                             boxShadow: const [
//                               BoxShadow(
//                                 color: Color(0x1A000000),
//                                 offset: Offset(0, 4),
//                                 blurRadius: 10,
//                                 spreadRadius: -2,
//                               ),
//                               BoxShadow(
//                                 color: Color(0x33000000),
//                                 offset: Offset(0, 4),
//                                 blurRadius: 10,
//                                 spreadRadius: -2,
//                               ),
//                             ],
//                             color: Colors.white,
//                           ),
//                           child: Center(
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text_Widget(
//                                   text: adminController.toEnquiryDate != null
//                                       ? DateFormat('dd/MM/yyyy').format(
//                                           adminController.toEnquiryDate!)
//                                       : 'To Date',
//                                   fontSize: 14,
//                                   fontweight: wt400,
//                                   color: grey5454,
//                                 ),
//                                 sizedBoxWT10,
//                                 Icon(
//                                   Icons.calendar_month,
//                                   size: 20,
//                                   color: black1111,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   RefreshButton(onTap: () {
//                     dbProvider.fetchInitialSpareServiceRequests(
//                         // spareStatusQuery: dbProvider.selectedSpareStatus,
//                         // regionQuery: dbProvider.selectedCity,
//                         // routeQuery: dbProvider.selectedRouteNoForReport != "Route"
//                         //     ? dbProvider.selectedRouteNoForReport
//                         //     : null,
//                         // fromDate: adminController.fromEnquiryDate,
//                         // toDate: adminController.toEnquiryDate,
//                         );
//                   }),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               buildStatusTabs(dbProvider),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget buildSpareRequestHeader(BuildContext context, AdminProvider adminPro) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Text_Widget(
//             text: "Spare Requests",
//             fontweight: FontWeight.w500,
//             fontSize: 22,
//           ),
//           const Spacer(),
//           CustomSearchField(
//             controller: adminPro.searchSpareRequestController,
//             hintText: 'Search here',
//           ),
//           const SizedBox(width: 15),
//           SearchButton(onTap: () {
//             adminPro.fetchInitialSpareServiceRequests(
//                 // spareStatusQuery: adminPro.selectedSpareStatus,
//                 // queryText: adminPro.searchSpareRequestController.text,
//                 // regionQuery: adminPro.selectedCity,
//                 // routeQuery: adminPro.selectedRouteNoForReport != "Route"
//                 //     ? adminPro.selectedRouteNoForReport
//                 //     : null,
//                 );
//           }),
//           const SizedBox(width: 15),
//           ExcelDownloadButton(
//             onTap: () async {},
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildCustomersList(BuildContext context, AdminProvider dbProvider) {
//     if (dbProvider.isLoadingSpareRequests) {
//       return const Center(
//         child: SizedBox(
//           height: 30,
//           width: 30,
//           child: CircularProgressIndicator(
//             color: blue3F9D,
//           ),
//         ),
//       );
//     }

//     if (dbProvider.filterSpareRequestList.isEmpty) {
//       return SizedBox(
//         width: double.infinity,
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Text(
//               'No Data Found!',
//               style: GoogleFonts.poppins(
//                 color: black1111,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ),
//       );
//     }

//     return ListView.separated(
//       shrinkWrap: true,
//       physics: const ScrollPhysics(),
//       separatorBuilder: (context, index) => const SizedBox(height: 16),
//       itemCount: dbProvider.filterSpareRequestList.length,
//       itemBuilder: (context, index) {
//         final customer = dbProvider.filterSpareRequestList[index];
//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(color: whiteEBEB),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Image.asset(
//                             'assets/web/icons/personWithCircle.png',
//                             width: 25,
//                           ),
//                           const SizedBox(width: 10),
//                           Text(
//                             customer.customerName,
//                             style: GoogleFonts.poppins(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w500,
//                               color: black0000,
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               Image.asset(
//                                 'assets/icons/buildingblackicon.png',
//                                 width: 25,
//                               ),
//                               const SizedBox(width: 10),
//                               Text(
//                                 customer.buildingName,
//                                 style: GoogleFonts.poppins(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                   color: black1111,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Image.asset(
//                                 'assets/web/icons/mage_building-b.png',
//                                 width: 25,
//                               ),
//                               const SizedBox(width: 3),
//                               Text(
//                                 customer.routeNumber,
//                                 style: GoogleFonts.poppins(
//                                   fontSize: 14,
//                                   color: black1111,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           IconText(
//                             iconPath: "assets/icons/call.png",
//                             text: customer.customerPhone,
//                             iconWidth: 24,
//                           ),
//                           IconText(
//                             iconPath: "assets/icons/floor.png",
//                             text: customer.floor,
//                             iconWidth: 24,
//                           ),
//                           IconText(
//                             iconPath: 'assets/images/bed.png',
//                             text: customer.roomNumber,
//                             iconWidth: 25,
//                           ),
//                           IconText(
//                             iconPath: 'assets/images/location.png',
//                             text: customer.region,
//                             iconWidth: 25,
//                             textColor: blue9CFE,
//                             iconColor: blue9CFE,
//                           ),
//                           IconText(
//                             iconPath: 'assets/icons/routeIcon.png',
//                             text: customer.routeNumber,
//                             iconWidth: 25,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 Column(
//                   children: [
//                     const SizedBox(height: 10),
//                     Consumer3<SalesExecutiveProvider, MainProvider,
//                         AdminProvider>(
//                       builder: (context15, salesExPro, mainPro, ad, child) {
//                         return _actionButtonNew(
//                           "View Existing Customer",
//                           Colors.black,
//                           onPressed: () async {
//                             mainPro.toggleDismiss();
//                             salesExPro.clearPickUpControllers();
//                             salesExPro.toggleFOCEdit(false);

//                             final phones = customer.customerPhoneNumbers;

//                             final customerDetails =
//                                 await ad.getCustomerDetailsByRoomAndPhone(
//                               room: customer.roomNumber,
//                               location: customer.region,
//                               route: customer.routeNumber,
//                               building: customer.buildingName,
//                               floor: customer.floor,
//                               phones: phones,
//                             );

//                             if (customerDetails != null) {
//                               callNext(
//                                 ViewExisitingCustomerDetails(
//                                   data: customerDetails,
//                                   addedById: customerDetails.addedById ?? '',
//                                   addedByName:
//                                       customerDetails.addedByName ?? '',
//                                   addedByPhone:
//                                       customerDetails.addedByPhone ?? '',
//                                   fromWhere: '',
//                                 ),
//                                 context,
//                               );
//                             } else {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text('No existing customer found'),
//                                 ),
//                               );
//                             }
//                           },
//                         );
//                       },
//                     ),
//                     const SizedBox(height: 25),
//                     Row(
//                       children: [
//                         Image.asset(
//                           'assets/whatsAppButton.png',
//                           scale: 2.5,
//                         ),
//                         const SizedBox(width: 8),
//                         Image.asset(
//                           'assets/callButton.png',
//                           scale: 2.5,
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 16),
//                     Consumer<AdminProvider>(builder: (ctx, v, child) {
//                       return v.selectedSpareStatus == 'Pending'
//                           ? Row(
//                               children: [
//                                 _actionButton(
//                                   "Reject",
//                                   const Color(0xffFF3B30),
//                                   onPressed: () {
//                                     showConfirmationDialog(
//                                       context: context,
//                                       title: "Reject Request",
//                                       message:
//                                           "Are you sure you want to reject this request?",
//                                       confirmText: "Reject",
//                                       confirmColor: const Color(0xffFF3B30),
//                                       onConfirm: () async {
//                                         // await v.updateSpareRequestStatus(
//                                         //   context: context,
//                                         //   serviceRequestDocId:
//                                         //       customer.enquiryId,
//                                         //   isApproved: false,
//                                         //   actionByName: adminName,
//                                         // );
//                                       },
//                                     );
//                                   },
//                                 ),
//                                 const SizedBox(width: 16),
//                                 _actionButton(
//                                   "Approve",
//                                   const Color(0xff34C759),
//                                   onPressed: () {
//                                     showConfirmationDialog(
//                                       context: context,
//                                       title: "Approve Request",
//                                       message:
//                                           "Are you sure you want to approve this request?",
//                                       confirmText: "Approve",
//                                       confirmColor: const Color(0xff34C759),
//                                       onConfirm: () async {
//                                         // await v.updateSpareRequestStatus(
//                                         //   context: context,
//                                         //   serviceRequestDocId:
//                                         //       customer.enquiryId,
//                                         //   isApproved: true,
//                                         //   actionByName: adminName,
//                                         // );
//                                       },
//                                     );
//                                   },
//                                 ),
//                               ],
//                             )
//                           : const SizedBox();
//                     }),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// Future<void> showConfirmationDialog({
//   required BuildContext context,
//   required String title,
//   required String message,
//   required String confirmText,
//   required Color confirmColor,
//   required VoidCallback onConfirm,
// }) async {
//   return showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (context) {
//       return AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         title: Text(title),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: confirmColor,
//             ),
//             onPressed: () {
//               Navigator.pop(context);
//               onConfirm();
//             },
//             child: Text(confirmText),
//           ),
//         ],
//       );
//     },
//   );
// }

// Widget buildStatusTabs(AdminProvider p) {
//   return Row(
//     children: [
//       _statusChip(
//         "Pending",
//         p.sparePendingCount,
//         p.selectedSpareStatus == 'Pending',
//         () => p.setSelectedSpareStatus('Pending'),
//       ),
//       _statusChip(
//         "Approved",
//         p.spareApprovedCount,
//         p.selectedSpareStatus == 'Approved',
//         () => p.setSelectedSpareStatus('Approved'),
//       ),
//       _statusChip(
//         "Rejected",
//         p.spareRejectedCount,
//         p.selectedSpareStatus == 'Rejected',
//         () => p.setSelectedSpareStatus('Rejected'),
//       ),
//     ],
//   );
// }

// Widget _statusChip(
//   String label,
//   int count,
//   bool selected,
//   VoidCallback onTap,
// ) {
//   return InkWell(
//     borderRadius: BorderRadius.circular(20),
//     onTap: onTap,
//     child: Container(
//       margin: const EdgeInsets.only(right: 10),
//       alignment: Alignment.center,
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9.5),
//       decoration: BoxDecoration(
//         color: selected ? blue3F9D : greyF3F3,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Text(
//         "$label ",
//         style: GoogleFonts.poppins(
//           fontSize: 13,
//           color: selected ? clFFFFFF : black1111,
//         ),
//       ),
//     ),
//   );
// }

// Widget _actionButtonNew(
//   String text,
//   Color arrowColor, {
//   required VoidCallback onPressed,
// }) {
//   return InkWell(
//     onTap: onPressed,
//     borderRadius: BorderRadius.circular(30),
//     child: Container(
//       padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
//       decoration: BoxDecoration(
//         color: const Color(0xffF3F3F3),
//         borderRadius: BorderRadius.circular(30),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             text,
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(width: 10),
//           const Icon(
//             Icons.arrow_forward_ios,
//             size: 14,
//             color: Colors.black87,
//           ),
//         ],
//       ),
//     ),
//   );
// }

// Widget _actionButton(String text, Color color,
//     {required void Function()? onPressed}) {
//   return OutlinedButton(
//     style: OutlinedButton.styleFrom(
//       foregroundColor: color,
//       side: BorderSide(color: color),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//       ),
//     ),
//     onPressed: onPressed,
//     child: Text(text),
//   );
// }

// class PaginationSpareRequestWidget extends StatelessWidget {
//   const PaginationSpareRequestWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer2<AdminProvider, AdminWebProvider>(
//       builder: (context, provider, adminController, child) {
//         return FirestorePaginationWidget(
//           totalDocCount: provider.spareRequestDocCount,
//           pageSize: provider.spareRequestPageSize,
//           currentPageIndex: provider.spareRequestCurrentPageIndex,
//           isLoading: provider.isLoadingSpareRequests,
//           callType: '',
//           onPageSelected: (pageIndex, callType) {
//             // provider.fetchSpareRequestsAtPage(
//             //   pageIndex,
//             //   spareStatusQuery: provider.selectedSpareStatus,
//             //   regionQuery: provider.selectedCity,
//             //   queryText: provider.searchSpareRequestController.text,
//             //   routeQuery: provider.selectedRouteNoForReport != "Route"
//             //       ? provider.selectedRouteNoForReport
//             //       : null,
//             //   fromDate: adminController.fromEnquiryDate,
//             //   toDate: adminController.toEnquiryDate,
//             // );
//           },
//           onPreviousPage: () {
//             // provider.fetchSpareRequestsAtPage(
//             //   provider.spareRequestCurrentPageIndex - 1,
//             //   spareStatusQuery: provider.selectedSpareStatus,
//             //   regionQuery: provider.selectedCity,
//             //   queryText: provider.searchSpareRequestController.text,
//             //   routeQuery: provider.selectedRouteNoForReport != "Route"
//             //       ? provider.selectedRouteNoForReport
//             //       : null,
//             //   fromDate: adminController.fromEnquiryDate,
//             //   toDate: adminController.toEnquiryDate,
//             // );
//           },
//           onNextPage: (callType) {
//             // provider.fetchSpareRequestsAtPage(
//             //   provider.spareRequestCurrentPageIndex + 1,
//             //   spareStatusQuery: provider.selectedSpareStatus,
//             //   regionQuery: provider.selectedCity,
//             //   queryText: provider.searchSpareRequestController.text,
//             //   routeQuery: provider.selectedRouteNoForReport != "Route"
//             //       ? provider.selectedRouteNoForReport
//             //       : null,
//             //   fromDate: adminController.fromEnquiryDate,
//             //   toDate: adminController.toEnquiryDate,
//             // );
//           },
//           selectedColor: const Color(0xFF3F9DFF),
//           unselectedColor: Colors.white,
//           borderColor: const Color(0xFF9B9B9B),
//           textColor: const Color(0xFF111111),
//           selectedTextColor: Colors.white,
//         );
//       },
//     );
//   }
// }

// class IconText extends StatelessWidget {
//   final String iconPath;
//   final String text;
//   final double iconWidth;
//   final Color? textColor;
//   final Color? iconColor;

//   const IconText({
//     super.key,
//     required this.iconPath,
//     required this.text,
//     this.iconWidth = 24,
//     this.textColor,
//     this.iconColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Image.asset(
//           iconPath,
//           width: iconWidth,
//           color: iconColor,
//         ),
//         const SizedBox(width: 8),
//         Text(
//           text,
//           style: GoogleFonts.poppins(
//             fontSize: 16,
//             color: textColor ?? black1111,
//           ),
//         ),
//         const SizedBox(width: 16),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../controllers/admin_web_controller.dart';
import '../../models/adminModels.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../customersScreen/customerScreen.dart';
import '../customersScreen/view_exisiting_customer_details.dart';
import '../reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

class ServiceRequestScreen extends StatelessWidget {
  final String adminName;
  final String adminPhone;

  const ServiceRequestScreen(
      {super.key, required this.adminName, required this.adminPhone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Consumer<AdminProvider>(
        builder: (context46, adminPro, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildSpareRequestHeader(context, adminPro),
              const SizedBox(height: 16),
              buildCustomerFiltersRow(context),
              const SizedBox(height: 16),
              buildTableHeader(),
              const SizedBox(height: 16),
              Expanded(
                child: buildCustomersList(context, adminPro),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.bottomCenter,
                child: Consumer<AdminProvider>(builder: (context, va, child) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: va.isLoadingServiceRequestReport
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(color: blue0DED),
                          )
                        : PaginationServiceRequestWidget(),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }

  // ─── Helper: _triggerFetch ───
  void _triggerFetch(
    AdminProvider dbProvider,
    AdminWebProvider adminController,
  ) {
    // debugPrint('');
    // debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    // debugPrint('🔄 [_triggerFetch] CALLED');
    // debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    // debugPrint(
    //     '   📝 queryText    : "${dbProvider.serviceRequestReportSearchQuery.text}"');
    // debugPrint(
    //     '   🔖 statusQuery  : "${dbProvider.selectedServiceRequestStatus}"');
    // debugPrint(
    //     '   🌍 regionQuery  : "${dbProvider.selectedServiceRequestRegion}"');
    // debugPrint(
    //     '   🛣️  routeQuery   : "${dbProvider.selectedServiceRequestRoute}"');
    // debugPrint(
    //     '   👤 customerType : "${dbProvider.selectedServiceRequestCategory}"');
    // debugPrint(
    //     '   💼 saleType     : "${dbProvider.selectedServiceRequestSaleType}"');
    // debugPrint('   📅 fromDate     : ${adminController.fromEnquiryDate}');
    // debugPrint('   📅 toDate       : ${adminController.toEnquiryDate}');
    // debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

    dbProvider.fetchInitialServiceRequestReport(
      queryText: dbProvider.serviceRequestReportSearchQuery.text,
      statusQuery: dbProvider.selectedServiceRequestStatus,
      regionQuery: dbProvider.selectedServiceRequestRegion,
      routeQuery: dbProvider.routeNumberController.text,
      customerTypeQuery: dbProvider.selectedServiceRequestCategory,
      saleTypeQuery: dbProvider.selectedServiceRequestSaleType,
      fromDate: adminController.fromEnquiryDate,
      toDate: adminController.toEnquiryDate,
    );
  }

  Widget buildCustomerFiltersRow(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Consumer2<AdminProvider, AdminWebProvider>(
      builder: (context, dbProvider, adminController, child) {
        List<RegionModel> regions = [
          RegionModel(
              'all',
              'All',
              dbProvider.selectedServiceRequestRegion == null ||
                  dbProvider.selectedServiceRequestRegion == 'Region'),
          ...dbProvider.regionModelList.map((r) => RegionModel(
                r.regionId,
                r.regionName,
                dbProvider.selectedServiceRequestRegion == r.regionName,
              )),
        ];

        return Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: cl000000.withOpacity(0.10),
                spreadRadius: 0,
                blurRadius: 15,
                offset: const Offset(1, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ─── Region chips ───
                    // ...regions.map((region) {
                    //   final isSelected = dbProvider
                    //               .selectedServiceRequestRegion ==
                    //           region.regionName ||
                    //       (region.regionName == 'All' &&
                    //           (dbProvider.selectedServiceRequestRegion == null ||
                    //               dbProvider.selectedServiceRequestRegion ==
                    //                   'Region'));
                    //   return ChoiceChip(
                    //     showCheckmark: false,
                    //     padding: const EdgeInsets.all(11),
                    //     label: Row(
                    //       mainAxisSize: MainAxisSize.min,
                    //       children: [
                    //         Text(
                    //           region.regionName,
                    //           style: GoogleFonts.poppins(
                    //             fontSize: 14,
                    //             color: isSelected
                    //                 ? clFFFFFF
                    //                 : (region.regionName == "All"
                    //                     ? black1111
                    //                     : grey5454),
                    //           ),
                    //         ),
                    //         if (isSelected) const SizedBox(width: 5),
                    //       ],
                    //     ),
                    //     selected: isSelected,
                    //     onSelected: (_) {
                    //       final selectedName = region.regionName == 'All'
                    //           ? 'Region'
                    //           : region.regionName;
                    //       debugPrint('🌍 [Region Chip] → "$selectedName"');
                    //       dbProvider
                    //           .setSelectedServiceRequestRegion(selectedName);
                    //     },
                    //     selectedColor: const Color(0xff2C3F9D),
                    //     backgroundColor: clFFFFFF,
                    //     elevation: 4,
                    //     shadowColor: const Color(0xff0C0C0D).withOpacity(0.15),
                    //     shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(30),
                    //       side: BorderSide(
                    //         width: 1,
                    //         color:
                    //             isSelected ? const Color(0xff2C3F9D) : grey9B9B,
                    //       ),
                    //     ),
                    //   );
                    // }).toList(),

                    // ─── Route dropdown ───
                    SizedBox(
                      width: 210,
                      height: 50,
                      child: CustomDropdownWidget(
                        title: '',
                        showTitle: false,
                        borderColor: grey9B9B,
                        borderRadius: 30,
                        width: 250,
                        label: 'Select Region',
                        textColor: grey5454,
                        fontSize: 16,
                        fontWeight: wt400,

                        selectedValue:
                        dbProvider.selectedServiceRequestRegion == 'Region'
                            ? null
                            : dbProvider.selectedServiceRequestRegion,

                        onChanged: (val) async {
                          final selectedName =
                          val == 'All' ? 'Region' : val!;

                          dbProvider.setSelectedServiceRequestRegion(
                            selectedName,
                          );
                          dbProvider.clearServiceRequestRoute('Route');
                          dbProvider.routeNumberController.clear();
                          await adminController.fetchRoutesByRegion(selectedName);
                        },

                        items: [
                          'All',
                          ...regions
                              .where((e) => e.regionName != 'All')
                              .map((e) => e.regionName)
                              .toList(),
                        ],

                        showShadow: false,
                      ),
                    ),
                    Builder(
                      builder: (context1) {
                        final isRegionSelected = dbProvider.selectedServiceRequestRegion != 'Region' &&
                            dbProvider.selectedServiceRequestRegion != null &&
                            dbProvider.selectedServiceRequestRegion!.isNotEmpty;
                        
                        if (isRegionSelected && adminController.routeNumbersList.isEmpty && !adminController.isRoutesLoading) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            adminController.fetchRoutesByRegion(dbProvider.selectedServiceRequestRegion!);
                          });
                        }
                        
                        return AbsorbPointer(
                          absorbing: !isRegionSelected,
                          child: SizedBox(
                            width: 210,
                            height: 50,
                            child: CustomAutocompleteForRoute(
                              controller: dbProvider.routeNumberController,
                              key: ValueKey('${dbProvider.selectedServiceRequestRegion}_$isRegionSelected'),
                              showTitle: false,
                              title: "",
                              hintText: "Select Routes",
                              hintTextSize: 16,
                              options: adminController.routeNumbersList,
                              onSelected: (String? selection) {
                                if (selection != null) {
                                  dbProvider.setSelectedServiceRequestRoute(selection);
                                }
                              },
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  dbProvider.clearServiceRequestRoute('Route');
                                  dbProvider.routeNumberController.clear();
                                }
                              },
                              borderRadius: 30,
                              borderColor: isRegionSelected ? grey9B9B : Colors.grey[300],
                              backgroundColor: isRegionSelected ? Colors.white : Colors.grey[100],
                              showShadow: isRegionSelected,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      width: 210,
                      height: 50,
                      child: CustomAutocompleteForRoute(
                        key: ValueKey('building_name_${dbProvider.selectedServiceRequestRegion}_${dbProvider.selectedServiceRequestRoute}'),
                        title: '',
                        showTitle: false,
                        borderColor: grey9B9B,
                        borderRadius: 30,
                        width: 250,
                        hintText: 'Building Name',
                        hintTextColor: grey5454,
                        hintTextSize: 16,
                        hintTextWeight: wt400,
                        options: dbProvider.serviceRequestBuildingNameList,
                        controller: dbProvider.serviceRequestBuildingNameController,
                        onSelected: (val) {
                          dbProvider.setSelectedServiceRequestBuildingName(val);
                        },
                        onChanged: (val) {
                          if (val.isEmpty) {
                            dbProvider.setSelectedServiceRequestBuildingName('');
                          }
                        },
                        showShadow: true,
                      ),
                    ),
                    SizedBox(
                      width: 210,
                      height: 50,
                      child: CustomAutocompleteForRoute(
                        key: ValueKey('building_number_${dbProvider.selectedServiceRequestRegion}_${dbProvider.selectedServiceRequestRoute}'),
                        title: '',
                        showTitle: false,
                        borderColor: grey9B9B,
                        borderRadius: 30,
                        width: 250,
                        hintText: 'Building Number',
                        hintTextColor: grey5454,
                        hintTextSize: 16,
                        hintTextWeight: wt400,
                        options: dbProvider.serviceRequestBuildingNumberList,
                        controller: dbProvider.serviceRequestBuildingNumberController,
                        onSelected: (val) {
                          dbProvider.setSelectedServiceRequestBuildingNumber(val);
                        },
                        onChanged: (val) {
                          if (val.isEmpty) {
                            dbProvider.setSelectedServiceRequestBuildingNumber('');
                          }
                        },
                        showShadow: true,
                      ),
                    ),
                    SizedBox(
                      width: 210,
                      height: 50,
                      child: CustomAutocompleteForRoute(
                        key: ValueKey('product_${dbProvider.selectedServiceRequestRegion}_${dbProvider.selectedServiceRequestRoute}'),
                        title: '',
                        showTitle: false,
                        borderColor: grey9B9B,
                        borderRadius: 30,
                        width: 250,
                        hintText: 'Product',
                        hintTextColor: grey5454,
                        hintTextSize: 16,
                        hintTextWeight: wt400,
                        options: dbProvider.serviceRequestProductList,
                        controller: dbProvider.serviceRequestProductController,
                        onSelected: (val) {
                          dbProvider.setSelectedServiceRequestProduct(val);
                        },
                        onChanged: (val) {
                          if (val.isEmpty) {
                            dbProvider.setSelectedServiceRequestProduct('');
                          }
                        },
                        showShadow: true,
                      ),
                    ),

                    // ─── Date range pickers ───
                    // Row(
                    //   mainAxisSize: MainAxisSize.min,
                    //   children: [
                    //     GestureDetector(
                    //       onTap: () async {
                    //         debugPrint('📅 [From Date] Picker opened');
                    //         adminController.selectFromDate(context);
                    //         debugPrint(
                    //             '   ✅ fromDate: ${adminController.fromEnquiryDate}');
                    //         _triggerFetch(dbProvider, adminController);
                    //       },
                    //       child: Container(
                    //         width: width / 8,
                    //         height: 40,
                    //         padding: const EdgeInsets.symmetric(horizontal: 10),
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(30),
                    //           border: Border.all(color: grey9B9B, width: 1),
                    //           boxShadow: const [
                    //             BoxShadow(
                    //               color: Color(0x1A000000),
                    //               offset: Offset(0, 4),
                    //               blurRadius: 10,
                    //               spreadRadius: -2,
                    //             ),
                    //           ],
                    //           color: Colors.white,
                    //         ),
                    //         child: Center(
                    //           child: Row(
                    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               Text_Widget(
                    //                 text: adminController.fromEnquiryDate != null
                    //                     ? DateFormat('dd/MM/yyyy').format(
                    //                         adminController.fromEnquiryDate!)
                    //                     : 'From Date',
                    //                 fontSize: 14,
                    //                 fontweight: wt400,
                    //                 color: grey5454,
                    //               ),
                    //               sizedBoxWT10,
                    //               const Icon(Icons.calendar_month,
                    //                   size: 20, color: black1111),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT10,
                    //     GestureDetector(
                    //       onTap: () async {
                    //         debugPrint('📅 [To Date] Picker opened');
                    //         adminController.selectToDate(context);
                    //         debugPrint(
                    //             '   ✅ toDate: ${adminController.toEnquiryDate}');
                    //         _triggerFetch(dbProvider, adminController);
                    //       },
                    //       child: Container(
                    //         width: width / 8,
                    //         height: 40,
                    //         padding: const EdgeInsets.symmetric(horizontal: 10),
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(30),
                    //           border: Border.all(color: grey9B9B, width: 1),
                    //           boxShadow: const [
                    //             BoxShadow(
                    //               color: Color(0x1A000000),
                    //               offset: Offset(0, 4),
                    //               blurRadius: 10,
                    //               spreadRadius: -2,
                    //             ),
                    //           ],
                    //           color: Colors.white,
                    //         ),
                    //         child: Center(
                    //           child: Row(
                    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               Text_Widget(
                    //                 text: adminController.toEnquiryDate != null
                    //                     ? DateFormat('dd/MM/yyyy').format(
                    //                         adminController.toEnquiryDate!)
                    //                     : 'To Date',
                    //                 fontSize: 14,
                    //                 fontweight: wt400,
                    //                 color: grey5454,
                    //               ),
                    //               sizedBoxWT10,
                    //               const Icon(Icons.calendar_month,
                    //                   size: 20, color: black1111),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    GestureDetector(
                      onTap: () async {
                        debugPrint('📅 [Date Range Picker opened]');
                        await adminController.selectDateFilter(context, fetchEnquiries: false);
                        debugPrint(
                            '✅ fromDate: ${adminController.fromEnquiryDate}');
                        debugPrint(
                            '✅ toDate: ${adminController.toEnquiryDate}');
                        _triggerFetch(dbProvider, adminController);
                      },
                      child: Container(
                        width: 310,
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: grey9B9B, width: 1),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1A000000),
                              offset: Offset(0, 4),
                              blurRadius: 10,

                              spreadRadius: -2,
                            ),
                          ],
                          color: Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text_Widget(
                                text: adminController.fromEnquiryDate != null &&
                                    adminController.toEnquiryDate != null
                                    ? (DateFormat('dd/MM/yyyy').format(
                                    adminController.fromEnquiryDate!) ==
                                    DateFormat('dd/MM/yyyy').format(
                                        adminController.toEnquiryDate!)
                                    ? DateFormat('dd/MM/yyyy').format(
                                    adminController.fromEnquiryDate!)
                                    : '${DateFormat('dd/MM/yyyy').format(adminController.fromEnquiryDate!)} - ${DateFormat('dd/MM/yyyy').format(adminController.toEnquiryDate!)}')
                                    : 'Select Date Range',
                                fontSize: 14,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                            ),
                            sizedBoxWT10,
                            const Icon(
                              Icons.calendar_month,
                              size: 20,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ─── Refresh button ───
                    RefreshButton(
                      onTap: () {
                        debugPrint('🔃 [Refresh/Clear Button] Tapped');

                        dbProvider.clearServiceRequestFilters();
                      },
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              buildStatusTabs(dbProvider, adminController),
            ],
          ),
        );
      },
    );
  }

  Widget buildSpareRequestHeader(BuildContext context, AdminProvider adminPro) {
    return Consumer<AdminWebProvider>(
      builder: (context, adminController, child) {
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Text_Widget(
                text: "Service Requests",
                fontweight: FontWeight.w500,
                fontSize: 22,
              ),
              const Spacer(),
              CustomSearchField(
                controller: adminPro.serviceRequestReportSearchQuery,
                hintText: 'Search here',
              ),
              const SizedBox(width: 15),
              SearchButton(onTap: () {
                debugPrint(
                    '🔍 [Search Button] Tapped — "${adminPro.serviceRequestReportSearchQuery.text}"');
                _triggerFetch(adminPro, adminController);
              }),
              const SizedBox(width: 15),
              Consumer<AdminProvider>(
                builder: (context, adPro, _) {
                  return adPro.isDownloadingAdminServiceRequestReport
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: blue3F9D,
                          ),
                        )
                      : ExcelDownloadButton(
                          onTap: () {
                            debugPrint('📊 [Excel Download] Tapped');
                            adPro.downloadAdminServiceRequestReportAsExcel();
                          },
                        );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildCustomersList(BuildContext context, AdminProvider dbProvider) {
    if (dbProvider.isLoadingServiceRequestReport) {
      debugPrint('⏳ [buildCustomersList] Loading...');
      return const Center(
        child: SizedBox(
          height: 30,
          width: 30,
          child: CircularProgressIndicator(color: blue3F9D),
        ),
      );
    }

    if (dbProvider.filterServiceRequestReportList.isEmpty) {
      debugPrint('⚠️ [buildCustomersList] EMPTY — No data');
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    debugPrint('');
    debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    debugPrint('✅ [buildCustomersList] Data received');
    debugPrint(
        '   📦 Total items  : ${dbProvider.filterServiceRequestReportList.length}');
    debugPrint(
        '   📄 Page index   : ${dbProvider.serviceRequestReportCurrentPageIndex}');
    debugPrint(
        '   📑 Doc count    : ${dbProvider.serviceRequestReportDocCount}');
    debugPrint(
        '   📏 Page size    : ${dbProvider.serviceRequestReportPageSize}');
    debugPrint(
        '   🔖 Status       : "${dbProvider.selectedServiceRequestStatus}"');
    debugPrint(
        '   🌍 Region       : "${dbProvider.selectedServiceRequestRegion}"');
    debugPrint(
        '   🛣️  Route        : "${dbProvider.selectedServiceRequestRoute}"');
    debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

    for (int i = 0; i < dbProvider.filterServiceRequestReportList.length; i++) {
      final c = dbProvider.filterServiceRequestReportList[i];
      debugPrint(
          '   👤 [$i] "${c.customerName}" | 📞 ${c.customerPhone} | 🏢 ${c.buildingName} | 🌍 ${c.region} | 🛣️ ${c.routeNumber}');
    }
    debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

    return ListView.separated(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemCount: dbProvider.filterServiceRequestReportList.length,
      itemBuilder: (context, index) {
        final customer = dbProvider.filterServiceRequestReportList[index];
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: whiteEBEB),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset('assets/web/icons/personWithCircle.png',
                              width: 25),
                          const SizedBox(width: 10),
                          Text(
                            customer.customerName.isNotEmpty
                                ? customer.customerName
                                : 'No Name',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: black0000,
                            ),
                          ),
                          if (customer.customerCode.isNotEmpty ||
                              customer.customerId.isNotEmpty) ...[
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: blue3F9D.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                    color: blue3F9D.withOpacity(0.3)),
                              ),
                              child: Text(
                                customer.customerCode.isNotEmpty
                                    ? customer.customerCode
                                    : customer.customerId,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: blue3F9D,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset('assets/icons/buildingblackicon.png',
                                  width: 25),
                              const SizedBox(width: 10),
                              Text(
                                customer.buildingName.isNotEmpty
                                    ? customer.buildingName
                                    : "-",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: black1111,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset('assets/web/icons/mage_building-b.png',
                                  width: 25),
                              const SizedBox(width: 3),
                              Text(
                                customer.buildingNumber.isNotEmpty
                                    ? customer.buildingNumber
                                    : '-',
                                style: GoogleFonts.poppins(
                                    fontSize: 14, color: black1111),
                              ),
                            ],
                          ),
                          if (customer.spareRequestDate != null)
                            Row(
                              children: [
                                const Icon(Icons.calendar_today,
                                    size: 16, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(
                                  DateFormat('dd MMM yyyy, hh:mm a')
                                      .format(customer.spareRequestDate!),
                                  style: GoogleFonts.poppins(
                                      fontSize: 13, color: black1111),
                                ),
                              ],
                            ),
                          if (customer.spareRequestedBy.isNotEmpty)
                            Row(
                              children: [
                                const Icon(Icons.person_outline,
                                    size: 16, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(
                                  customer.spareRequestedBy,
                                  style: GoogleFonts.poppins(
                                      fontSize: 13, color: black1111),
                                ),
                              ],
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          IconText(
                              iconPath: "assets/icons/call.png",
                              text: customer.customerPhone.isNotEmpty
                                  ? customer.customerPhone
                                  : (customer.customerPhoneNumbers.isNotEmpty
                                      ? customer.customerPhoneNumbers.first
                                      : 'No Phone'),
                              iconWidth: 24),
                          IconText(
                              iconPath: "assets/icons/floor.png",
                              text: customer.floor.isNotEmpty
                                  ? customer.floor
                                  : '-',
                              iconWidth: 24),
                          IconText(
                              iconPath: 'assets/images/bed.png',
                              text: customer.roomNumber.isNotEmpty
                                  ? customer.roomNumber
                                  : '-',
                              iconWidth: 25),
                          IconText(
                              iconPath: 'assets/images/location.png',
                              text: customer.region.isNotEmpty
                                  ? customer.region
                                  : '-',
                              iconWidth: 25,
                              textColor: blue9CFE,
                              iconColor: blue9CFE),
                          IconText(
                              iconPath: 'assets/icons/routeIcon.png',
                              text: customer.routeNumber.isNotEmpty
                                  ? customer.routeNumber
                                  : '-',
                              iconWidth: 25),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (customer.sparePartsList.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Spare Parts:',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: black1111,
                              ),
                            ),
                            const SizedBox(height: 4),
                            ...customer.sparePartsList.map((part) {
                              final name = part['PRODUCT_NAME'] ?? '';
                              final qty = part['REQUESTED_QUANTITY'] ?? 0;
                              final status = part['SPARE_STATUS'] ?? '';

                              Color statusColor = Colors.orange;
                              if (status == 'Approved')
                                statusColor = Colors.green;
                              if (status == 'Used') statusColor = Colors.blue;
                              if (status == 'Rejected')
                                statusColor = Colors.red;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  children: [
                                    // const Icon(Icons.build_outlined,
                                    //     size: 14, color: Colors.grey),
                                    const SizedBox(width: 4),
                                    Text(
                                      '$name x$qty',
                                      style: GoogleFonts.poppins(
                                          fontSize: 12, color: black1111),
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: statusColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        status,
                                        style: GoogleFonts.poppins(
                                          fontSize: 10,
                                          color: statusColor,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ],
                      if (customer.serviceAmount.isNotEmpty || customer.amountDescription.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (customer.serviceAmount.isNotEmpty)
                              Consumer<AdminProvider>(
                                builder: (ctx, v, _) {
                                  final isEditing = v.editingAmountRequestId ==
                                      customer.serviceRequestId;
                                  final controller = v.getAmountController(
                                      customer.serviceRequestId,
                                      customer.serviceAmount);

                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.green.withOpacity(0.07),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: Colors.green.withOpacity(0.25)),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.payments_outlined,
                                            size: 15, color: Colors.green),
                                        const SizedBox(width: 5),
                                        isEditing
                                            ? SizedBox(
                                                width: 90,
                                                height: 28,
                                                child: TextField(
                                                  controller: controller,
                                                  keyboardType: TextInputType.number,
                                                  autofocus: true,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.green,
                                                  ),
                                                  decoration: InputDecoration(
                                                    contentPadding:
                                                        const EdgeInsets.symmetric(
                                                            horizontal: 6,
                                                            vertical: 2),
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(6),
                                                      borderSide: const BorderSide(
                                                          color: Colors.green),
                                                    ),
                                                    focusedBorder: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(6),
                                                      borderSide: const BorderSide(
                                                          color: Colors.green),
                                                    ),
                                                    isDense: true,
                                                    suffixText: 'AED',
                                                    suffixStyle: GoogleFonts.poppins(
                                                        fontSize: 11,
                                                        color: Colors.green),
                                                  ),
                                                ),
                                              )
                                            : Text(
                                                '${customer.serviceAmount} AED',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.green,
                                                ),
                                              ),
                                        const SizedBox(width: 8),
                                        isEditing
                                            ? Row(
                                                children: [
                                                  // Save
                                                  GestureDetector(
                                                    onTap: () async {
                                                      await v.updateServiceAmount(
                                                        context: ctx,
                                                        serviceRequestId:
                                                            customer.serviceRequestId,
                                                        newAmount:
                                                            controller.text.trim(),
                                                      );
                                                    },
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                              vertical: 4),
                                                      decoration: BoxDecoration(
                                                        color: Colors.green,
                                                        borderRadius:
                                                            BorderRadius.circular(6),
                                                      ),
                                                      child: v.isUpdatingAmount
                                                          ? const SizedBox(
                                                              height: 14,
                                                              width: 14,
                                                              child:
                                                                  CircularProgressIndicator(
                                                                strokeWidth: 2,
                                                                color: Colors.white,
                                                              ),
                                                            )
                                                          : Text(
                                                              'Save',
                                                              style:
                                                                  GoogleFonts.poppins(
                                                                fontSize: 11,
                                                                color: Colors.white,
                                                                fontWeight:
                                                                    FontWeight.w600,
                                                              ),
                                                            ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 6),
                                                  // Cancel
                                                  GestureDetector(
                                                    onTap: () => v.cancelEditAmount(),
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                              vertical: 4),
                                                      decoration: BoxDecoration(
                                                        color: Colors.red
                                                            .withOpacity(0.1),
                                                        borderRadius:
                                                            BorderRadius.circular(6),
                                                        border: Border.all(
                                                            color: Colors.red
                                                                .withOpacity(0.4)),
                                                      ),
                                                      child: Text(
                                                        'Cancel',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 11,
                                                          color: Colors.red,
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : customer.spareStatus == 'Pending'
                                                ? GestureDetector(
                                                    onTap: () => v.startEditAmount(
                                                        customer.serviceRequestId),
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(4),
                                                      decoration: BoxDecoration(
                                                        color: Colors.green
                                                            .withOpacity(0.1),
                                                        borderRadius:
                                                            BorderRadius.circular(6),
                                                      ),
                                                      child: const Icon(Icons.edit,
                                                          size: 13,
                                                          color: Colors.green),
                                                    ),
                                                  )
                                                : const SizedBox(),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            if (customer.amountDescription.isNotEmpty) ...[
                              const SizedBox(width: 10),
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: Colors.grey.withOpacity(0.2)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.description_outlined,
                                          size: 14, color: Colors.grey),
                                      const SizedBox(width: 5),
                                      Flexible(
                                        child: Text(
                                          customer.amountDescription,
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: black1111,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      if (customer.rejectedReason.isNotEmpty || customer.spareStatus == 'Rejected') ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.red.withOpacity(0.25)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.cancel_outlined,
                                  size: 15, color: Colors.red),
                              const SizedBox(width: 6),
                              Flexible(
                                child: RichText(
                                  text: TextSpan(
                                    style: GoogleFonts.poppins(
                                        fontSize: 12, color: Colors.red.shade800),
                                    children: [
                                      const TextSpan(
                                        text: "Rejected Reason: ",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600),
                                      ),
                                      TextSpan(
                                        text: customer.rejectedReason.isNotEmpty
                                            ? customer.rejectedReason
                                            : "No reason specified",
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ]),
                ),
                Column(
                  children: [
                    const SizedBox(height: 10),
                    const SizedBox(height: 25),
                    Row(
                      children: [
                        Image.asset('assets/whatsAppButton.png', scale: 2.5),
                        const SizedBox(width: 8),
                        Image.asset('assets/callButton.png', scale: 2.5),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Consumer<AdminProvider>(builder: (ctx, v, child) {
                      final isCurrentItemProcessing =
                          v.processingSpareRequestId ==
                              customer.serviceRequestId;
                      final isApproving = isCurrentItemProcessing &&
                          v.processingSpareAction == 'Approve';
                      final isRejecting = isCurrentItemProcessing &&
                          v.processingSpareAction == 'Reject';

                      return v.selectedServiceRequestStatus == 'Pending'
                          ? Row(
                              children: [
                                _actionButton(
                                  "Reject",
                                  const Color(0xffFF3B30),
                                  isLoading: isRejecting,
                                  onPressed: isCurrentItemProcessing
                                      ? null
                                      : () {
                                          showRejectReasonDialog(
                                            context: context,
                                            onConfirm: (reason) async {
                                              await v.rejectSpareRequest(
                                                context: context,
                                                serviceRequestId:
                                                    customer.serviceRequestId,
                                                rejectedReason: reason,
                                              );
                                              await Future.delayed(
                                                  const Duration(
                                                      milliseconds: 500));
                                              v.fetchInitialServiceRequestReport(
                                                statusQuery:
                                                    v.selectedServiceRequestStatus,
                                                regionQuery:
                                                    v.selectedServiceRequestRegion,
                                                routeQuery:
                                                    v.selectedServiceRequestRoute,
                                              );
                                            },
                                          );
                                        },
                                ),
                                const SizedBox(width: 16),
                                _actionButton(
                                  "Approve",
                                  const Color(0xff34C759),
                                  isLoading: isApproving,
                                  onPressed: isCurrentItemProcessing
                                      ? null
                                      : () {
                                          showConfirmationDialog(
                                            context: context,
                                            title: "Approve Request",
                                            message:
                                                "Are you sure you want to approve this request?",
                                            confirmText: "Approve",
                                            confirmColor:
                                                const Color(0xff34C759),
                                            onConfirm: () async {
                                              await v.approveSpareRequest(
                                                context: context,
                                                serviceRequestId:
                                                    customer.serviceRequestId,
                                              );
                                              await Future.delayed(
                                                  const Duration(
                                                      milliseconds: 800));
                                              v.fetchInitialServiceRequestReport(
                                                statusQuery:
                                                    v.selectedServiceRequestStatus,
                                                regionQuery:
                                                    v.selectedServiceRequestRegion,
                                                routeQuery:
                                                    v.selectedServiceRequestRoute,
                                              );
                                            },
                                          );
                                        },
                                ),
                              ],
                            )
                          : const SizedBox();
                    }),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
//  CONFIRMATION DIALOG
// ─────────────────────────────────────────────
Future<void> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmText,
  required Color confirmColor,
  required VoidCallback onConfirm,
}) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              debugPrint('🚫 [Dialog] Cancelled — "$title"');
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: confirmColor),
            onPressed: () {
              debugPrint('✅ [Dialog] Confirmed — "$title"');
              Navigator.pop(context);
              onConfirm();
            },
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
}

Future<void> showRejectReasonDialog({
  required BuildContext context,
  required Function(String reason) onConfirm,
}) async {
  final TextEditingController reasonController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Text(
          "Reject Service Request",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: const Color(0xffFF3B30),
          ),
        ),
        content: SizedBox(
          width: 420,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Please enter the reason for rejecting this spare parts request:",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: reasonController,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter a rejection reason";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Enter rejection reason...",
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                    contentPadding: const EdgeInsets.all(12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xffFF3B30)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              "Cancel",
              style: GoogleFonts.poppins(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffFF3B30),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                final reason = reasonController.text.trim();
                Navigator.pop(ctx);
                onConfirm(reason);
              }
            },
            child: Text(
              "Reject Request",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
    },
  );
}

// ─────────────────────────────────────────────
//  STATUS TABS
// ─────────────────────────────────────────────
Widget buildStatusTabs(AdminProvider p, AdminWebProvider adminController) {
  return Row(
    children: [
      _statusChip(
        "Pending",
        p.totalPages,
        p.selectedServiceRequestStatus == 'Pending',
        () {
          debugPrint('🔖 [Status Tab] → "Pending"');
          p.setSelectedServiceRequestStatus('Pending');
        },
      ),
      _statusChip(
        "Approved",
        p.totalPages,
        p.selectedServiceRequestStatus == 'Approved',
        () {
          debugPrint('🔖 [Status Tab] → "Approved"');
          p.setSelectedServiceRequestStatus('Approved');
        },
      ),
      _statusChip(
        "Rejected",
        p.totalPages,
        p.selectedServiceRequestStatus == 'Rejected',
        () {
          debugPrint('🔖 [Status Tab] → "Rejected"');
          p.setSelectedServiceRequestStatus('Rejected');
        },
      ),
    ],
  );
}

Widget _statusChip(String label, int count, bool selected, VoidCallback onTap) {
  return InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(right: 10),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9.5),
      decoration: BoxDecoration(
        color: selected ? blue3F9D : greyF3F3,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        "$label",
        style: GoogleFonts.poppins(
          fontSize: 13,
          color: selected ? clFFFFFF : black1111,
        ),
      ),
    ),
  );
}

// ─────────────────────────────────────────────
//  PAGINATION WIDGET
// ─────────────────────────────────────────────
class PaginationServiceRequestWidget extends StatelessWidget {
  const PaginationServiceRequestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, AdminWebProvider>(
      builder: (context, provider, adminController, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.serviceRequestReportDocCount,
          pageSize: provider.serviceRequestReportPageSize,
          currentPageIndex: provider.serviceRequestReportCurrentPageIndex,
          isLoading: provider.isLoadingServiceRequestReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            debugPrint('📄 [Pagination] Selected page: $pageIndex');
            provider.fetchServiceRequestReportAtPage(pageIndex);
          },
          onPreviousPage: () {
            final prev = provider.serviceRequestReportCurrentPageIndex - 1;
            debugPrint('⬅️ [Pagination] Previous → $prev');
            provider.fetchServiceRequestReportAtPage(prev);
          },
          onNextPage: (callType) {
            final next = provider.serviceRequestReportCurrentPageIndex + 1;
            debugPrint('➡️ [Pagination] Next → $next');
            provider.fetchServiceRequestReportAtPage(next);
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
//  SHARED WIDGETS
// ─────────────────────────────────────────────
Widget _actionButtonNew(String text, Color arrowColor,
    {required VoidCallback onPressed}) {
  return InkWell(
    onTap: onPressed,
    borderRadius: BorderRadius.circular(30),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xffF3F3F3),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87)),
          const SizedBox(width: 10),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black87),
        ],
      ),
    ),
  );
}

Widget _actionButton(String text, Color color,
    {required void Function()? onPressed, bool isLoading = false}) {
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      foregroundColor: color,
      side: BorderSide(color: color),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    onPressed: isLoading ? null : onPressed,
    child: isLoading
        ? SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: color,
            ),
          )
        : Text(text),
  );
}

class IconText extends StatelessWidget {
  final String iconPath;
  final String text;
  final double iconWidth;
  final Color? textColor;
  final Color? iconColor;

  const IconText({
    super.key,
    required this.iconPath,
    required this.text,
    this.iconWidth = 24,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          iconPath,
          width: iconWidth,
          color: iconColor,
          errorBuilder: (context, error, stackTrace) =>
              Icon(Icons.info_outline, size: iconWidth, color: iconColor ?? Colors.grey),
        ),
        const SizedBox(width: 8),
        Text(text,
            style: GoogleFonts.poppins(
                fontSize: 14, color: textColor ?? black1111)),
        const SizedBox(width: 16),
      ],
    );
  }
}
