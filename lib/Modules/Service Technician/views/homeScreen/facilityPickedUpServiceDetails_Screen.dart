// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
// import 'package:riviere/Modules/Service%20Technician/views/homeScreen/spareParts.dart';
// import 'package:riviere/Providers/MainProvider.dart';

// import '../../../../Constants/SizedBox.dart';
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Models/productModel.dart';
// import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../Salesman/controllers/ServiceRequestControllers.dart';
// import '../../../Salesman/controllers/salesManProvider.dart';
// import '../../../Salesman/controllers/serviceAgreementController.dart';
// import '../../../Salesman/models/serviceRequestSalesman.dart';
// import '../../controllers/serviceTech_Provider.dart';

// class ServiceDetailsScreen2 extends StatelessWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//   String from;
//   final ServiceRequestSalesMan request;
//   ServiceDetailsScreen2(
//       {super.key,
//       required this.userName,
//       required this.userId,
//       required this.userRouteNumber,
//       required this.userRegion,
//       required this.userPhone,
//       required this.userDesignation,
//       required this.userRegionId,
//       required this.userPhoto,
//       required this.from,
//       required this.request});

//   @override
//   Widget build(BuildContext context) {
//     print("🔵 ServiceDetailsScreen2 BUILD called");

//     print(from);
//     print("fgdgdfgdg");

//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }

//     final SerTechPro = Provider.of<ServiceTechProvider>(context, listen: false);
//     final serviceReqPro =
//         Provider.of<Servicerequestcontrollers>(context, listen: false);
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//         backgroundColor: whiteF4F4,
//         appBar: Appbar_Widget(
//           title: "Service  Details",
//           fontSize: 16,
//           fontWeight: wt500,
//           onBackPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         body: SingleChildScrollView(
//           // keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//           child: Padding(
//             padding: EdgeInsets.only(
//               left: 16,
//               right: 16,
//               top: 16,
//               bottom: MediaQuery.of(context).viewInsets.bottom + 100,
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.3),
//                             spreadRadius: 2,
//                             blurRadius: 5,
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Top row with ID and status
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 8, vertical: 8),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(
//                                   child: Text_Widget(
//                                     text: request.serialNumber,
//                                     fontSize: font16,
//                                     textOverflow: TextOverflow.ellipsis,
//                                     maxLine: 2,
//                                     color: blue2C3F,
//                                     fontweight: wt600,
//                                   ),
//                                 ),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 13, vertical: 6),
//                                       decoration: BoxDecoration(
//                                         color: yellowFFCC00.withOpacity(0.06),
//                                         borderRadius: BorderRadius.circular(18),
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           const Text_Widget(
//                                             text: 'Picked Up',
//                                             fontSize: 12,
//                                             fontweight: FontWeight.w400,
//                                             color: yellowFFCC00,
//                                           ),
//                                           sizedBoxWT3,
//                                           Image.asset(
//                                             "assets/images/pickupVan.png",
//                                             scale: 3.5,
//                                             color: yellowFFCC00,
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       formatDate(request.pickedupDate),
//                                       style: GoogleFonts.poppins(
//                                           color: Colors.grey, fontSize: 10),
//                                     ),
//                                   ],
//                                 )
//                               ],
//                             ),
//                           ),

//                           // Details Row
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   height: 100,
//                                   width: 100,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(color: grey.shade100),
//                                     borderRadius: BorderRadius.circular(19),
//                                     image: DecorationImage(
//                                       image: request.serviceProductImage !=
//                                                   null &&
//                                               request.serviceProductImage!
//                                                   .isNotEmpty
//                                           ? NetworkImage(
//                                               request.serviceProductImage!)
//                                           : const AssetImage(
//                                                   'assets/images/cooler.jpg')
//                                               as ImageProvider,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 8),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text_Widget(
//                                         text: request.complaintTitle,
//                                         color: blue8ED0,
//                                         fontweight: FontWeight.w600,
//                                         fontSize: 16,
//                                       ),
//                                       Text_Widget(
//                                         text: request.customerType,
//                                         color: Colors.black,
//                                         fontweight: FontWeight.w500,
//                                         fontSize: 10,
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Text_Widget(
//                                         text: request.complaintDetails,
//                                         fontSize: 12,
//                                         fontweight: wt400,
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Text(
//                                         formatDate(request.createdDate),
//                                         style: const TextStyle(
//                                             color: Colors.grey, fontSize: 12),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Consumer<ServiceTechProvider>(
//                                         builder: (context, serTech, _) {
//                                           if (serTech.fetchedSaleDate == null)
//                                             return const SizedBox.shrink();
//                                           return Text(
//                                             'Purchased on : ${DateFormat('dd-MM-yyyy').format(serTech.fetchedSaleDate!)}',
//                                             style: const TextStyle(
//                                                 color: Colors.grey,
//                                                 fontSize: 11),
//                                           );
//                                         },
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 10, vertical: 8),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(42),
//                                 color: const Color.fromARGB(125, 244, 244, 245),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 7, horizontal: 13),
//                               child: Column(
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text_Widget(
//                                               text: request.customerName,
//                                               color: black0000,
//                                               fontweight: wt400,
//                                               fontSize: font10),
//                                           sizedBoxHT3,
//                                           Text_Widget(
//                                             text: request.customerPhone,
//                                             fontweight: wt400,
//                                             fontSize: font10,
//                                             color: grey5A5A,
//                                           ),
//                                         ],
//                                       ),
//                                       Consumer<ServiceTechProvider>(
//                                           builder: (context1, value1, child) {
//                                         return Expanded(
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.end,
//                                             children: [
//                                               InkWell(
//                                                 onTap: () {
//                                                   print(
//                                                       'whatapp Button clicked');
//                                                   whatsappLaunch(
//                                                       number:
//                                                           request.customerPhone,
//                                                       message: '');
//                                                 },
//                                                 child: Image.asset(
//                                                   'assets/whatsAppButton.png',
//                                                   scale: 2.50,
//                                                 ),
//                                               ),
//                                               sizedBoxWT10,
//                                               InkWell(
//                                                 onTap: () {
//                                                   value1.launchPhoneDialer();
//                                                   print('call Button clicked');
//                                                 },
//                                                 child: Image.asset(
//                                                   'assets/callButton.png',
//                                                   scale: 2.30,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         );
//                                       }),
//                                     ],
//                                   ),
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: [
//                                       // SizedBox(
//                                       //   width:width/5,
//                                       //   child: Text_Widget(
//                                       //     text: request.buildingno,
//                                       //     fontweight: wt400,
//                                       //     fontSize: font10,
//                                       //     color: grey5A5A,
//                                       //   ),
//                                       // ),
//                                       sizedBoxHT3,
//                                       SizedBox(
//                                         width: width / 2,
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/location.png",
//                                                   scale: 4.5,
//                                                   color: grey5454,
//                                                 ),
//                                                 const SizedBox(
//                                                   width: 2,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: request.region,
//                                                   fontweight: wt400,
//                                                   fontSize: font10,
//                                                   color: grey5454,
//                                                 ),
//                                               ],
//                                             ),

//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/routeimg.png",
//                                                   scale: 4.5,
//                                                   color: grey5454,
//                                                 ),
//                                                 const SizedBox(
//                                                   width: 2,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: request.routeno,
//                                                   fontweight: wt400,
//                                                   fontSize: font10,
//                                                   color: grey5454,
//                                                 ),
//                                               ],
//                                             ),
//                                             // Row(
//                                             //   children: [
//                                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                                             //     const SizedBox(width: 2,),
//                                             //     Text_Widget(
//                                             //       text: 'Rahman Ali',
//                                             //       fontweight: wt400,
//                                             //       fontSize: font10,
//                                             //       color: grey5454,
//                                             //     ),
//                                             //
//                                             //   ],
//                                             // ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 16,
//                     ),
//                     from == 'Facility'
//                         ? Container(
//                             width: width,
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(22),
//                                 color: whiteFFFF),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 const Text_Widget(
//                                   text: "Add Estimate Date & Time",
//                                   fontSize: 14,
//                                   fontweight: FontWeight.w600,
//                                   color: black1111,
//                                 ),
//                                 const SizedBox(
//                                   height: 20,
//                                 ),
//                                 const Padding(
//                                   padding: EdgeInsets.only(left: 2),
//                                   child: Align(
//                                     alignment: Alignment.centerLeft,
//                                     child: Text_Widget(
//                                       text: "Date",
//                                       fontSize: 14,
//                                       fontweight: FontWeight.w400,
//                                       color: grey9B9B,
//                                     ),
//                                   ),
//                                 ),
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Container(
//                                       height: 43,
//                                       width: width / 1.5,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(12),
//                                         color: greyEBEB,
//                                       ),
//                                       child: TextFormField(
//                                         controller:
//                                             SerTechPro.selectedDateController,
//                                         decoration: InputDecoration(
//                                           hintText: "Set Date",
//                                           hintStyle: GoogleFonts.poppins(
//                                             fontWeight: FontWeight.w400,
//                                             fontSize: 14,
//                                             color: grey9B9B,
//                                           ),
//                                           border: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                           enabledBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                           focusedBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                           disabledBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     InkWell(
//                                       onTap: () => SerTechPro.selectDate(
//                                           context, 'Picked'),
//                                       child: Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 9.5, horizontal: 11),
//                                         decoration: BoxDecoration(
//                                           color: greyEBEB,
//                                           borderRadius:
//                                               BorderRadius.circular(10),
//                                         ),
//                                         child: const Center(
//                                             child: Icon(
//                                           Icons.calendar_month_outlined,
//                                           color: black1111,
//                                           size: 24,
//                                         )),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 10,
//                                 ),
//                                 const Padding(
//                                   padding: EdgeInsets.only(left: 2),
//                                   child: Align(
//                                     alignment: Alignment.centerLeft,
//                                     child: Text_Widget(
//                                       text: "Service Time",
//                                       fontSize: 14,
//                                       fontweight: FontWeight.w400,
//                                       color: grey9B9B,
//                                     ),
//                                   ),
//                                 ),
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Container(
//                                       height: 43,
//                                       width: width / 1.5,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(12),
//                                         color: greyEBEB,
//                                       ),
//                                       child: TextFormField(
//                                         controller:
//                                             SerTechPro.selectedTimeController,
//                                         decoration: InputDecoration(
//                                           hintText: "Set Time",
//                                           hintStyle: GoogleFonts.poppins(
//                                             fontWeight: FontWeight.w400,
//                                             fontSize: 14,
//                                             color: grey9B9B,
//                                           ),
//                                           border: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                           enabledBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                           focusedBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                           disabledBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                                 color: Colors
//                                                     .transparent), // Remove border here
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     InkWell(
//                                       onTap: () =>
//                                           SerTechPro.selectTime(context),
//                                       child: Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 9.5, horizontal: 11),
//                                         decoration: BoxDecoration(
//                                           color: greyEBEB,
//                                           borderRadius:
//                                               BorderRadius.circular(10),
//                                         ),
//                                         child: Center(
//                                             child: Image.asset(
//                                           "assets/icons/updateTimeIcon (2).png",
//                                           scale: 2.8,
//                                           color: black1111,
//                                         )),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           )
//                         : Container(
//                             width: width,
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: whiteFFFF,
//                               borderRadius: BorderRadius.circular(22),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: Alignment.topLeft,
//                                   child: Text_Widget(
//                                     text: 'Service Charge',
//                                     fontSize: 14,
//                                     fontweight: FontWeight.w600,
//                                     color: blue2C3F,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),

//                                 //— List of added charges ————————————————
//                                 Consumer<Servicerequestcontrollers>(
//                                   builder: (context, serReq, _) {
//                                     return Column(
//                                       children: List.generate(
//                                           serReq.serviceCharges.length,
//                                           (index) {
//                                         final service =
//                                             serReq.serviceCharges[index];
//                                         return Padding(
//                                           padding:
//                                               const EdgeInsets.only(bottom: 12),
//                                           child: Row(
//                                             children: [
//                                               // service name
//                                               SizedBox(
//                                                 width: width / 2,
//                                                 child: Text_Widget(
//                                                   text: service['SERVICE_NAME'],
//                                                   fontSize: 14,
//                                                   fontweight: FontWeight.w400,
//                                                   color: black1111,
//                                                 ),
//                                               ),
//                                               SizedBox(
//                                                 width: 10,
//                                               ),
//                                               Text_Widget(
//                                                 text:
//                                                     '${service['SERVICE_AMOUNT']} AED',
//                                                 fontSize: 14,
//                                                 fontweight: FontWeight.w600,
//                                                 color: blue2C3F,
//                                               ),
//                                               const SizedBox(width: 10),
//                                               // delete icon
//                                               InkWell(
//                                                 onTap: () {
//                                                   serReq.removeServiceCharge(
//                                                       index);
//                                                 },
//                                                 child: const Icon(
//                                                     Icons.delete_outline,
//                                                     size: 20,
//                                                     color: grey9B9B),
//                                               ),
//                                             ],
//                                           ),
//                                         );
//                                       }),
//                                     );
//                                   },
//                                 ),

//                                 //— Input row ——————————————————————————
//                                 Consumer<Servicerequestcontrollers>(
//                                     builder: (context, serReq, _) {
//                                   return Row(
//                                     children: [
//                                       Expanded(
//                                         flex: 2,
//                                         child: Container(
//                                           height: 43,
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             color: greyEBEB,
//                                           ),
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 12),
//                                           child: TextFormField(
//                                             controller:
//                                                 serReq.serviceNameController,
//                                             decoration: InputDecoration(
//                                               hintText: 'Type Service',
//                                               hintStyle: GoogleFonts.poppins(
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w400,
//                                                   color: grey9B9B),
//                                               border: InputBorder.none,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 8),
//                                       // amount field
//                                       Expanded(
//                                         child: Container(
//                                           height: 43,
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             color: greyEBEB,
//                                           ),
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 12),
//                                           child: TextFormField(
//                                             controller:
//                                                 serReq.serviceAmountController,
//                                             keyboardType: TextInputType.number,
//                                             decoration: InputDecoration(
//                                               hintText: 'Enter Amount',
//                                               hintStyle: GoogleFonts.poppins(
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w200,
//                                                   color: grey9B9B),
//                                               border: InputBorder.none,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 8),
//                                       // add button
//                                       Consumer<Servicerequestcontrollers>(
//                                           builder: (context, serReq, _) {
//                                         return InkWell(
//                                           onTap: () {
//                                             serReq.addServiceChargeToUI(
//                                                 serReq
//                                                     .serviceNameController.text,
//                                                 serReq.serviceAmountController
//                                                     .text);
//                                           },
//                                           child: Container(
//                                             height: 43,
//                                             width: 43,
//                                             decoration: BoxDecoration(
//                                               // your brand colour
//                                               borderRadius:
//                                                   BorderRadius.circular(12),
//                                             ),
//                                             child: const Icon(Icons.add,
//                                                 color: Colors.black),
//                                           ),
//                                         );
//                                       }),
//                                     ],
//                                   );
//                                 }),

//                                 const SizedBox(height: 16),
//                                 //— Divider
//                                 const Divider(height: 1, color: greyEBEB),
//                                 const SizedBox(height: 12),

//                                 //— Total amount row ————————————————
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const Text_Widget(
//                                       text: 'Total Amount',
//                                       fontSize: 14,
//                                       fontweight: FontWeight.w600,
//                                       color: black1111,
//                                     ),
//                                     Consumer<Servicerequestcontrollers>(
//                                       builder: (context, serReq, _) {
//                                         return Text_Widget(
//                                           text:
//                                               '${serReq.totalAmount.toStringAsFixed(2)} AED',
//                                           fontSize: 14,
//                                           fontweight: FontWeight.w600,
//                                           color: black1111,
//                                         );
//                                       },
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                     const SizedBox(height: 20),
//                     Consumer2<ServiceTechProvider, Servicerequestcontrollers>(
//                       builder: (context, serTech, serviceReqPro, _) {
//                         final isFullyRejected =
//                             serviceReqPro.isSparePartsFullyRejected;
//                         print(
//                             "🟡 UI rebuild — isFullyRejected: $isFullyRejected");

//                         print(
//                             "🟡 UI rebuild — isFullyRejected: $isFullyRejected");
//                         print(
//                             "🟡 UI rebuild — isSparePartsRequested: ${serviceReqPro.isSparePartsRequested}");
//                         return Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             InkWell(
//                               onTap: serTech.selectedSpareParts.isNotEmpty ||
//                                       serTech.isSparePartsOpen ||
//                                       (serviceReqPro.isSparePartsRequested &&
//                                           !isFullyRejected)
//                                   ? null
//                                   : () => serTech.toggleMarkDamage(),
//                               child: Opacity(
//                                 opacity: serTech
//                                             .selectedSpareParts.isNotEmpty ||
//                                         serTech.isSparePartsOpen ||
//                                         (serviceReqPro.isSparePartsRequested &&
//                                             !isFullyRejected)
//                                     ? 0.4
//                                     : 1.0,
//                                 child: Container(
//                                   width: double.infinity,
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 12, horizontal: 16),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(12),
//                                     color: whiteFAFA,
//                                     border:
//                                         Border.all(color: black0000, width: 1),
//                                   ),
//                                   child: const Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                         text: "Mark Damage",
//                                         fontSize: 14,
//                                         fontweight: FontWeight.w500,
//                                         color: black0000,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             if (serTech.isDamageMarked) ...[
//                               const SizedBox(height: 12),
//                               const Padding(
//                                 padding: EdgeInsets.only(left: 2, bottom: 6),
//                                 child: Text_Widget(
//                                   text: "Damage Reason",
//                                   fontSize: 14,
//                                   fontweight: FontWeight.w400,
//                                   color: black0000,
//                                 ),
//                               ),
//                               Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(12),
//                                   color: whiteFAFA,
//                                 ),
//                                 child: TextFormField(
//                                   controller: serTech.damageReasonController,
//                                   maxLines: 3,
//                                   decoration: InputDecoration(
//                                     hintText: "Describe the damage...",
//                                     hintStyle: GoogleFonts.poppins(
//                                       fontWeight: FontWeight.w400,
//                                       fontSize: 14,
//                                       color: black0000,
//                                     ),
//                                     contentPadding: const EdgeInsets.all(12),
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(12),
//                                       borderSide:
//                                           const BorderSide(color: black0000),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(12),
//                                       borderSide:
//                                           const BorderSide(color: black0000),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(12),
//                                       borderSide: BorderSide(
//                                           color: Colors.red.shade200),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ],
//                         );
//                       },
//                     ),
//                     sizedBoxHT10,
//                     Consumer2<ServiceTechProvider, Servicerequestcontrollers>(
//                       builder: (context, serTech, serviceReqPro, _) {
//                         final bool isFullyRejected =
//                             serviceReqPro.isSparePartsFullyRejected;
//                         final bool isRequested =
//                             serviceReqPro.isSparePartsRequested;
//                         final bool isDamage = serTech.isDamageMarked;

//                         final bool isLocked =
//                             isFullyRejected || isRequested || isDamage;

//                         return Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             if (serTech.selectedSpareParts.isNotEmpty) ...[
//                               Wrap(
//                                 spacing: 6,
//                                 runSpacing: 6,
//                                 children:
//                                     serTech.selectedSpareParts.map((entry) {
//                                   final part = entry.key;
//                                   final qty = entry.value;
//                                   return Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 10, vertical: 6),
//                                     decoration: BoxDecoration(
//                                       color: blue2C3F,
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Text(
//                                           '${part.productName} x$qty',
//                                           style: const TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                             color: whiteFFFF,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         // Request send cheythittillel mathrame remove option kodukku
//                                         if (!isRequested)
//                                           GestureDetector(
//                                             onTap: () =>
//                                                 serTech.removeSparePart(part),
//                                             child: const Icon(Icons.close,
//                                                 size: 14, color: whiteFFFF),
//                                           ),
//                                       ],
//                                     ),
//                                   );
//                                 }).toList(),
//                               ),
//                               const SizedBox(height: 8),
//                             ],

//                             // ── Spare Parts Selection Button ──
//                             InkWell(
//                               onTap: () async {
//                                 print(
//                                     "-----------------------------------------");
//                                 print("DEBUG: InkWell Clicked!");

//                                 if (serTech.isDamageMarked) {
//                                   print(
//                                       "DEBUG: Blocked - isDamageMarked is TRUE");
//                                   return;
//                                 }
//                                 if (serviceReqPro.isSparePartsRequested) {
//                                   print(
//                                       "DEBUG: Blocked - isSparePartsRequested is TRUE");
//                                   return;
//                                 }

//                                 print(
//                                     "DEBUG: Local checks passed. Fetching from Firestore...");

//                                 try {
//                                   final doc = await FirebaseFirestore.instance
//                                       .collection('SERVICE_REQUEST')
//                                       .doc(request.serviceRequestId)
//                                       .get();

//                                   if (doc.exists) {
//                                     final data = doc.data();
//                                     final spareStatus =
//                                         data?['SPARE_STATUS'] ?? '';

//                                     print(
//                                         "DEBUG: Service Request ID: ${request.serviceRequestId}");
//                                     print(
//                                         "DEBUG: Current SPARE_STATUS in DB: '$spareStatus'");

//                                     if (spareStatus.toString().toLowerCase() ==
//                                         'rejected') {
//                                       print(
//                                           "DEBUG: Hard Block - Status is 'rejected'. Navigation cancelled.");

//                                       if (context.mounted) {
//                                         ScaffoldMessenger.of(context)
//                                             .showSnackBar(
//                                           const SnackBar(
//                                             content: Text(
//                                                 "Spare parts request rejected. Cannot navigate."),
//                                             backgroundColor: Colors.red,
//                                           ),
//                                         );
//                                       }
//                                       return;
//                                     }
//                                   } else {
//                                     print(
//                                         "DEBUG: Document NOT FOUND in Firestore for ID: ${request.serviceRequestId}");
//                                   }

//                                   print(
//                                       "DEBUG: All checks passed. Navigating to SparePartsPage...");

//                                   serTech.clearSparePartsSearch();
//                                   if (serTech.sparePartsList.isEmpty) {
//                                     serTech.fetchSpareParts(context);
//                                   }

//                                   if (context.mounted) {
//                                     Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (_) => const SparePartsPage(),
//                                       ),
//                                     );
//                                   }
//                                 } catch (e) {
//                                   print("DEBUG: Firestore Error: $e");
//                                 }
//                                 print(
//                                     "-----------------------------------------");
//                               },
//                               child: Opacity(
//                                 opacity: (serTech.isDamageMarked ||
//                                         serviceReqPro.isSparePartsRequested ||
//                                         serviceReqPro.isSparePartsFullyRejected)
//                                     ? 0.4
//                                     : 1.0,
//                                 child: Container(
//                                   width: double.infinity,
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 12, horizontal: 16),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(12),
//                                     color: whiteFAFA,
//                                     border: Border.all(
//                                       color: (serviceReqPro
//                                               .isSparePartsFullyRejected)
//                                           ? Colors.red.withOpacity(0.5)
//                                           : black0000,
//                                       width: 1,
//                                     ),
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text(
//                                         serviceReqPro.isSparePartsFullyRejected
//                                             ? "Spare Parts (Rejected)"
//                                             : (serTech
//                                                     .selectedSpareParts.isEmpty
//                                                 ? "Spare Parts"
//                                                 : "${serTech.selectedSpareParts.length} selected"),
//                                         style: TextStyle(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w500,
//                                           color: serviceReqPro
//                                                   .isSparePartsFullyRejected
//                                               ? Colors.grey
//                                               : black0000,
//                                         ),
//                                       ),
//                                       Icon(
//                                         Icons.arrow_forward_ios,
//                                         color: serviceReqPro
//                                                 .isSparePartsFullyRejected
//                                             ? Colors.grey
//                                             : black0000,
//                                         size: 16,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             )
//                           ],
//                         );
//                       },
//                     ),
//                     sizedBoxHT10,
//                     Consumer<Servicerequestcontrollers>(
//                       builder: (context, serviceReqPro, _) {
//                         if (!serviceReqPro.isSparePartsRequested)
//                           return const SizedBox.shrink();

//                         return FutureBuilder<DocumentSnapshot>(
//                           future: FirebaseFirestore.instance
//                               .collection('SERVICE_REQUEST')
//                               .doc(request.serviceRequestId)
//                               .get(),
//                           builder: (context, snapshot) {
//                             if (!snapshot.hasData)
//                               return const SizedBox.shrink();

//                             final data =
//                                 snapshot.data!.data() as Map<String, dynamic>?;
//                             final sparePartsList =
//                                 data?['SPARE_PARTS_LIST'] as List<dynamic>? ??
//                                     [];

//                             final approvedParts = sparePartsList
//                                 .map((e) => Map<String, dynamic>.from(e))
//                                 .where((part) =>
//                                     part['SPARE_STATUS'] == 'Approved' ||
//                                     part['SPARE_STATUS'] == 'Used')
//                                 .toList();

//                             if (approvedParts.isEmpty)
//                               return const SizedBox.shrink();

//                             return Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   "Spare Parts",
//                                   style: TextStyle(
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w600,
//                                     color: blue2C3F,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 ...approvedParts.map((part) {
//                                   final isUsed = part['SPARE_STATUS'] == 'Used';
//                                   return Container(
//                                     margin: const EdgeInsets.only(bottom: 6),
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 14, vertical: 10),
//                                     decoration: BoxDecoration(
//                                       color: isUsed
//                                           ? Colors.blue.withOpacity(0.06)
//                                           : Colors.green.withOpacity(0.06),
//                                       borderRadius: BorderRadius.circular(12),
//                                       border: Border.all(
//                                         color: isUsed
//                                             ? Colors.blue.withOpacity(0.3)
//                                             : Colors.green.withOpacity(0.3),
//                                       ),
//                                     ),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text(
//                                           part['PRODUCT_NAME'] ?? '',
//                                           style: const TextStyle(
//                                             fontSize: 13,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                         Text(
//                                           'x${part['REQUESTED_QUANTITY']}',
//                                           style: const TextStyle(
//                                             fontSize: 13,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                         Container(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 10, vertical: 3),
//                                           decoration: BoxDecoration(
//                                             color: isUsed
//                                                 ? Colors.blue.withOpacity(0.1)
//                                                 : Colors.green.withOpacity(0.1),
//                                             borderRadius:
//                                                 BorderRadius.circular(20),
//                                           ),
//                                           child: Text(
//                                             isUsed ? "Used" : "Approved",
//                                             style: TextStyle(
//                                               fontSize: 11,
//                                               color: isUsed
//                                                   ? Colors.blue
//                                                   : Colors.green,
//                                               fontWeight: FontWeight.w500,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   );
//                                 }),
//                                 const SizedBox(height: 8),
//                               ],
//                             );
//                           },
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//         floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//         resizeToAvoidBottomInset: false,
//         floatingActionButton: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 16),
//           height: 41,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Consumer<MainProvider>(builder: (context, mainPro, _) {
//                 return InkWell(
//                   onTap: () async {
//                     // bool isUpdated = await serviceReqPro.updateServicePickupStatus(
//                     //   request.customerId,
//                     // );
//                     //
//                     // if (!isUpdated) {
//                     //   ScaffoldMessenger.of(context).showSnackBar(
//                     //     const SnackBar(
//                     //         backgroundColor: Colors.red,
//                     //         content: Text('Failed to update service pickup status')),
//                     //   );
//                     //   return;
//                     // }
//                     callNextReplacement(
//                         ServiceTechnicianHomeScreen(
//                             userName: userName,
//                             userId: userId,
//                             userPhone: userPhone,
//                             userRouteNumber: userRouteNumber,
//                             userRegionId: userRegionId,
//                             userRegion: userRegion,
//                             userDesignation: userDesignation,
//                             userPhoto: userPhoto),
//                         context);
//                     serviceReqPro.pendingServicedRequest(
//                         request.serviceRequestId, request.serialNumber);

//                     final salesmanPro =
//                         Provider.of<SalesManProvider>(context, listen: false);
//                     final customerDetailsModel = await salesmanPro
//                         .getCustomerDetails(request.customerId);
//                     ServiceProductModel? productModel;
//                     final products = request.products;
//                     if (products != null && products.isNotEmpty) {
//                       final firstProduct = products.values.first;

//                       final firstPlan = firstProduct.plans.isNotEmpty
//                           ? firstProduct.plans
//                           : ''; // or empty string ''

//                       productModel = ServiceProductModel(
//                         firstProduct.productId,
//                         firstProduct.productName,
//                         firstProduct.price,
//                         firstPlan, // always a String now
//                         firstProduct.productCategory,
//                         request.region,
//                         request.serialNumber,
//                         firstProduct.returnProductId,
//                       );
//                     }
//                     // if (customerDetailsModel != null) {
//                     //   final billId =
//                     //       DateTime.now().microsecondsSinceEpoch.toString();
//                     //   salesmanPro.productReturnAgreement(
//                     //       customerDetailsModel,
//                     //       billId,
//                     //       '',
//                     //       "SERVICE_REQUEST",
//                     //       "WITH_TECHNICIAN",
//                     //       productModel!);
//                     // }
//                     // serviceReqPro.fetchServicePendingRequests(userRegionId);
//                     // mainPro.setServiceTechCategory("Pending");
//                   },
//                   child: Container(
//                     width: width / 2.25,
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(50),
//                         color: whiteF4F4,
//                         border: Border.all(color: blue2C3F, width: 1)),
//                     child: Center(
//                       child: Text_Widget(
//                         text: from == 'Sales' ? 'Cancel' : 'Skip',
//                         fontSize: font14,
//                         color: blue2C3F,
//                         fontweight: wt600,
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//               // ── Add these in ServiceTechProvider ──
// // bool _isSendRequestLoading = false;
// // bool get isSendRequestLoading => _isSendRequestLoading;
// // void setSendRequestLoading(bool val) {
// //   _isSendRequestLoading = val;
// //   notifyListeners();
// // }

//               Consumer2<MainProvider, ServiceTechProvider>(
//                 builder: (context, mainPro, SerTechPro, _) {
//                   return InkWell(
//                     onTap: () async {
//                       final serviceReqPro =
//                           Provider.of<Servicerequestcontrollers>(context,
//                               listen: false);
//                       final salesmanPro =
//                           Provider.of<SalesManProvider>(context, listen: false);

//                       // ─────────────────────────────────────────────────────────────
//                       // HELPER: Spare Sale Logic
//                       // ─────────────────────────────────────────────────────────────
//                       Future<void> processSpareSales() async {
//                         final db = FirebaseFirestore.instance;
//                         final requestDoc = await db
//                             .collection("SERVICE_REQUEST")
//                             .doc(request.serviceRequestId)
//                             .get();

//                         final sparePartsList =
//                             requestDoc.data()?['SPARE_PARTS_LIST']
//                                     as List<dynamic>? ??
//                                 [];

//                         if (sparePartsList.isEmpty) {
//                           print(
//                               "ℹ️ No spare parts in SPARE_PARTS_LIST — skipping");
//                           return;
//                         }

//                         print(
//                             "🔍 Total spare parts in list: ${sparePartsList.length}");

//                         final updatedList = <Map<String, dynamic>>[];

//                         // ✅ Parallel: all Approved spare parts → SPARE_SALE write simultaneously
//                         await Future.wait(
//                           sparePartsList.map((item) async {
//                             final partData =
//                                 Map<String, dynamic>.from(item as Map);
//                             final productId =
//                                 partData['PRODUCT_ID'] as String? ?? '';
//                             final productName =
//                                 partData['PRODUCT_NAME'] as String? ?? '';
//                             final qty =
//                                 partData['REQUESTED_QUANTITY'] as int? ?? 0;
//                             final status =
//                                 partData['SPARE_STATUS'] as String? ?? '';

//                             if (status == 'Approved' &&
//                                 productId.isNotEmpty &&
//                                 qty > 0) {
//                               final sparePartDoc = await db
//                                   .collection("SERVICE_REQUEST")
//                                   .doc(request.serviceRequestId)
//                                   .collection("SPARE_PARTS")
//                                   .doc(productId)
//                                   .get();

//                               if (sparePartDoc.exists) {
//                                 final spareSaleId = DateTime.now()
//                                     .millisecondsSinceEpoch
//                                     .toString();
//                                 await db
//                                     .collection("SERVICE_REQUEST")
//                                     .doc(request.serviceRequestId)
//                                     .collection("SPARE_PARTS")
//                                     .doc(productId)
//                                     .collection("SPARE_SALE")
//                                     .doc(spareSaleId)
//                                     .set({
//                                   "PRODUCT_ID": productId,
//                                   "PRODUCT_NAME": productName,
//                                   "QUANTITY": qty,
//                                   "CREATED_AT": FieldValue.serverTimestamp(),
//                                 });
//                                 print("✅ SPARE_SALE added: $productName x$qty");
//                                 partData['SPARE_STATUS'] = 'Used';
//                               } else {
//                                 print(
//                                     "❌ SPARE_PARTS doc not found: $productId");
//                               }
//                             } else if (status != 'Approved') {
//                               print(
//                                   "⏭️ Skipping non-approved spare: $productId ($status)");
//                             }

//                             updatedList.add(partData);
//                           }),
//                         );

//                         await db
//                             .collection("SERVICE_REQUEST")
//                             .doc(request.serviceRequestId)
//                             .update({'SPARE_PARTS_LIST': updatedList});

//                         print("✅ SPARE_PARTS_LIST updated with Used status");
//                       }

//                       // ─────────────────────────────────────────────────────────────
//                       // 1st condition: Sales flow
//                       // ─────────────────────────────────────────────────────────────
//                       if (from == 'Sales') {
//                         // ── Sales: Damage marked ──
//                         if (SerTechPro.isDamageMarked) {
//                           final damageReason =
//                               SerTechPro.damageReasonController.text.trim();
//                           if (damageReason.isEmpty) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 backgroundColor: Colors.red,
//                                 content: Text('Please enter damage reason'),
//                               ),
//                             );
//                             return;
//                           }
//                           SerTechPro.setDamageSubmitting(true);
//                           callNextReplacement(
//                             ServiceTechnicianHomeScreen(
//                               userName: userName,
//                               userId: userId,
//                               userPhone: userPhone,
//                               userRouteNumber: userRouteNumber,
//                               userRegionId: userRegionId,
//                               userRegion: userRegion,
//                               userDesignation: userDesignation,
//                               userPhoto: userPhoto,
//                             ),
//                             context,
//                           );
//                           await serviceReqPro.submitDamagedRequest(
//                             request.serviceRequestId,
//                             request.serialNumber,
//                             damageReason,
//                           );
//                           SerTechPro.damageReasonController.clear();
//                           SerTechPro.setDamageMarked(false);
//                           serviceReqPro.notifyListeners();
//                           SerTechPro.setDamageSubmitting(false);
//                           return;
//                         }

//                         // ── Sales: New spare parts request ──
//                         if (SerTechPro.selectedSparePartsQty.isNotEmpty &&
//                             !serviceReqPro.isSparePartsRequested &&
//                             !serviceReqPro.isSparePartsApproved) {
//                           callNextReplacement(
//                             ServiceTechnicianHomeScreen(
//                               userName: userName,
//                               userId: userId,
//                               userPhone: userPhone,
//                               userRouteNumber: userRouteNumber,
//                               userRegionId: userRegionId,
//                               userRegion: userRegion,
//                               userDesignation: userDesignation,
//                               userPhoto: userPhoto,
//                             ),
//                             context,
//                           );
//                           serviceReqPro.requestForSpareParts(
//                             request.serviceRequestId,
//                             DateTime.now(),
//                             SerTechPro.selectedSpareParts,
//                           );
//                           return;
//                         }

//                         if (serviceReqPro.isSparePartsRequested) {
//                           final doc = await FirebaseFirestore.instance
//                               .collection('SERVICE_REQUEST')
//                               .doc(request.serviceRequestId)
//                               .get();
//                           final spareStatus = doc.data()?['SPARE_STATUS'] ?? '';

//                           // ── Sales: Approved but parts changed → re-request ──
//                           if (spareStatus == 'Approved' &&
//                               SerTechPro.hasSparePartsChanged) {
//                             callNextReplacement(
//                               ServiceTechnicianHomeScreen(
//                                 userName: userName,
//                                 userId: userId,
//                                 userPhone: userPhone,
//                                 userRouteNumber: userRouteNumber,
//                                 userRegionId: userRegionId,
//                                 userRegion: userRegion,
//                                 userDesignation: userDesignation,
//                                 userPhoto: userPhoto,
//                               ),
//                               context,
//                             );
//                             serviceReqPro.requestForSpareParts(
//                               request.serviceRequestId,
//                               DateTime.now(),
//                               SerTechPro.selectedSpareParts,
//                             );
//                             return;
//                           }

//                           // ── Sales: Not yet approved → block ──
//                           if (spareStatus != 'Approved') {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 backgroundColor: Colors.orange,
//                                 content: Text(
//                                   'Spare parts request is not yet approved. Please wait for approval.',
//                                 ),
//                               ),
//                             );
//                             return;
//                           }
//                         }

//                         // ── Sales: Normal flow (Approved + no changes) ──
//                         SerTechPro.setSendRequestLoading(true); // ✅ Loader ON

//                         // ✅ Parallel: processSpareSales + addServiceCharge
//                         await Future.wait([
//                           processSpareSales(),
//                           Future(() => serviceReqPro
//                               .addServiceCharge(request.serviceRequestId)),
//                         ]);

//                         // ✅ Parallel: awaitApprovalRequest + fetchCustomerApproval
//                         await Future.wait([
//                           serviceReqPro
//                               .awaitApprovalRequest(request.serviceRequestId),
//                           serviceReqPro.fetchCustomerApprovalServiceRequests(
//                               userRouteNumber),
//                         ]);

//                         SerTechPro.setSendRequestLoading(false); // ✅ Loader OFF

//                         mainPro.setServiceTechCategory("Awaiting Approval");
//                         callNextReplacement(
//                           ServiceTechnicianHomeScreen(
//                             selectedServiceCategory: "Awaiting Approval",
//                             userId: userId,
//                             userName: userName,
//                             userPhone: userPhone,
//                             userRouteNumber: userRouteNumber,
//                             userRegionId: userRegionId,
//                             userRegion: userRegion,
//                             userDesignation: userDesignation,
//                             userPhoto: userPhoto,
//                           ),
//                           context,
//                         );
//                         mainPro.setServiceTechCategory("Awaiting Approval");
//                         return;
//                       }

//                       // ─────────────────────────────────────────────────────────────
//                       // 2nd condition: Damage marked flow (non-Sales)
//                       // ─────────────────────────────────────────────────────────────
//                       if (SerTechPro.isDamageMarked) {
//                         final damageReason =
//                             SerTechPro.damageReasonController.text.trim();
//                         if (damageReason.isEmpty) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               backgroundColor: Colors.red,
//                               content: Text('Please enter damage reason'),
//                             ),
//                           );
//                           return;
//                         }
//                         SerTechPro.setDamageSubmitting(true);
//                         callNextReplacement(
//                           ServiceTechnicianHomeScreen(
//                             userName: userName,
//                             userId: userId,
//                             userPhone: userPhone,
//                             userRouteNumber: userRouteNumber,
//                             userRegionId: userRegionId,
//                             userRegion: userRegion,
//                             userDesignation: userDesignation,
//                             userPhoto: userPhoto,
//                           ),
//                           context,
//                         );
//                         await serviceReqPro.submitDamagedRequest(
//                           request.serviceRequestId,
//                           request.serialNumber,
//                           damageReason,
//                         );
//                         SerTechPro.damageReasonController.clear();
//                         SerTechPro.setDamageMarked(false);
//                         SerTechPro.setDamageSubmitting(false);
//                         serviceReqPro.notifyListeners();
//                         return;
//                       }

//                       // ─────────────────────────────────────────────────────────────
//                       // Date & time validation (non-Sales)
//                       // ─────────────────────────────────────────────────────────────
//                       final dateStr =
//                           SerTechPro.selectedDateController.text.trim();
//                       final timeStr =
//                           SerTechPro.selectedTimeController.text.trim();
//                       if (dateStr.isEmpty || timeStr.isEmpty) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             backgroundColor: Colors.red,
//                             content: Text('Please select date and time'),
//                           ),
//                         );
//                         return;
//                       }

//                       DateTime eta;
//                       try {
//                         eta = DateFormat('dd/MM/yyyy hh:mm a').parse(
//                           "${SerTechPro.selectedDateController.text} ${SerTechPro.selectedTimeController.text}",
//                         );
//                       } on FormatException {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                               content: Text('Invalid date/time format')),
//                         );
//                         return;
//                       }

//                       // ── Case 1: New spare parts request (not approved, not requested) ──
//                       if (SerTechPro.selectedSparePartsQty.isNotEmpty &&
//                           !serviceReqPro.isSparePartsRequested &&
//                           !serviceReqPro.isSparePartsApproved) {
//                         callNextReplacement(
//                           ServiceTechnicianHomeScreen(
//                             userName: userName,
//                             userId: userId,
//                             userPhone: userPhone,
//                             userRouteNumber: userRouteNumber,
//                             userRegionId: userRegionId,
//                             userRegion: userRegion,
//                             userDesignation: userDesignation,
//                             userPhoto: userPhoto,
//                           ),
//                           context,
//                         );
//                         await serviceReqPro.requestForSpareParts(
//                           request.serviceRequestId,
//                           eta,
//                           SerTechPro.selectedSpareParts,
//                         );
//                         return;
//                       }

//                       if (serviceReqPro.isSparePartsRequested) {
//                         final doc = await FirebaseFirestore.instance
//                             .collection('SERVICE_REQUEST')
//                             .doc(request.serviceRequestId)
//                             .get();
//                         final spareStatus = doc.data()?['SPARE_STATUS'] ?? '';

//                         // ── Case 2: Approved but parts changed → re-request ──
//                         if (spareStatus == 'Approved' &&
//                             SerTechPro.hasSparePartsChanged) {
//                           callNextReplacement(
//                             ServiceTechnicianHomeScreen(
//                               userName: userName,
//                               userId: userId,
//                               userPhone: userPhone,
//                               userRouteNumber: userRouteNumber,
//                               userRegionId: userRegionId,
//                               userRegion: userRegion,
//                               userDesignation: userDesignation,
//                               userPhoto: userPhoto,
//                             ),
//                             context,
//                           );
//                           await serviceReqPro.requestForSpareParts(
//                             request.serviceRequestId,
//                             eta,
//                             SerTechPro.selectedSpareParts,
//                           );
//                           return;
//                         }

//                         // ── Case 3: Not yet approved → block ──
//                         if (spareStatus != 'Approved') {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               backgroundColor: Colors.orange,
//                               content: Text(
//                                 'Spare parts request is not yet approved. Please wait for approval.',
//                               ),
//                             ),
//                           );
//                           return;
//                         }
//                       }

//                       // ── Case 4: Approved + hasChanged → re-request ──
//                       if (serviceReqPro.isSparePartsApproved &&
//                           SerTechPro.hasSparePartsChanged) {
//                         callNextReplacement(
//                           ServiceTechnicianHomeScreen(
//                             userName: userName,
//                             userId: userId,
//                             userPhone: userPhone,
//                             userRouteNumber: userRouteNumber,
//                             userRegionId: userRegionId,
//                             userRegion: userRegion,
//                             userDesignation: userDesignation,
//                             userPhoto: userPhoto,
//                           ),
//                           context,
//                         );
//                         await serviceReqPro.requestForSpareParts(
//                           request.serviceRequestId,
//                           eta,
//                           SerTechPro.selectedSpareParts,
//                         );
//                         return;
//                       }

//                       // ─────────────────────────────────────────────────────────────
//                       // Normal non-Sales update flow (Approved + no changes)
//                       // ─────────────────────────────────────────────────────────────
//                       SerTechPro.setSendRequestLoading(true); // ✅ Loader ON

//                       // ✅ Parallel: processSpareSales + inProgressRequest
//                       await Future.wait([
//                         processSpareSales(),
//                         serviceReqPro.inProgressRequest(
//                           request.serviceRequestId,
//                           request.serialNumber,
//                           eta,
//                         ),
//                       ]);

//                       SerTechPro.setSendRequestLoading(false); // ✅ Loader OFF

//                       callNextReplacement(
//                         ServiceTechnicianHomeScreen(
//                           userName: userName,
//                           userId: userId,
//                           userPhone: userPhone,
//                           userRouteNumber: userRouteNumber,
//                           userRegionId: userRegionId,
//                           userRegion: userRegion,
//                           userDesignation: userDesignation,
//                           userPhoto: userPhoto,
//                         ),
//                         context,
//                       );
//                     },

//                     // ── Button UI ──
//                     child: Container(
//                       width: width / 2.25,
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(50),
//                         color: blue2C3F,
//                       ),
//                       child: Center(
//                         child: SerTechPro.isDamageSubmitting ||
//                                 SerTechPro.isSendRequestLoading
//                             ? const SizedBox(
//                                 height: 18,
//                                 width: 18,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2,
//                                   color: Colors.white,
//                                 ),
//                               )
//                             : Text_Widget(
//                                 text: () {
//                                   final isApproved =
//                                       serviceReqPro.isSparePartsApproved;
//                                   final isRequested =
//                                       serviceReqPro.isSparePartsRequested;
//                                   final hasChanged =
//                                       SerTechPro.hasSparePartsChanged;
//                                   final qtyNotEmpty = SerTechPro
//                                       .selectedSparePartsQty.isNotEmpty;
//                                   final isDamage = SerTechPro.isDamageMarked;

//                                   if (isDamage) return 'Submit';

//                                   if (from == 'Sales') {
//                                     if (isApproved && !hasChanged)
//                                       return 'Send Request';
//                                     if (isApproved && hasChanged)
//                                       return 'Request';
//                                     if (qtyNotEmpty &&
//                                         !isRequested &&
//                                         !isApproved) return 'Request';
//                                     return 'Send Request';
//                                   } else {
//                                     if (isApproved && !hasChanged)
//                                       return 'Update';
//                                     if (isApproved && hasChanged)
//                                       return 'Request';
//                                     if (qtyNotEmpty &&
//                                         !isRequested &&
//                                         !isApproved) return 'Request';
//                                     return 'Update';
//                                   }
//                                 }(),
//                                 fontSize: font14,
//                                 color: whiteFFFF,
//                                 fontweight: wt600,
//                               ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ));
//   }
// }

import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/spareParts.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Models/productModel.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../controllers/serviceTech_Provider.dart';

class ServiceDetailsScreen2 extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  String from;
  final ServiceRequestSalesMan request;
  ServiceDetailsScreen2(
      {super.key,
      required this.userName,
      required this.userId,
      required this.userRouteNumber,
      required this.userRegion,
      required this.userPhone,
      required this.userDesignation,
      required this.userRegionId,
      required this.userPhoto,
      required this.from,
      required this.request});

  // ─────────────────────────────────────────────────────────────
  // Sync Firestore status → providers (called once via FutureBuilder)
  // ─────────────────────────────────────────────────────────────
  Future<void> _syncSparePartsStatus(BuildContext context) async {
    final serviceReqPro =
        Provider.of<Servicerequestcontrollers>(context, listen: false);
    final serTechPro = Provider.of<ServiceTechProvider>(context, listen: false);

    try {
      final doc = await FirebaseFirestore.instance
          .collection('SERVICE_REQUEST')
          .doc(request.serviceRequestId)
          .get();

      if (!doc.exists) return;

      final data = doc.data();
      final spareStatus = (data?['SPARE_STATUS'] ?? '').toString();

      print("🔵 SYNC: SPARE_STATUS from Firestore = '$spareStatus'");

      if (spareStatus == 'Approved') {
        serviceReqPro.setSparePartsApproved(true);
        serviceReqPro.setSparePartsRequested(true);
      } else if (spareStatus == 'Requested' || spareStatus == 'Pending') {
        serviceReqPro.setSparePartsRequested(true);
        serviceReqPro.setSparePartsApproved(false);
      } else if (spareStatus == 'Rejected') {
        serviceReqPro.setSparePartsFullyRejected(true);
      }

      serTechPro.resetSparePartsChanged();
    } catch (e) {
      print("🔴 SYNC ERROR: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    print("🔵 ServiceDetailsScreen2 BUILD called");

    print(from);
    print("fgdgdfgdg");

    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }

    final SerTechPro = Provider.of<ServiceTechProvider>(context, listen: false);
    final serviceReqPro =
        Provider.of<Servicerequestcontrollers>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
        backgroundColor: whiteF4F4,
        appBar: Appbar_Widget(
          title: "Service  Details",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: FutureBuilder<void>(
          // ✅ Once sync completes, entire body renders with correct provider state
          future: _syncSparePartsStatus(context),
          builder: (context, snapshot) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 16,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 100,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 2,
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Top row with ID and status
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 8),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text_Widget(
                                        text: request.serialNumber,
                                        fontSize: font16,
                                        textOverflow: TextOverflow.ellipsis,
                                        maxLine: 2,
                                        color: blue2C3F,
                                        fontweight: wt600,
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 13, vertical: 6),
                                          decoration: BoxDecoration(
                                            color:
                                                yellowFFCC00.withOpacity(0.06),
                                            borderRadius:
                                                BorderRadius.circular(18),
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: 'Picked Up',
                                                fontSize: 12,
                                                fontweight: FontWeight.w400,
                                                color: yellowFFCC00,
                                              ),
                                              sizedBoxWT3,
                                              Image.asset(
                                                "assets/images/pickupVan.png",
                                                scale: 3.5,
                                                color: yellowFFCC00,
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          formatDate(request.pickedupDate),
                                          style: GoogleFonts.poppins(
                                              color: Colors.grey, fontSize: 10),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),

                              // Details Row
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          barrierDismissible: true,
                                          builder: (context) {
                                            return Dialog(
                                              backgroundColor:
                                                  Colors.transparent,
                                              insetPadding:
                                                  const EdgeInsets.all(16),
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  // Blurred background
                                                  Positioned.fill(
                                                    child: BackdropFilter(
                                                      filter: ImageFilter.blur(
                                                          sigmaX: 8, sigmaY: 8),
                                                      child: Container(
                                                          color: Colors
                                                              .transparent),
                                                    ),
                                                  ),

                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      color: Colors.transparent,
                                                      child: request.serviceProductImage !=
                                                                  null &&
                                                              request
                                                                  .serviceProductImage!
                                                                  .isNotEmpty
                                                          ? Image.network(
                                                              request
                                                                  .serviceProductImage!,
                                                              fit: BoxFit
                                                                  .contain,
                                                              errorBuilder: (context,
                                                                      error,
                                                                      stackTrace) =>
                                                                  Image.asset(
                                                                'assets/images/cooler.jpg',
                                                                fit: BoxFit
                                                                    .contain,
                                                              ),
                                                            )
                                                          : Image.asset(
                                                              'assets/images/cooler.jpg',
                                                              fit: BoxFit
                                                                  .contain,
                                                            ),
                                                    ),
                                                  ),

                                                  // Close button
                                                  Positioned(
                                                    top: 10,
                                                    right: 10,
                                                    child: GestureDetector(
                                                      onTap: () =>
                                                          Navigator.pop(
                                                              context),
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.black
                                                              .withOpacity(0.6),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(6),
                                                        child: const Icon(
                                                          Icons.close,
                                                          color: Colors.white,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(19),
                                        child: SizedBox(
                                          height: 100,
                                          width: 100,
                                          child: request.serviceProductImage !=
                                                      null &&
                                                  request.serviceProductImage!
                                                      .isNotEmpty
                                              ? Image.network(
                                                  request.serviceProductImage!,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      Image.asset(
                                                    'assets/images/cooler.jpg',
                                                    fit: BoxFit.cover,
                                                  ),
                                                )
                                              : Image.asset(
                                                  'assets/images/cooler.jpg',
                                                  fit: BoxFit.cover,
                                                ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: request.complaintTitle,
                                            color: blue8ED0,
                                            fontweight: FontWeight.w600,
                                            fontSize: 16,
                                          ),
                                          Text_Widget(
                                            text: request.customerType,
                                            color: Colors.black,
                                            fontweight: FontWeight.w500,
                                            fontSize: 10,
                                          ),
                                          const SizedBox(height: 4),
                                          Text_Widget(
                                            text: request.complaintDetails,
                                            fontSize: 12,
                                            fontweight: wt400,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            formatDate(request.createdDate),
                                            style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12),
                                          ),
                                          const SizedBox(height: 4),
                                          Consumer<ServiceTechProvider>(
                                            builder: (context, serTech, _) {
                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  if (serTech.fetchedSaleDate !=
                                                      null)
                                                    Text(
                                                      'Purchased on : ${DateFormat('dd-MM-yyyy').format(serTech.fetchedSaleDate!)}',
                                                      style: const TextStyle(
                                                          color: Colors.grey,
                                                          fontSize: 11),
                                                    ),
                                                  // ✅ Amount
                                                  if (request.serviceAmount !=
                                                          null &&
                                                      request.serviceAmount!
                                                          .isNotEmpty)
                                                    Text(
                                                      'Amount : ${request.serviceAmount} AED',
                                                      style: const TextStyle(
                                                        color: Colors.green,
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(42),
                                    color: const Color.fromARGB(
                                        125, 244, 244, 245),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 7, horizontal: 13),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                  text: request.customerName,
                                                  color: black0000,
                                                  fontweight: wt400,
                                                  fontSize: font10),
                                              sizedBoxHT3,
                                              Text_Widget(
                                                text: request.customerPhone,
                                                fontweight: wt400,
                                                fontSize: font10,
                                                color: grey5A5A,
                                              ),
                                            ],
                                          ),
                                          Consumer<ServiceTechProvider>(builder:
                                              (context1, value1, child) {
                                            return Expanded(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      print(
                                                          'whatapp Button clicked');
                                                      whatsappLaunch(
                                                          number: request
                                                              .customerPhone,
                                                          message: '');
                                                    },
                                                    child: Image.asset(
                                                      'assets/whatsAppButton.png',
                                                      scale: 2.50,
                                                    ),
                                                  ),
                                                  sizedBoxWT10,
                                                  InkWell(
                                                    onTap: () {
                                                      value1
                                                          .launchPhoneDialer();
                                                      print(
                                                          'call Button clicked');
                                                    },
                                                    child: Image.asset(
                                                      'assets/callButton.png',
                                                      scale: 2.30,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          sizedBoxHT3,
                                          SizedBox(
                                            width: width / 2,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      "assets/images/location.png",
                                                      scale: 4.5,
                                                      color: grey5454,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: request.region,
                                                      fontweight: wt400,
                                                      fontSize: font10,
                                                      color: grey5454,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      "assets/images/routeimg.png",
                                                      scale: 4.5,
                                                      color: grey5454,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: request.routeno,
                                                      fontweight: wt400,
                                                      fontSize: font10,
                                                      color: grey5454,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        from == 'Facility'
                            ? Container(
                                width: width,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(22),
                                    color: whiteFFFF),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const Text_Widget(
                                      text: "Add Estimate Date & Time",
                                      fontSize: 14,
                                      fontweight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.only(left: 2),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text_Widget(
                                          text: "Date",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          height: 43,
                                          width: width / 1.5,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: greyEBEB,
                                          ),
                                          child: TextFormField(
                                            controller: SerTechPro
                                                .selectedDateController,
                                            decoration: InputDecoration(
                                              hintText: "Set Date",
                                              hintStyle: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                                color: grey9B9B,
                                              ),
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                              disabledBorder:
                                                  OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () => SerTechPro.selectDate(
                                              context, 'Picked'),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 9.5, horizontal: 11),
                                            decoration: BoxDecoration(
                                              color: greyEBEB,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: const Center(
                                                child: Icon(
                                              Icons.calendar_month_outlined,
                                              color: black1111,
                                              size: 24,
                                            )),
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.only(left: 2),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text_Widget(
                                          text: "Service Time",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          height: 43,
                                          width: width / 1.5,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: greyEBEB,
                                          ),
                                          child: TextFormField(
                                            controller: SerTechPro
                                                .selectedTimeController,
                                            decoration: InputDecoration(
                                              hintText: "Set Time",
                                              hintStyle: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                                color: grey9B9B,
                                              ),
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                              disabledBorder:
                                                  OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                              ),
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () =>
                                              SerTechPro.selectTime(context),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 9.5, horizontal: 11),
                                            decoration: BoxDecoration(
                                              color: greyEBEB,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                                child: Image.asset(
                                              "assets/icons/updateTimeIcon (2).png",
                                              scale: 2.8,
                                              color: black1111,
                                            )),
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            : Container(
                                width: width,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Align(
                                      alignment: Alignment.topLeft,
                                      child: Text_Widget(
                                        text: 'Service Charge',
                                        fontSize: 14,
                                        fontweight: FontWeight.w600,
                                        color: blue2C3F,
                                      ),
                                    ),
                                    const SizedBox(height: 20),

                                    //— List of added charges ————————————————
                                    Consumer<Servicerequestcontrollers>(
                                      builder: (context, serReq, _) {
                                        return Column(
                                          children: List.generate(
                                              serReq.serviceCharges.length,
                                              (index) {
                                            final service =
                                                serReq.serviceCharges[index];
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 12),
                                              child: Row(
                                                children: [
                                                  SizedBox(
                                                    width: width / 2,
                                                    child: Text_Widget(
                                                      text: service[
                                                          'SERVICE_NAME'],
                                                      fontSize: 14,
                                                      fontweight:
                                                          FontWeight.w400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  SizedBox(width: 10),
                                                  Text_Widget(
                                                    text:
                                                        '${service['SERVICE_AMOUNT']} AED',
                                                    fontSize: 14,
                                                    fontweight: FontWeight.w600,
                                                    color: blue2C3F,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  InkWell(
                                                    onTap: () {
                                                      serReq
                                                          .removeServiceCharge(
                                                              index);
                                                    },
                                                    child: const Icon(
                                                        Icons.delete_outline,
                                                        size: 20,
                                                        color: grey9B9B),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }),
                                        );
                                      },
                                    ),

                                    //— Input row ——————————————————————————
                                    Consumer<Servicerequestcontrollers>(
                                        builder: (context, serReq, _) {
                                      return Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Container(
                                              height: 43,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                color: greyEBEB,
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12),
                                              child: TextFormField(
                                                controller: serReq
                                                    .serviceNameController,
                                                decoration: InputDecoration(
                                                  hintText: 'Type Service',
                                                  hintStyle:
                                                      GoogleFonts.poppins(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: grey9B9B),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Container(
                                              height: 43,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                color: greyEBEB,
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12),
                                              child: TextFormField(
                                                controller: serReq
                                                    .serviceAmountController,
                                                keyboardType:
                                                    TextInputType.number,
                                                decoration: InputDecoration(
                                                  hintText: 'Enter Amount',
                                                  hintStyle:
                                                      GoogleFonts.poppins(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w200,
                                                          color: grey9B9B),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Consumer<Servicerequestcontrollers>(
                                              builder: (context, serReq, _) {
                                            return InkWell(
                                              onTap: () {
                                                serReq.addServiceChargeToUI(
                                                    serReq.serviceNameController
                                                        .text,
                                                    serReq
                                                        .serviceAmountController
                                                        .text);
                                              },
                                              child: Container(
                                                height: 43,
                                                width: 43,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: const Icon(Icons.add,
                                                    color: Colors.black),
                                              ),
                                            );
                                          }),
                                        ],
                                      );
                                    }),

                                    const SizedBox(height: 16),
                                    const Divider(height: 1, color: greyEBEB),
                                    const SizedBox(height: 12),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text_Widget(
                                          text: 'Total Amount',
                                          fontSize: 14,
                                          fontweight: FontWeight.w600,
                                          color: black1111,
                                        ),
                                        Consumer<Servicerequestcontrollers>(
                                          builder: (context, serReq, _) {
                                            return Text_Widget(
                                              text:
                                                  '${serReq.totalAmount.toStringAsFixed(2)} AED',
                                              fontSize: 14,
                                              fontweight: FontWeight.w600,
                                              color: black1111,
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                        const SizedBox(height: 20),
                        Consumer2<ServiceTechProvider,
                            Servicerequestcontrollers>(
                          builder: (context, serTech, serviceReqPro, _) {
                            final isFullyRejected =
                                serviceReqPro.isSparePartsFullyRejected;
                            print(
                                "🟡 UI rebuild — isFullyRejected: $isFullyRejected");
                            print(
                                "🟡 UI rebuild — isSparePartsRequested: ${serviceReqPro.isSparePartsRequested}");
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap:
                                      serTech.selectedSpareParts.isNotEmpty ||
                                              serTech.isSparePartsOpen ||
                                              (serviceReqPro
                                                      .isSparePartsRequested &&
                                                  !isFullyRejected)
                                          ? null
                                          : () => serTech.toggleMarkDamage(),
                                  child: Opacity(
                                    opacity: serTech.selectedSpareParts
                                                .isNotEmpty ||
                                            serTech.isSparePartsOpen ||
                                            (serviceReqPro
                                                    .isSparePartsRequested &&
                                                !isFullyRejected)
                                        ? 0.4
                                        : 1.0,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 16),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: whiteFAFA,
                                        border: Border.all(
                                            color: black0000, width: 1),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: "Mark Damage",
                                            fontSize: 14,
                                            fontweight: FontWeight.w500,
                                            color: black0000,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                if (serTech.isDamageMarked) ...[
                                  const SizedBox(height: 12),
                                  const Padding(
                                    padding:
                                        EdgeInsets.only(left: 2, bottom: 6),
                                    child: Text_Widget(
                                      text: "Damage Reason",
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black0000,
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: whiteFAFA,
                                    ),
                                    child: TextFormField(
                                      controller:
                                          serTech.damageReasonController,
                                      maxLines: 3,
                                      decoration: InputDecoration(
                                        hintText: "Describe the damage...",
                                        hintStyle: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                          color: black0000,
                                        ),
                                        contentPadding:
                                            const EdgeInsets.all(12),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: const BorderSide(
                                              color: black0000),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: const BorderSide(
                                              color: black0000),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: Colors.red.shade200),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            );
                          },
                        ),
                        sizedBoxHT10,
                        Consumer2<ServiceTechProvider,
                            Servicerequestcontrollers>(
                          builder: (context, serTech, serviceReqPro, _) {
                            final bool isFullyRejected =
                                serviceReqPro.isSparePartsFullyRejected;
                            final bool isRequested =
                                serviceReqPro.isSparePartsRequested;
                            final bool isDamage = serTech.isDamageMarked;

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (serTech.selectedSpareParts.isNotEmpty) ...[
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children:
                                        serTech.selectedSpareParts.map((entry) {
                                      final part = entry.key;
                                      final qty = entry.value;
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: blue2C3F,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              '${part.productName} x$qty',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            if (!isRequested)
                                              GestureDetector(
                                                onTap: () => serTech
                                                    .removeSparePart(part),
                                                child: const Icon(Icons.close,
                                                    size: 14, color: whiteFFFF),
                                              ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  const SizedBox(height: 8),
                                ],

                                // ── Spare Parts Selection Button ──
                                InkWell(
                                  onTap: () async {
                                    if (serTech.isDamageMarked) return;
                                    if (serviceReqPro.isSparePartsRequested &&
                                        !serviceReqPro.isSparePartsApproved)
                                      return;

                                    try {
                                      final doc = await FirebaseFirestore
                                          .instance
                                          .collection('SERVICE_REQUEST')
                                          .doc(request.serviceRequestId)
                                          .get();

                                      if (doc.exists) {
                                        final data = doc.data();
                                        final spareStatus =
                                            data?['SPARE_STATUS'] ?? '';

                                        if (spareStatus
                                                .toString()
                                                .toLowerCase() ==
                                            'rejected') {
                                          if (context.mounted) {
                                            showToast(
                                                '"Spare parts request rejected. Cannot navigate."');
                                          }
                                          return;
                                        }
                                      }

                                      serTech.clearSparePartsSearch();
                                      if (serTech.sparePartsList.isEmpty) {
                                        serTech.fetchSpareParts(context);
                                      }

                                      if (context.mounted) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                const SparePartsPage(),
                                          ),
                                        );
                                      }
                                    } catch (e) {
                                      print("DEBUG: Firestore Error: $e");
                                    }
                                  },
                                  child: Opacity(
                                    opacity: (serTech.isDamageMarked ||
                                            (serviceReqPro
                                                    .isSparePartsRequested &&
                                                !serviceReqPro
                                                    .isSparePartsApproved) ||
                                            serviceReqPro
                                                .isSparePartsFullyRejected)
                                        ? 0.4
                                        : 1.0,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 16),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: whiteFAFA,
                                        border: Border.all(
                                          color: black0000,
                                          width: 1,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            (serTech.selectedSpareParts.isEmpty
                                                ? "Spare Parts"
                                                : "${serTech.selectedSpareParts.length} selected"),
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: black0000,
                                            ),
                                          ),
                                          Icon(
                                            Icons.arrow_forward_ios,
                                            color: serviceReqPro
                                                    .isSparePartsFullyRejected
                                                ? Colors.grey
                                                : black0000,
                                            size: 16,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            );
                          },
                        ),
                        sizedBoxHT10,
                        Consumer<Servicerequestcontrollers>(
                          builder: (context, serviceReqPro, _) {
                            if (!serviceReqPro.isSparePartsRequested &&
                                !serviceReqPro.isSparePartsApproved)
                              return const SizedBox.shrink();

                            return FutureBuilder<DocumentSnapshot>(
                              future: FirebaseFirestore.instance
                                  .collection('SERVICE_REQUEST')
                                  .doc(request.serviceRequestId)
                                  .get(),
                              builder: (context, snapshot) {
                                if (!snapshot.hasData)
                                  return const SizedBox.shrink();

                                final data = snapshot.data!.data()
                                    as Map<String, dynamic>?;
                                final sparePartsList = data?['SPARE_PARTS_LIST']
                                        as List<dynamic>? ??
                                    [];

                                final approvedParts = sparePartsList
                                    .map((e) => Map<String, dynamic>.from(e))
                                    .where((part) =>
                                        part['SPARE_STATUS'] == 'Approved' ||
                                        part['SPARE_STATUS'] == 'Used')
                                    .toList();

                                if (approvedParts.isEmpty)
                                  return const SizedBox.shrink();

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Spare Parts",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: blue2C3F,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...approvedParts.map((part) {
                                      final isUsed =
                                          part['SPARE_STATUS'] == 'Used';
                                      return Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 6),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: isUsed
                                              ? Colors.blue.withOpacity(0.06)
                                              : Colors.green.withOpacity(0.06),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                            color: isUsed
                                                ? Colors.blue.withOpacity(0.3)
                                                : Colors.green.withOpacity(0.3),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              part['PRODUCT_NAME'] ?? '',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              'x${part['REQUESTED_QUANTITY']}',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 3),
                                              decoration: BoxDecoration(
                                                color: isUsed
                                                    ? Colors.blue
                                                        .withOpacity(0.1)
                                                    : Colors.green
                                                        .withOpacity(0.1),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                isUsed ? "Used" : "Approved",
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color: isUsed
                                                      ? Colors.blue
                                                      : Colors.green,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                    const SizedBox(height: 8),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                        sizedBoxHT10,
                        Consumer<Servicerequestcontrollers>(
                          builder: (context, serReq, _) {
                            return Column(
                              children: [
                                // ✅ Amount field
                                Container(
                                  height: 43,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: greyEBEB,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  child: TextFormField(
                                    controller: serReq.serviceAmountController,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                            decimal: true), // ✅
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                          RegExp(r'^\d+\.?\d{0,2}')),
                                    ],
                                    decoration: InputDecoration(
                                      hintText: 'Enter Amount',
                                      hintStyle: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: grey9B9B),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),
                                // ✅ Description field
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: greyEBEB,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  child: TextFormField(
                                    controller:
                                        serReq.serviceDescriptionController,
                                    maxLines: 2,
                                    decoration: InputDecoration(
                                      hintText: 'Description',
                                      hintStyle: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400,
                                          color: grey9B9B),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: false,
        floatingActionButton: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          height: 41,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Consumer<MainProvider>(builder: (context, mainPro, _) {
                return InkWell(
                  onTap: () async {
                    callNextReplacement(
                        ServiceTechnicianHomeScreen(
                            userName: userName,
                            userId: userId,
                            userPhone: userPhone,
                            userRouteNumber: userRouteNumber,
                            userRegionId: userRegionId,
                            userRegion: userRegion,
                            userDesignation: userDesignation,
                            userPhoto: userPhoto),
                        context);
                    serviceReqPro.pendingServicedRequest(
                        request.serviceRequestId, request.serialNumber);

                    final salesmanPro =
                        Provider.of<SalesManProvider>(context, listen: false);
                    final customerDetailsModel = await salesmanPro
                        .getCustomerDetails(request.customerId);
                    ServiceProductModel? productModel;
                    final products = request.products;
                    if (products != null && products.isNotEmpty) {
                      final firstProduct = products.values.first;
                      final firstPlan = firstProduct.plans.isNotEmpty
                          ? firstProduct.plans
                          : '';
                      productModel = ServiceProductModel(
                        firstProduct.productId,
                        firstProduct.productName,
                        firstProduct.price,
                        firstPlan,
                        firstProduct.productCategory,
                        request.region,
                        request.serialNumber,
                        firstProduct.returnProductId,
                      );
                    }
                  },
                  child: Container(
                    width: width / 2.25,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1)),
                    child: Center(
                      child: Text_Widget(
                        text: from == 'Sales' ? 'Cancel' : 'Skip',
                        fontSize: font14,
                        color: blue2C3F,
                        fontweight: wt600,
                      ),
                    ),
                  ),
                );
              }),
              Consumer2<MainProvider, ServiceTechProvider>(
                builder: (context, mainPro, SerTechPro, _) {
                  return InkWell(
                      onTap: () async {
                        final serviceReqPro =
                            Provider.of<Servicerequestcontrollers>(context,
                                listen: false);
                        final salesmanPro = Provider.of<SalesManProvider>(
                            context,
                            listen: false);

                        final db = FirebaseFirestore.instance;
                        final requestDoc = await db
                            .collection("SERVICE_REQUEST")
                            .doc(request.serviceRequestId)
                            .get();

                        final spareStatus =
                            (requestDoc.data()?['SPARE_STATUS'] ?? '')
                                .toString()
                                .toLowerCase();

                        print(
                            "🔵 Update button — SPARE_STATUS: '$spareStatus'");

                        if (spareStatus == 'rejected' &&
                            !SerTechPro.isDamageMarked) {
                          showToast(
                              'Spare parts rejected. You can only mark damage.');
                          return;
                        }

                        // ─────────────────────────────────────────────────────────────
                        // HELPER: Spare Sale Logic
                        // ─────────────────────────────────────────────────────────────
                        Future<void> processSpareSales() async {
                          final db = FirebaseFirestore.instance;
                          final requestDoc = await db
                              .collection("SERVICE_REQUEST")
                              .doc(request.serviceRequestId)
                              .get();

                          final sparePartsList =
                              requestDoc.data()?['SPARE_PARTS_LIST']
                                      as List<dynamic>? ??
                                  [];

                          if (sparePartsList.isEmpty) {
                            print(
                                "ℹ️ No spare parts in SPARE_PARTS_LIST — skipping");
                            return;
                          }

                          print(
                              "🔍 Total spare parts in list: ${sparePartsList.length}");

                          // ✅ Step 1: Collect approved parts & write SPARE_SALE
                          final List<Map<String, dynamic>> approvedParts = [];
                          final updatedList = <Map<String, dynamic>>[];

                          for (final item in sparePartsList) {
                            final partData =
                                Map<String, dynamic>.from(item as Map);
                            final productId =
                                partData['PRODUCT_ID'] as String? ?? '';
                            final productName =
                                partData['PRODUCT_NAME'] as String? ?? '';
                            final qty =
                                partData['REQUESTED_QUANTITY'] as int? ?? 0;
                            final status =
                                partData['SPARE_STATUS'] as String? ?? '';

                            if (status == 'Approved' &&
                                productId.isNotEmpty &&
                                qty > 0) {
                              // Write SPARE_SALE
                              final spareSaleId = DateTime.now()
                                  .millisecondsSinceEpoch
                                  .toString();
                              await db
                                  .collection("SERVICE_REQUEST")
                                  .doc(request.serviceRequestId)
                                  .collection("SPARE_PARTS")
                                  .doc(productId)
                                  .collection("SPARE_SALE")
                                  .doc(spareSaleId)
                                  .set({
                                "PRODUCT_ID": productId,
                                "PRODUCT_NAME": productName,
                                "QUANTITY": qty,
                                "CREATED_AT": FieldValue.serverTimestamp(),
                              });
                              print("✅ SPARE_SALE added: $productName x$qty");

                              // ✅ Snapshot with 'Approved' status for deduction
                              approvedParts
                                  .add(Map<String, dynamic>.from(partData));

                              // Mark as Used for list update
                              partData['SPARE_STATUS'] = 'Used';
                            } else {
                              print(
                                  "⏭️ Skipping: $productId | status=$status | qty=$qty");
                            }

                            updatedList.add(partData);
                          }

                          // ✅ Step 2: Deduct stock BEFORE updating Firestore status
                          if (approvedParts.isNotEmpty) {
                            await _deductSparePartsStock(
                              spareParts: approvedParts, // ← still 'Approved'
                              technicianRegionId: userRegionId,
                              currentRequestId: request.serviceRequestId,
                            );
                          }

                          // ✅ Step 3: NOW update SPARE_PARTS_LIST with 'Used' status
                          await db
                              .collection("SERVICE_REQUEST")
                              .doc(request.serviceRequestId)
                              .update({'SPARE_PARTS_LIST': updatedList});

                          print("✅ SPARE_PARTS_LIST updated with Used status");
                        }

                        // ─────────────────────────────────────────────────────────────
                        // SALES FLOW
                        // ─────────────────────────────────────────────────────────────
                        if (from == 'Sales') {
                          // ── Damage marked ──
                          if (SerTechPro.isDamageMarked) {
                            final damageReason =
                                SerTechPro.damageReasonController.text.trim();
                            if (damageReason.isEmpty) {
                              showToast('Please enter damage reason');
                              return;
                            }
                            SerTechPro.setDamageSubmitting(true);
                            callNextReplacement(
                                ServiceTechnicianHomeScreen(
                                  userName: userName,
                                  userId: userId,
                                  userPhone: userPhone,
                                  userRouteNumber: userRouteNumber,
                                  userRegionId: userRegionId,
                                  userRegion: userRegion,
                                  userDesignation: userDesignation,
                                  userPhoto: userPhoto,
                                ),
                                context);
                            await serviceReqPro.submitDamagedRequest(
                                request.serviceRequestId,
                                request.serialNumber,
                                damageReason);
                            SerTechPro.damageReasonController.clear();
                            SerTechPro.setDamageMarked(false);
                            serviceReqPro.notifyListeners();
                            SerTechPro.setDamageSubmitting(false);
                            return; // ✅
                          }

                          if (SerTechPro.selectedSparePartsQty.isNotEmpty &&
                              !serviceReqPro.isSparePartsRequested) {
                            final amountText = serviceReqPro
                                .serviceAmountController.text
                                .trim();
                            final descText = serviceReqPro
                                .serviceDescriptionController.text
                                .trim();

                            if (amountText.isEmpty) {
                              showToast('Please enter service amount');
                              return;
                            }
                            if (descText.isEmpty) {
                              showToast('Please enter service description');
                              return;
                            }
                          }
                          // ── New spare parts request ──
                          if (SerTechPro.selectedSparePartsQty.isNotEmpty &&
                              !serviceReqPro.isSparePartsRequested &&
                              !serviceReqPro.isSparePartsApproved) {
                            callNextReplacement(
                                ServiceTechnicianHomeScreen(
                                  userName: userName,
                                  userId: userId,
                                  userPhone: userPhone,
                                  userRouteNumber: userRouteNumber,
                                  userRegionId: userRegionId,
                                  userRegion: userRegion,
                                  userDesignation: userDesignation,
                                  userPhoto: userPhoto,
                                ),
                                context);
                            serviceReqPro.requestForSpareParts(
                              request.serviceRequestId,
                              DateTime.now(),
                              SerTechPro.selectedSpareParts,
                              serviceAmount: serviceReqPro
                                  .serviceAmountController.text
                                  .trim(), // ✅
                              amountDescription: serviceReqPro
                                  .serviceDescriptionController.text
                                  .trim(),
                            );
                            showToastGreen('Request sent successfully');
                            return; // ✅
                          }

                          // ── Spare requested — check approval ──
                          if (serviceReqPro.isSparePartsRequested) {
                            final doc = await FirebaseFirestore.instance
                                .collection('SERVICE_REQUEST')
                                .doc(request.serviceRequestId)
                                .get();
                            final spareStatus =
                                doc.data()?['SPARE_STATUS'] ?? '';
                            if (spareStatus.toString().toLowerCase() ==
                                'rejected') {
                              showToast(
                                  'Spare parts request rejected. Cannot navigate.');
                              return;
                            }

                            if (spareStatus == 'Approved' &&
                                SerTechPro.hasSparePartsChanged) {
                              callNextReplacement(
                                  ServiceTechnicianHomeScreen(
                                    userName: userName,
                                    userId: userId,
                                    userPhone: userPhone,
                                    userRouteNumber: userRouteNumber,
                                    userRegionId: userRegionId,
                                    userRegion: userRegion,
                                    userDesignation: userDesignation,
                                    userPhoto: userPhoto,
                                  ),
                                  context);
                              serviceReqPro.requestForSpareParts(
                                request.serviceRequestId,
                                DateTime.now(),
                                SerTechPro.selectedSpareParts,
                                serviceAmount: serviceReqPro
                                    .serviceAmountController.text
                                    .trim(), // ✅
                                amountDescription: serviceReqPro
                                    .serviceDescriptionController.text
                                    .trim(),
                              );
                              showToastGreen('Request sent successfully');
                              return; // ✅
                            }

                            if (spareStatus != 'Approved') {
                              showToast(
                                  'Spare parts request is not yet approved. Please wait for approval.');
                              return; // ✅
                            }
                          }

                          // ── Normal Sales flow (Approved + no changes) ──
                          SerTechPro.setSendRequestLoading(true);
                          await processSpareSales();
                          await serviceReqPro
                              .addServiceCharge(request.serviceRequestId);
                          await serviceReqPro
                              .awaitApprovalRequest(request.serviceRequestId);
                          await serviceReqPro
                              .fetchCustomerApprovalServiceRequests(
                                  userRouteNumber);
                          SerTechPro.setSendRequestLoading(false);

                          callNextReplacement(
                              ServiceTechnicianHomeScreen(
                                userName: userName,
                                userId: userId,
                                userPhone: userPhone,
                                userRouteNumber: userRouteNumber,
                                userRegionId: userRegionId,
                                userRegion: userRegion,
                                userDesignation: userDesignation,
                                userPhoto: userPhoto,
                              ),
                              context);
                          return; // ✅ Sales flow ends here
                        }

                        // ─────────────────────────────────────────────────────────────
                        // NON-SALES (TECHNICIAN) FLOW — from != 'Sales'
                        // ─────────────────────────────────────────────────────────────

                        // ── Damage marked ──
                        if (SerTechPro.isDamageMarked) {
                          final damageReason =
                              SerTechPro.damageReasonController.text.trim();
                          if (damageReason.isEmpty) {
                            showToast('Please enter damage reason');
                            return;
                          }
                          SerTechPro.setDamageSubmitting(true);
                          callNextReplacement(
                              ServiceTechnicianHomeScreen(
                                userName: userName,
                                userId: userId,
                                userPhone: userPhone,
                                userRouteNumber: userRouteNumber,
                                userRegionId: userRegionId,
                                userRegion: userRegion,
                                userDesignation: userDesignation,
                                userPhoto: userPhoto,
                              ),
                              context);
                          await serviceReqPro.submitDamagedRequest(
                              request.serviceRequestId,
                              request.serialNumber,
                              damageReason);
                          SerTechPro.damageReasonController.clear();
                          SerTechPro.setDamageMarked(false);
                          SerTechPro.setDamageSubmitting(false);
                          serviceReqPro.notifyListeners();
                          return; // ✅
                        }

                        // ── Date & time validation ──
                        final dateStr =
                            SerTechPro.selectedDateController.text.trim();
                        final timeStr =
                            SerTechPro.selectedTimeController.text.trim();
                        if (dateStr.isEmpty || timeStr.isEmpty) {
                          showToast('Please select date and time');
                          return;
                        }

                        DateTime eta;
                        try {
                          eta = DateFormat('dd/MM/yyyy hh:mm a').parse(
                              "${SerTechPro.selectedDateController.text} ${SerTechPro.selectedTimeController.text}");
                        } on FormatException {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Invalid date/time format')));
                          return;
                        }
                        if (SerTechPro.selectedSparePartsQty.isNotEmpty &&
                            !serviceReqPro.isSparePartsFullyRejected) {
                          final amountText =
                              serviceReqPro.serviceAmountController.text.trim();
                          final descText = serviceReqPro
                              .serviceDescriptionController.text
                              .trim();

                          if (amountText.isEmpty) {
                            showToast('Please enter service amount');
                            return;
                          }
                          if (descText.isEmpty) {
                            showToast('Please enter service description');
                            return;
                          }
                        }
                        if (SerTechPro.selectedSparePartsQty.isNotEmpty &&
                            !serviceReqPro.isSparePartsRequested &&
                            !serviceReqPro.isSparePartsApproved) {
                          callNextReplacement(
                              ServiceTechnicianHomeScreen(
                                userName: userName,
                                userId: userId,
                                userPhone: userPhone,
                                userRouteNumber: userRouteNumber,
                                userRegionId: userRegionId,
                                userRegion: userRegion,
                                userDesignation: userDesignation,
                                userPhoto: userPhoto,
                              ),
                              context);
                          await serviceReqPro.requestForSpareParts(
                            request.serviceRequestId,
                            eta,
                            SerTechPro.selectedSpareParts,
                            serviceAmount: serviceReqPro
                                .serviceAmountController.text
                                .trim(), // ✅
                            amountDescription: serviceReqPro
                                .serviceDescriptionController.text
                                .trim(),
                          );
                          showToastGreen('Request sent successfully');
                          return; // ✅
                        }

                        if (serviceReqPro.isSparePartsRequested) {
                          final doc = await FirebaseFirestore.instance
                              .collection('SERVICE_REQUEST')
                              .doc(request.serviceRequestId)
                              .get();
                          final spareStatus = doc.data()?['SPARE_STATUS'] ?? '';

                          if (spareStatus == 'Approved' &&
                              SerTechPro.hasSparePartsChanged) {
                            callNextReplacement(
                                ServiceTechnicianHomeScreen(
                                  userName: userName,
                                  userId: userId,
                                  userPhone: userPhone,
                                  userRouteNumber: userRouteNumber,
                                  userRegionId: userRegionId,
                                  userRegion: userRegion,
                                  userDesignation: userDesignation,
                                  userPhoto: userPhoto,
                                ),
                                context);
                            await serviceReqPro.requestForSpareParts(
                              request.serviceRequestId,
                              eta,
                              SerTechPro.selectedSpareParts,
                              serviceAmount: serviceReqPro
                                  .serviceAmountController.text
                                  .trim(), // ✅
                              amountDescription: serviceReqPro
                                  .serviceDescriptionController.text
                                  .trim(),
                            );
                            showToastGreen('Request sent successfully');
                            return; // ✅
                          }

                          if (spareStatus != 'Approved') {
                            showToast(
                                'Spare parts request is not yet approved. Please wait for approval.');
                            return; // ✅
                          }
                        }

                        if (serviceReqPro.isSparePartsApproved &&
                            SerTechPro.hasSparePartsChanged) {
                          callNextReplacement(
                              ServiceTechnicianHomeScreen(
                                userName: userName,
                                userId: userId,
                                userPhone: userPhone,
                                userRouteNumber: userRouteNumber,
                                userRegionId: userRegionId,
                                userRegion: userRegion,
                                userDesignation: userDesignation,
                                userPhoto: userPhoto,
                              ),
                              context);
                          await serviceReqPro.requestForSpareParts(
                            request.serviceRequestId,
                            eta,
                            SerTechPro.selectedSpareParts,
                            serviceAmount: serviceReqPro
                                .serviceAmountController.text
                                .trim(), // ✅
                            amountDescription: serviceReqPro
                                .serviceDescriptionController.text
                                .trim(),
                          );
                          showToastGreen('Request sent successfully');
                          return; // ✅
                        }

                        SerTechPro.setSendRequestLoading(true);
                        try {
                          await processSpareSales();
                          await serviceReqPro.inProgressRequest(
                            request.serviceRequestId,
                            request.serialNumber,
                            eta,
                          );
                          serviceReqPro.serviceAmountController.clear();
                          serviceReqPro.serviceDescriptionController.clear();
                        } catch (e) {
                          if (context.mounted) {
                            showToast('Something went wrong. Try again.');
                          }
                        } finally {
                          SerTechPro.setSendRequestLoading(
                              false); // ✅ Always OFF
                        }
                        serviceReqPro.serviceAmountController.clear();
                        serviceReqPro.serviceDescriptionController.clear();

                        callNextReplacement(
                            ServiceTechnicianHomeScreen(
                              userName: userName,
                              userId: userId,
                              userPhone: userPhone,
                              userRouteNumber: userRouteNumber,
                              userRegionId: userRegionId,
                              userRegion: userRegion,
                              userDesignation: userDesignation,
                              userPhoto: userPhoto,
                            ),
                            context);
                      },
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: blue2C3F,
                        ),
                        child: Center(
                          child: SerTechPro.isDamageSubmitting ||
                                  SerTechPro.isSendRequestLoading
                              ? const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2, color: Colors.white),
                                )
                              : Text_Widget(
                                  text: () {
                                    final isApproved =
                                        serviceReqPro.isSparePartsApproved;
                                    final isRequested =
                                        serviceReqPro.isSparePartsRequested;
                                    final hasChanged =
                                        SerTechPro.hasSparePartsChanged;
                                    final qtyNotEmpty = SerTechPro
                                        .selectedSparePartsQty.isNotEmpty;
                                    final isDamage = SerTechPro.isDamageMarked;

                                    if (isDamage) return 'Submit';

                                    if (from == 'Sales') {
                                      if (isApproved && !hasChanged)
                                        return 'Send Request';
                                      if (isApproved && hasChanged)
                                        return 'Request';
                                      if (qtyNotEmpty &&
                                          !isRequested &&
                                          !isApproved) return 'Request';
                                      return 'Send Request';
                                    } else {
                                      if (isApproved && !hasChanged)
                                        return 'Update';
                                      if (isApproved && hasChanged)
                                        return 'Request';
                                      if (qtyNotEmpty &&
                                          !isRequested &&
                                          !isApproved) return 'Request';
                                      return 'Update';
                                    }
                                  }(),
                                  fontSize: font14,
                                  color: whiteFFFF,
                                  fontweight: wt600,
                                ),
                        ),
                      ));
                },
              ),
            ],
          ),
        ));
  }

  Future<void> _deductSparePartsStock({
    required List<Map<String, dynamic>> spareParts,
    required String technicianRegionId,
    required String currentRequestId,
  }) async {
    try {
      print("🚀 Starting Optimized Stock Deduction");

      final db = FirebaseFirestore.instance;
      // --- Step 1: Filter only 'Approved' parts from THIS request ---
      final List<Map<String, dynamic>> approvedSpares = [];

      for (var item in spareParts) {
        Map<String, dynamic> actualData = {};

        if (item.containsKey('SPARE_STATUS')) {
          actualData = item;
        } else {
          final nestedKey = item.keys.firstWhere(
            (k) => item[k] is Map,
            orElse: () => '',
          );
          if (nestedKey.isNotEmpty) {
            actualData = Map<String, dynamic>.from(item[nestedKey]);
          }
        }

        final status =
            (actualData['SPARE_STATUS'] ?? '').toString().trim().toLowerCase();
        if (status == 'approved') {
          approvedSpares.add(actualData);
        }
      }

      if (approvedSpares.isEmpty) {
        print("ℹ️ No 'Approved' spare parts found to deduct.");
        return;
      }

      print("✅ Approved spares to deduct: ${approvedSpares.length}");

      // --- Step 2: Fetch all totals in parallel ---
      final transferQueries = await Future.wait([
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: technicianRegionId)
            .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
            .get(),
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: technicianRegionId)
            .where('INVENTORY_STATUS', isEqualTo: 'OUT')
            .get(),
        db
            .collectionGroup('SPARE_SALE')
            .get(), // ← already includes current sale
      ]);

      final inTotals = _aggregateTransferQuantities(transferQueries[0].docs);
      final outTotals = _aggregateTransferQuantities(transferQueries[1].docs);

      // SPARE_SALE already has the current sale saved — just sum it as-is
      final Map<String, int> spareSaleTotals = {};
      for (var doc in (transferQueries[2] as QuerySnapshot).docs) {
        final pid = doc.reference.parent.parent?.id ?? '';
        final data = doc.data() as Map<String, dynamic>;
        final qty = (data['QUANTITY'] ?? 0) as int;
        if (pid.isNotEmpty) {
          spareSaleTotals[pid] = (spareSaleTotals[pid] ?? 0) + qty;
        }
      }

      // --- Step 3: Find warehouse stock doc ---
      final stockSnapshot = await db
          .collection('STOCKS')
          .where('TYPE', isEqualTo: 'WAREHOUSE')
          .where('REGION_ID', isEqualTo: technicianRegionId)
          .limit(1)
          .get();

      if (stockSnapshot.docs.isEmpty) {
        print("⚠️ No Warehouse found for Region: $technicianRegionId");
        return;
      }

      final batch = db.batch();
      final productsSnapshot =
          await stockSnapshot.docs.first.reference.collection('PRODUCTS').get();

      print("--- 📊 CALCULATION LOGS ---");

      // --- Step 4: Only loop approved spares from THIS request ---
      for (final sparePart in approvedSpares) {
        final pid = sparePart['PRODUCT_ID'] as String;
        final pName = sparePart['PRODUCT_NAME'] ?? 'Unknown';

        final matchingDocs = productsSnapshot.docs.where(
          (d) => (d.data() as Map<String, dynamic>)['PRODUCT_ID'] == pid,
        );

        if (matchingDocs.isNotEmpty) {
          final int sIn = inTotals[pid] ?? 0;
          final int sOutTransfer = outTotals[pid] ?? 0;

          // ✅ FIXED: Don't add requestedQty — SPARE_SALE already has it
          final int sOutSale = spareSaleTotals[pid] ?? 0;

          final int calculated = sIn - sOutTransfer - sOutSale;
          final int finalStock = calculated.clamp(0, 999999);

          print("""
📦 Product: $pName ($pid)
   ➕ Total IN        : $sIn
   ➖ Transfer OUT    : $sOutTransfer
   ➖ Total SOLD      : $sOutSale
   ---------------------------
   🟰 RESULTING STOCK : $finalStock ${finalStock != calculated ? '(Clamped to 0)' : ''}
""");

          batch.update(matchingDocs.first.reference, {'STOCK': finalStock});
        } else {
          print("❌ Product $pName ($pid) not found in Warehouse.");
        }
      }

      // --- Step 5: Update SPARE_PARTS_LIST status to 'Used' ---
      final updatedSpareList = spareParts.map((item) {
        bool isApproved = false;
        String nestedKey = '';

        if ((item['SPARE_STATUS'] ?? '').toString().toLowerCase() ==
            'approved') {
          isApproved = true;
        } else {
          nestedKey = item.keys.firstWhere(
            (k) => item[k] is Map,
            orElse: () => '',
          );
          if (nestedKey.isNotEmpty &&
              (item[nestedKey]['SPARE_STATUS'] ?? '')
                      .toString()
                      .toLowerCase() ==
                  'approved') {
            isApproved = true;
          }
        }

        if (isApproved) {
          if (nestedKey.isEmpty) {
            return {...item, 'SPARE_STATUS': 'Used'};
          } else {
            final nestedMap = Map<String, dynamic>.from(item[nestedKey]);
            nestedMap['SPARE_STATUS'] = 'Used';
            return {nestedKey: nestedMap};
          }
        }
        return item;
      }).toList();

      batch.update(
        db.collection('SERVICE_REQUEST').doc(currentRequestId),
        {'SPARE_PARTS_LIST': updatedSpareList},
      );

      await batch.commit();
      print("✅ Stock Deducted & Status Updated to 'Used' successfully!");
    } catch (e) {
      print("❌ Error in _deductSparePartsStock: $e");
    }
  }

  Map<String, int> _aggregateTransferQuantities(
      List<QueryDocumentSnapshot> docs) {
    final Map<String, int> totals = {};
    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>?;
      final products = List.from(data?['OTHER_PRODUCTS'] ?? []);
      for (var p in products) {
        final productMap = p as Map<String, dynamic>;
        if (productMap['productCategory'] == 'Spare Parts') {
          final pid = productMap['productId'] as String? ?? '';
          if (pid.isNotEmpty) {
            final qty = (productMap['quantity'] ?? 0) as int;
            totals[pid] = (totals[pid] ?? 0) + qty;
          }
        }
      }
    }
    return totals;
  }
}
