// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
// import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CustomerDetails_edit.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../Sales Executive/controller/salesExecutiveProvider.dart';
// import '../views/widgets/copy_to_clipboard_widget.dart';
//
// class Customerdetails_Viewmore extends StatefulWidget {
//   String CustID;
//
//   Customerdetails_Viewmore({super.key, required this.CustID});
//
//   @override
//   State<Customerdetails_Viewmore> createState() =>
//       _Customerdetails_ViewmoreState();
// }
//
// class _Customerdetails_ViewmoreState extends State<Customerdetails_Viewmore> {
//   bool _isDropdownVisible = true;
//
//   void _toggleDropdown() {
//     setState(() {
//       _isDropdownVisible = !_isDropdownVisible;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Padding(
//       padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
//       child: Consumer2<CustomerCareWebMainProvider,SalesExecutiveProvider>(
//         builder: (context, value,salesPro, child) {
//           // Fetch CUSTOMER_PHONE as a List<String>
//           List<String> phoneNumbers = value.getCustomerListValue("CUSTOMER_PHONE_NUMBERS", []);
//
//           return Column(
//             children: [
//               _isDropdownVisible
//                   ? Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text_Widget(
//                         text: "Customer Details",
//                         fontSize: font14,
//                         fontweight: wt600,
//                         color: black1111,
//                       ),
//                       InkWell(
//                         onTap: _toggleDropdown,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text_Widget(
//                               text: "View Less",
//                               fontSize: font11,
//                               fontweight: wt500,
//                               color: blue3F9D,
//                             ),
//                             const Icon(
//                               Icons.keyboard_arrow_up,
//                               color: blue3F9D,
//                               size: 12,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT10,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("CUSTOMER_NAME", "-"),
//                                 fontSize: font14,
//                                 fontweight: wt500,
//                               ),
//                               sizedBoxWT5,
//                               buildCopyIcon(
//                                 textToCopy: value.getCustomerValue("CUSTOMER_NAME", "-"),
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT5,
//                           Row(
//                             children: [
//                               Container(
//                                 height: height / 35,
//                                 width: width / 10,
//                                 decoration: BoxDecoration(
//                                   color: blueF3FF,
//                                   borderRadius: BorderRadius.circular(18),
//                                 ),
//                                 child: Center(
//                                   child: Text_Widget(
//                                     // text: value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
//                                     text: value.getCustomerValue("CUSTOMER_ID", "-"),
//                                     fontSize: font10,
//                                     color: blue3F9D,
//                                     fontweight: wt600,
//                                   ),
//                                 ),
//                               ),
//                               sizedBoxWT5,
//                               // const CircleAvatar(
//                               //   backgroundColor: blueF3FF,
//                               //   radius: 10,
//                               //   child: Icon(
//                               //     Icons.copy,
//                               //     color: blue3F9D,
//                               //     size: 12,
//                               //   ),
//                               // ),
//                               buildCopyIcon(
//                                 textToCopy: widget.CustID,
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           // const CircleAvatar(
//                           //   backgroundColor: greenCB00,
//                           //   radius: 15,
//                           //   child: Icon(
//                           //     Icons.phone,
//                           //     color: whiteFFFF,
//                           //     size: 13,
//                           //   ),
//                           // ),
//                           // sizedBoxWT20,
//                           ///chat
//                           // const CircleAvatar(
//                           //   backgroundColor: greenCB00,
//                           //   radius: 15,
//                           //   child: Icon(
//                           //     Icons.chat,
//                           //     color: whiteFFFF,
//                           //     size: 13,
//                           //   ),
//                           // ),
//                           sizedBoxWT20,
//                           InkWell(
//                             onTap: () async {
//                               if (value.customerDetailsForExistingCustomer != null) {
//                                 showDialog(
//                                   context: context,
//                                   builder: (BuildContext context) {
//                                     return EditCustomerCareDetails(cusID: widget.CustID);
//                                   },
//                                 );
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(content: Text("Customer not found. Please try again.")),
//                                 );
//                               }
//                               value.loadCustomerForEdit(widget.CustID);
//
//                             },
//                             child: Container(
//                               width: width / 17,
//                               height: height / 25,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20),
//                                 color: blue8ED0,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   const Icon(
//                                     Icons.edit,
//                                     color: whiteFFFF,
//                                     size: 15,
//                                   ),
//                                   sizedBoxWT5,
//                                   Text_Widget(
//                                     text: "Edit",
//                                     fontSize: font10,
//                                     fontweight: wt500,
//                                     color: whiteFFFF,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT10,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                             text: "Customer Status",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: black1111,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 // text: value.getCustomerValue("CUSTOMER_STATUS", "-"),
//                                 text: value.getCustomerStatus(),
//                                 fontSize: font12,
//                                 fontweight: wt700,
//                                 color: Colors.greenAccent[700],
//                               ),
//                               sizedBoxWT5,
//                               // if(value.getCustomerValue("CUSTOMER_STATUS", "-") != "-")
//                               // buildCopyIcon(
//                               //   textToCopy: value.getCustomerValue("CUSTOMER_STATUS", "-"),
//                               //   context: context, // required to show SnackBar
//                               // ),
//                               if(value.getCustomerStatus() != "-")
//                               buildCopyIcon(
//                                 textToCopy: value.getCustomerStatus(),
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           // Dynamically display all phone numbers
//                           ...phoneNumbers.asMap().entries.map((entry) {
//                             int index = entry.key;
//                             String phone = entry.value;
//                             return Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text_Widget(
//                                   text: "Phone Number ${index + 1}",
//                                   fontSize: font13,
//                                   fontweight: wt400,
//                                   color: grey9B9B,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text_Widget(
//                                       text: phone,
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     ),
//                                     sizedBoxWT5,
//                                     if(phone != "-")
//                                     buildCopyIcon(
//                                       textToCopy: phone,
//                                       context: context, // required to show SnackBar
//                                     ),
//                                   ],
//                                 ),
//                                 sizedBoxHT20,
//                               ],
//                             );
//                           }).toList(),
//                           // If no phone numbers, show a single placeholder
//                           if (phoneNumbers.isEmpty)
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text_Widget(
//                                   text: "Phone Number 1",
//                                   fontSize: font13,
//                                   fontweight: wt400,
//                                   color: grey9B9B,
//                                 ),
//                                 Text_Widget(
//                                   text: "-",
//                                   fontSize: font12,
//                                   fontweight: wt400,
//                                   color: black1111,
//                                 ),
//                                 sizedBoxHT20,
//                               ],
//                             ),
//                           Text_Widget(
//                             text: "Customer ID",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("CUSTOMER_ID", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CUSTOMER_ID", "-") != "-")
//                               buildCopyIcon(
//                                 textToCopy: value.getCustomerValue("CUSTOMER_ID", "-"),
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Location",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               SizedBox(
//                                 // width: width/10,
//                                 child: Text_Widget(
//                                   text: value.getCustomerValue("BUILDING_LOCATION", "-")=="-"?
//                                   value.getCustomerValue("LOCATION", "-"):value.getCustomerValue("BUILDING_LOCATION", "-"),
//                                   fontSize: font12,
//                                   fontweight: wt400,
//                                   color: blue8ED0,
//                                 ),
//                               ),
//                               sizedBoxWT5,
//                               (value.getCustomerValue("BUILDING_LOCATION", "-") != "-") ?
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("BUILDING_LOCATION", "-"),
//                                   context: context, // required to show SnackBar
//                                 )
//                                   :buildCopyIcon(
//                                 textToCopy: value.getCustomerValue("LOCATION", "-"),
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Street Name",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("STREET_NAME", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("STREET_NAME", "-") != "-")
//                               buildCopyIcon(
//                                 textToCopy: value.getCustomerValue("STREET_NAME", "-"),
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Sales Executive",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               FutureBuilder<String>(
//                                 future: value.fetchSalesExecutiveName(value.getCustomerValue("ROUTE_NUMBER", "-")),
//                                 builder: (context, snapshot) {
//                                    if (snapshot.hasError) {
//                                     return Text_Widget(
//                                       text: "Error",
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     );
//                                   }
//                                    else if (snapshot.hasData) {
//                                     return Text_Widget(
//                                       text: snapshot.data ?? "No Name",
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     );
//                                   } else {
//                                     return Text_Widget(
//                                       text: "No Data",
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     );
//                                   }
//                                 },
//                               ),
//                               sizedBoxWT5,
//                               if(value.fetchSalesExecutiveName(value.getCustomerValue("ROUTE_NUMBER", "-")).toString() != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.fetchSalesExecutiveName(value.getCustomerValue("ROUTE_NUMBER", "-")).toString(),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Building Number",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("BUILDING_NUMBER", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("BUILDING_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("BUILDING_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Previous Supplier",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("CURRENT_SUPPLIER", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CURRENT_SUPPLIER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("CURRENT_SUPPLIER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                             text: "Weekly Average Consumption",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 // text: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
//                                 text:salesPro. customerAverageConsumption.toString(),
//                                 fontSize: font12,
//                                 fontweight: wt700,
//                                 color: blue8ED0,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "WhatsApp Number",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("WHATSAPP_NUMBER", value.getCustomerValue("CUSTOMER_WHATSAP", "-")),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("WHATSAPP_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("WHATSAPP_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Service Day",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("DELIVERY_DAY", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("DELIVERY_DAY", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("DELIVERY_DAY", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Emirates",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("REGION", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("REGION", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("REGION", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Main Road",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("MAIN_ROAD", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("MAIN_ROAD", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("MAIN_ROAD", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Salesman",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               FutureBuilder<String>(
//                                 future: value.fetchSalesManName(value.getCustomerValue("ROUTE_NUMBER", "-")),
//                                 builder: (context, snapshot) {
//                                    if (snapshot.hasError) {
//                                     return Text_Widget(
//                                       text: "Error",
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     );
//                                   } else if (snapshot.hasData) {
//                                     return Text_Widget(
//                                       text: snapshot.data ?? "No Name",
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     );
//                                   } else {
//                                     return Text_Widget(
//                                       text: "No Data",
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     );
//                                   }
//                                 },
//                               ),
//                               sizedBoxWT5,
//                               if(value.fetchSalesManName(value.getCustomerValue("ROUTE_NUMBER", "-")).toString() != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.fetchSalesManName(value.getCustomerValue("ROUTE_NUMBER", "-")).toString(),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Floor",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("FLOOR", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("FLOOR", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("FLOOR", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           // Text_Widget(
//                           //   text: "Previous Weekly Consumption",
//                           //   fontSize: font13,
//                           //   fontweight: wt400,
//                           //   color: grey9B9B,
//                           // ),
//                           // Row(
//                           //   children: [
//                           //     Text_Widget(
//                           //       text: value.getCustomerValue("WEEKLY_CONSUMPTION", "-"),
//                           //       fontSize: font12,
//                           //       fontweight: wt400,
//                           //       color: black1111,
//                           //     ),
//                           //     sizedBoxWT5,
//                           //     if(value.getCustomerValue("WEEKLY_CONSUMPTION", "-") != "-")
//                           //       buildCopyIcon(
//                           //         textToCopy: value.getCustomerValue("WEEKLY_CONSUMPTION", "-"),
//                           //         context: context, // required to show SnackBar
//                           //       ),
//                           //   ],
//                           // ),
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           sizedBoxHT10,
//
//                           Text_Widget(
//                             text: "Customer Price",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 // text: "${value.getCustomerValue("BOTTLE_PRIZE", "-")} AED",
//                                 text: "${value.getCustomerValue("CUSTOMER_PRICE", "-")} AED",
//                                 fontSize: font12,
//                                 fontweight: wt700,
//                                 color: blue3F9D,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CUSTOMER_PRICE", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("CUSTOMER_PRICE", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Joined Date",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getFormattedDate("ADDED_BY_DATE_MILLIS", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("ADDED_BY_DATE_MILLIS", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("ADDED_BY_DATE_MILLIS", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Next Service Date",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 // text: value.getFormattedDate("DELIVARY_DATE", "-"),
//                                 text: value.getNextDeliveryDate(value.getCustomerValue("DELIVERY_DAY", "-")),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("DELIVARY_DATE", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("DELIVARY_DATE", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Email",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("EMAIL_ID", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: blue8ED0,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("EMAIL_ID", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("EMAIL_ID", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Landmark",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("LAND_MARK", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("LAND_MARK", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("LAND_MARK", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Building Name",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("BUILDING_NAME", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("BUILDING_NAME", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("BUILDING_NAME", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Room Number",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("ROOM_NUMBER", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("ROOM_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("ROOM_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT10,
//                           Text_Widget(
//                             text: "Route",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("ROUTE_NUMBER", "-"),
//                                 fontSize: font12  ,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("ROUTE_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("ROUTE_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT10,
//
//                         ],
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT10,
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                             text: "Remarks",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("REMARKS", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("REMARKS", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("REMARKS", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               )
//                   : Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text_Widget(
//                         text: "Customer Details",
//                         fontSize: font18,
//                         fontweight: wt600,
//                         color: black1111,
//                       ),
//                       InkWell(
//                         onTap: _toggleDropdown,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text_Widget(
//                               text: "View More",
//                               fontSize: font11,
//                               fontweight: wt500,
//                               color: blue3F9D,
//                             ),
//                             const Icon(
//                               Icons.keyboard_arrow_down,
//                               color: blue3F9D,
//                               size: 12,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT10,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("CUSTOMER_NAME", "-"),
//                                 fontSize: font14,
//                                 fontweight: wt500,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CUSTOMER_NAME", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("CUSTOMER_NAME", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT5,
//                           Row(
//                             children: [
//                               Container(
//                                 height: height / 35,
//                                 width: width / 10,
//                                 decoration: BoxDecoration(
//                                   color: blueF3FF,
//                                   borderRadius: BorderRadius.circular(18),
//                                 ),
//                                 child: Center(
//                                   child: Text_Widget(
//                                     // text: value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
//                                     text: widget.CustID,
//                                     fontSize: font12,
//                                     color: blue3F9D,
//                                     fontweight: wt600,
//                                   ),
//                                 ),
//                               ),
//                               sizedBoxWT5,
//                               // const CircleAvatar(
//                               //   backgroundColor: blueF3FF,
//                               //   radius: 10,
//                               //   child: Icon(
//                               //     Icons.copy,
//                               //     color: blue3F9D,
//                               //     size: 12,
//                               //   ),
//                               // ),
//                               buildCopyIcon(
//                                 textToCopy: widget.CustID,
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           // const CircleAvatar(
//                           //   backgroundColor: greenCB00,
//                           //   radius: 15,
//                           //   child: Icon(
//                           //     Icons.phone,
//                           //     color: whiteFFFF,
//                           //     size: 13,
//                           //   ),
//                           // ),
//                           // sizedBoxWT20,
//                           ///chat
//                           // const CircleAvatar(
//                           //   backgroundColor: greenCB00,
//                           //   radius: 15,
//                           //   child: Icon(
//                           //     Icons.chat,
//                           //     color: whiteFFFF,
//                           //     size: 13,
//                           //   ),
//                           // ),
//                           sizedBoxWT20,
//                           InkWell(
//                             onTap: () async {
//                               final value = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
//                               if (value.customerDetailsForExistingCustomer != null) {
//                                 await showDialog(
//                                   context: context,
//                                   builder: (BuildContext context) => EditCustomerCareDetails(cusID: widget.CustID),
//                                 );
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(content: Text("Customer not found. Please try again.")),
//                                 );
//                               }
//                               value.loadCustomerForEdit(widget.CustID);
//                             },
//                             child: Container(
//                               width: width / 17,
//                               height: height / 25,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20),
//                                 color: blue8ED0,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   const Icon(Icons.edit, color: whiteFFFF, size: 15),
//                                   sizedBoxWT5,
//                                   Text_Widget(text: "Edit", fontSize: font10, fontweight: wt500, color: whiteFFFF),
//                                 ],
//                               ),
//                             ),
//                           ),                        ],
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT10,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                             text: "Customer Status",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: black1111,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("CUSTOMER_STATUS", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt700,
//                                 color: Colors.orange,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CUSTOMER_STATUS", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("CUSTOMER_STATUS", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           // Display up to two phone numbers in collapsed view
//                           ...phoneNumbers.asMap().entries.take(2).map((entry) {
//                             int index = entry.key;
//                             String phone = entry.value;
//                             return Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text_Widget(
//                                   text: "Phone Number ${index + 1}",
//                                   fontSize: font13,
//                                   fontweight: wt400,
//                                   color: grey9B9B,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text_Widget(
//                                       text: phone,
//                                       fontSize: font12,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     ),
//                                     sizedBoxWT5,
//                                     if(phone != "-")
//                                       buildCopyIcon(
//                                         textToCopy: phone,
//                                         context: context, // required to show SnackBar
//                                       ),
//                                   ],
//                                 ),
//                                 sizedBoxHT20,
//                               ],
//                             );
//                           }).toList(),
//                           // If fewer than two phone numbers, show placeholders
//                           if (phoneNumbers.length < 2)
//                             ...List.generate(2 - phoneNumbers.length, (index) {
//                               return Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text_Widget(
//                                     text: "Phone Number ${phoneNumbers.length + index + 1}",
//                                     fontSize: font13,
//                                     fontweight: wt400,
//                                     color: grey9B9B,
//                                   ),
//                                   Text_Widget(
//                                     text: "-",
//                                     fontSize: font12,
//                                     fontweight: wt400,
//                                     color: black1111,
//                                   ),
//                                   sizedBoxHT20,
//                                 ],
//                               );
//                             }),
//                           Text_Widget(
//                             text: "Emirates",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("REGION", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("REGION", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("REGION", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Location",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               SizedBox(
//                                 // width: width/10,
//                                 child: Text_Widget(
//                                   text: value.getCustomerValue("BUILDING_LOCATION", "-")=="-"?
//                                   value.getCustomerValue("LOCATION", "-"):value.getCustomerValue("BUILDING_LOCATION", "-"),
//                                   fontSize: font12,
//                                   fontweight: wt400,
//                                   color: blue8ED0,
//                                 ),
//                               ),
//                               sizedBoxWT5,
//                               (value.getCustomerValue("BUILDING_LOCATION", "-") != "-") ?
//                               buildCopyIcon(
//                                 textToCopy: value.getCustomerValue("BUILDING_LOCATION", "-"),
//                                 context: context, // required to show SnackBar
//                               )
//                                   :buildCopyIcon(
//                                 textToCopy: value.getCustomerValue("LOCATION", "-"),
//                                 context: context, // required to show SnackBar
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Landmark",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("LAND_MARK", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("LAND_MARK", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("LAND_MARK", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Floor",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("FLOOR", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("FLOOR", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("FLOOR", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                         ],
//                       ),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                             text: "Weekly Average Consumption",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt700,
//                                 color: blue8ED0,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Route",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("ROUTE_NUMBER", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("ROUTE_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("ROUTE_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Street Name",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("STREET_NAME", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("STREET_NAME", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("STREET_NAME", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Building Name",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("BUILDING_NAME", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("BUILDING_NAME", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("BUILDING_NAME", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Room Number",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("ROOM_NUMBER", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("ROOM_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("ROOM_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT45,
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                             text: "Customer Price",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: "${value.getCustomerValue("CUSTOMER_PRICE", "-")} AED",
//                                 fontSize: font12,
//                                 fontweight: wt700,
//                                 color: blue3F9D,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("CUSTOMER_PRICE", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("CUSTOMER_PRICE", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "WhatsApp Number",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("WHATSAPP_NUMBER", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("WHATSAPP_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("WHATSAPP_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Service Day",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("DELIVERY_DAY", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("DELIVERY_DAY", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("DELIVERY_DAY", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Main Road",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("MAIN_ROAD", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("MAIN_ROAD", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("MAIN_ROAD", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Text_Widget(
//                             text: "Building Number",
//                             fontSize: font13,
//                             fontweight: wt400,
//                             color: grey9B9B,
//                           ),
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: value.getCustomerValue("BUILDING_NUMBER", "-"),
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               sizedBoxWT5,
//                               if(value.getCustomerValue("BUILDING_NUMBER", "-") != "-")
//                                 buildCopyIcon(
//                                   textToCopy: value.getCustomerValue("BUILDING_NUMBER", "-"),
//                                   context: context, // required to show SnackBar
//                                 ),
//                             ],
//                           ),
//                           sizedBoxHT45,
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CustomerDetails_edit.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/utils/extention.dart';

import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../views/widgets/copy_to_clipboard_widget.dart';

class Customerdetails_Viewmore extends StatefulWidget {
  String CustID;

  Customerdetails_Viewmore({super.key, required this.CustID});

  @override
  State<Customerdetails_Viewmore> createState() =>
      _Customerdetails_ViewmoreState();
}

class _Customerdetails_ViewmoreState extends State<Customerdetails_Viewmore> {
  bool _isDropdownVisible = true;

  String salesExecutiveName = "Loading...";
  String salesManName = "Loading...";

  @override
  void initState() {
    super.initState();
    _fetchNames();
  }

  void _fetchNames() {
    final value = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    String route = value.getCustomerValue("ROUTE_NUMBER", "-");
    String region = value.getCustomerValue("REGION", "-");
    String section = value.getCustomerValue("SECTION", "-");
    print("fetched route is.......... $route");

    value.fetchSalesExecutiveName(route, region).then((name) {
      setState(() {
        salesExecutiveName = name ?? "No Name";
      });
    }).catchError((error) {
      setState(() {
        salesExecutiveName = "Error";
      });
    });

    value.fetchSalesManName(route,region,section).then((name) {
      setState(() {
        salesManName = name ?? "No Name";
      });
    }).catchError((error) {
      setState(() {
        salesManName = "Error";
      });
    });
  }

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
      child: Consumer2<CustomerCareWebMainProvider,SalesExecutiveProvider>(
        builder: (context, value,salesPro, child) {
          // Fetch CUSTOMER_PHONE as a List<String>
          List<String> phoneNumbers = value.getCustomerListValue("CUSTOMER_PHONE_NUMBERS", []);

          return Column(
            children: [
              _isDropdownVisible
                  ? Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Customer Details",
                        fontSize: font14,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: _toggleDropdown,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: "View Less",
                                  fontSize: font11,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                                const Icon(
                                  Icons.keyboard_arrow_up,
                                  color: blue3F9D,
                                  size: 12,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          InkWell(
                            onTap: () {
                              final customerCode = value.getCustomerValue('', '', key1: 'CUSTOMER_CODE');
                              final customerId = value.getCustomerValue('CUSTOMER_ID', '-');

                              String customerDetails =
                                  "Customer Code : ${customerCode.isNotEmpty ? customerCode : '-'}\n"
                                  "Name : ${value.getCustomerValue('CUSTOMER_NAME', '-')}\n"
                                  "Number : ${phoneNumbers.isNotEmpty ? phoneNumbers.join(', ') : '-'}\n"
                                  "Route : ${value.getCustomerValue('ROUTE_NUMBER', '-')}\n"
                                  "Section : ${value.getCustomerValue('SECTION', '-')}\n"
                                  "Location : ${value.getCustomerValue('BUILDING_LOCATION', '-') == '-'
                                  ? value.getCustomerValue('LOCATION', '-')
                                  : value.getCustomerValue('BUILDING_LOCATION', '-')}\n"
                                  "Building : ${value.getCustomerValue('BUILDING_NAME', '-')}\n"
                                  "Building Number : ${value.getCustomerValue('BUILDING_NUMBER', '-')}\n"
                                  "Floor : ${value.getCustomerValue('FLOOR', '-')}\n"
                                  "Room : ${value.getCustomerValue('ROOM_NUMBER', '-')}\n"
                                  "Service Day : ${value.getCustomerValue('DELIVERY_DAY', '-')}\n"
                                  "Customer ID : ${customerId.isNotEmpty ? customerId : '-'}";

                              Clipboard.setData(ClipboardData(text: customerDetails));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Customer details copied to clipboard'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.copy, size: 12, color: blue3F9D),
                                const SizedBox(width: 2),
                                Text_Widget(
                                  text: "Copy profile",
                                  fontSize: font11,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("CUSTOMER_NAME", "-"),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              sizedBoxWT5,
                              buildCopyIcon(
                                textToCopy: value.getCustomerValue("CUSTOMER_NAME", "-"),
                                context: context, // required to show SnackBar
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            children: [
                              Container(
                                height: height / 35,
                                width: width / 10,
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Center(
                                  child: Text_Widget(
                                    // text: value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
                                    text: value.getCustomerValue("CUSTOMER_ID", "-",key1: "CUSTOMER_CODE"),
                                    fontSize: font10,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              // const CircleAvatar(
                              //   backgroundColor: blueF3FF,
                              //   radius: 10,
                              //   child: Icon(
                              //     Icons.copy,
                              //     color: blue3F9D,
                              //     size: 12,
                              //   ),
                              // ),
                              buildCopyIcon(
                                textToCopy:value.getCustomerValue("CUSTOMER_ID", "-",key1: "CUSTOMER_CODE"),
                                context: context, // required to show SnackBar
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: "Customer Status",
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              Row(
                                children: [
                                  Text_Widget(
                                    text: value.getCustomerStatus(),
                                    fontSize: font11,
                                    fontweight: wt700,
                                    color: Colors.greenAccent[700],
                                  ),
                                  sizedBoxWT5,
                                  if(value.getCustomerStatus() != "-")
                                    buildCopyIcon(
                                      textToCopy: value.getCustomerStatus(),
                                      context: context, // required to show SnackBar
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Column(
                    children: [
                      // Row 1: Route, Location, Building Name
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Route", value.getCustomerValue("ROUTE_NUMBER", "-"), context, value),
                          _buildDetailCell("Location", value.getCustomerValue("BUILDING_LOCATION", "-") == "-" ? value.getCustomerValue("LOCATION", "-") : value.getCustomerValue("BUILDING_LOCATION", "-"), context, value, isLink: true),
                          _buildDetailCell("Building Name", value.getCustomerValue("BUILDING_NAME", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 2: Building Number, Floor, Room Number
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Building Number", value.getCustomerValue("BUILDING_NUMBER", "-"), context, value),
                          _buildDetailCell("Floor", value.getCustomerValue("FLOOR", "-"), context, value),
                          _buildDetailCell("Room Number", value.getCustomerValue("ROOM_NUMBER", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 3: Phone Numbers & Customer ID
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Phone Number 1", phoneNumbers.isNotEmpty ? phoneNumbers[0] : "-", context, value),
                          _buildDetailCell("Phone Number 2", phoneNumbers.length > 1 ? phoneNumbers[1] : "-", context, value),
                          _buildDetailCell("Customer ID",
                           value.getCustomerValue("CUSTOMER_CODE", "-").toString().trim().isNotEmpty 
                           ? value.getCustomerValue("CUSTOMER_CODE", "-") 
                           : value.getCustomerValue("CUSTOMER_ID", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Street Name", value.getCustomerValue("STREET_NAME", "-"), context, value),
                          _buildConditionalDetailCell(
                            "Sales Executive",
                            salesExecutiveName,
                            context,
                            value,
                            isVisible: salesExecutiveName != "No Name" && salesExecutiveName != "NIL" && salesExecutiveName != "Error" && salesExecutiveName != "-",
                          ),
                          _buildDetailCell("Previous Supplier", value.getCustomerValue("CURRENT_SUPPLIER", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 5: Weekly Cons., WhatsApp, Service Day
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Weekly Average Consumption", salesPro.customerAverageConsumption.toString(), context, value, isBold: true, color: blue8ED0),
                          _buildDetailCell("WhatsApp Number", value.getCustomerValue("WHATSAPP_NUMBER", value.getCustomerValue("CUSTOMER_WHATSAP", "-")), context, value),
                          _buildServiceDayCell(context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 6: Emirates, Main Road, Salesman
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Emirates", value.getCustomerValue("REGION", "-"), context, value),
                          _buildDetailCell("Main Road", value.getCustomerValue("MAIN_ROAD", "-"), context, value),
                          _buildDetailCell("Salesman", salesManName, context, value, isExpandedText: true),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 7: Customer Type, Customer Price, Joined Date
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Customer Type", value.getCustomerValue("CUSTOMER_CATEGORY", "-"), context, value),
                          _buildDetailCell(
                            "Customer Price",
                            "${double.tryParse(value.getCustomerValue("CUSTOMER_PRICE", "0"))?.toStringAsFixed(2) ?? "0.00"} AED",
                            context,
                            value,
                            isBold: true,
                            color: blue3F9D,
                          ),
                          _buildDetailCell("Joined Date", value.getFormattedDate("ADDED_BY_DATE_MILLIS", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 8: Next Service Date, Email, Landmark
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell(
                            "Next Service Date",
                            (value.getCustomerValue("DELIVERY_DAY", "-") != "-" && value.getCustomerValue("DELIVERY_DAY", "-").trim().isNotEmpty)
                                ? value.getNextDeliveryDate(value.getCustomerValue("DELIVERY_DAY", "-"))
                                : '-',
                            context,
                            value,
                          ),
                          _buildDetailCell("Email", value.getCustomerValue("EMAIL_ID", "-"), context, value, color: blue8ED0),
                          _buildDetailCell("Landmark", value.getCustomerValue("LAND_MARK", "-"), context, value),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Remarks",
                            fontSize: font13,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("REMARKS", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("REMARKS", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("REMARKS", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),

                        ],
                      ),

                    ],
                  ),
                ],
              )
                  : Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Customer Details",
                        fontSize: font18,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: _toggleDropdown,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: "View More",
                                  fontSize: font11,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                                const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: blue3F9D,
                                  size: 12,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          InkWell(
                            onTap: () {
                              String customerDetails = "Customer Code : ${value.getCustomerValue('CUSTOMER_ID', '-', key1: 'CUSTOMER_CODE')}\n"
                                  "Name : ${value.getCustomerValue('CUSTOMER_NAME', '-')}\n"
                                  "Number : ${phoneNumbers.isNotEmpty ? phoneNumbers.join(', ') : '-'}\n"
                                  "Route : ${value.getCustomerValue('ROUTE_NUMBER', '-')}\n"
                                  "Location : ${value.getCustomerValue('BUILDING_LOCATION', '-') == '-' ? value.getCustomerValue('LOCATION', '-') : value.getCustomerValue('BUILDING_LOCATION', '-')}\n"
                                  "Building : ${value.getCustomerValue('BUILDING_NAME', '-')}\n"
                                  "Building Number : ${value.getCustomerValue('BUILDING_NUMBER', '-')}\n"
                                  "Floor : ${value.getCustomerValue('FLOOR', '-')}\n"
                                  "Room : ${value.getCustomerValue('ROOM_NUMBER', '-')}\n"
                                  "Service Day : ${value.getCustomerValue('DELIVERY_DAY', '-')}";

                              Clipboard.setData(ClipboardData(text: customerDetails));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Customer details copied to clipboard'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.copy, size: 12, color: blue3F9D),
                                const SizedBox(width: 2),
                                Text_Widget(
                                  text: "Copy",
                                  fontSize: font11,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("CUSTOMER_NAME", "-"),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("CUSTOMER_NAME", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("CUSTOMER_NAME", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            children: [
                              Container(
                                height: height / 35,
                                width: width / 10,
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Center(
                                  child: Text_Widget(
                                    // text: value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
                                    text: widget.CustID,
                                    fontSize: font12,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              // const CircleAvatar(
                              //   backgroundColor: blueF3FF,
                              //   radius: 10,
                              //   child: Icon(
                              //     Icons.copy,
                              //     color: blue3F9D,
                              //     size: 12,
                              //   ),
                              // ),
                              buildCopyIcon(
                                textToCopy: widget.CustID,
                                context: context, // required to show SnackBar
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: "Customer Status",
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              Row(
                                children: [
                                  Text_Widget(
                                    text: value.getCustomerValue("CUSTOMER_STATUS", "-"),
                                    fontSize: font11,
                                    fontweight: wt700,
                                    color: Colors.orange,
                                  ),
                                  sizedBoxWT5,
                                  if(value.getCustomerValue("CUSTOMER_STATUS", "-") != "-")
                                    buildCopyIcon(
                                      textToCopy: value.getCustomerValue("CUSTOMER_STATUS", "-"),
                                      context: context, // required to show SnackBar
                                    ),
                                ],
                              ),
                            ],
                          ),
                          sizedBoxWT20,
                          InkWell(
                            onTap: () async {
                              final value = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              if (value.customerDetailsForExistingCustomer != null) {
                                await showDialog(
                                  context: context,
                                  builder: (BuildContext context) => EditCustomerCareDetails(cusID: widget.CustID),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Customer not found. Please try again.")),
                                );
                              }
                              value.loadCustomerForEdit(widget.CustID);
                            },
                            child: Container(
                              width: width / 17,
                              height: height / 25,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: blue8ED0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.edit, color: whiteFFFF, size: 15),
                                  sizedBoxWT5,
                                  Text_Widget(text: "Edit", fontSize: font10, fontweight: wt500, color: whiteFFFF),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Column(
                    children: [
                      // Row 1: Route, Location, Building Name
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Route", value.getCustomerValue("ROUTE_NUMBER", "-"), context, value),
                          _buildDetailCell("Location", value.getCustomerValue("BUILDING_LOCATION", "-") == "-" ? value.getCustomerValue("LOCATION", "-") : value.getCustomerValue("BUILDING_LOCATION", "-"), context, value, isLink: true),
                          _buildDetailCell("Building Name", value.getCustomerValue("BUILDING_NAME", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 2: Building Number, Floor, Room Number
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Building Number", value.getCustomerValue("BUILDING_NUMBER", "-"), context, value),
                          _buildDetailCell("Floor", value.getCustomerValue("FLOOR", "-"), context, value),
                          _buildDetailCell("Room Number", value.getCustomerValue("ROOM_NUMBER", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 3: Phone Numbers & Emirates
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Phone Number 1", phoneNumbers.isNotEmpty ? phoneNumbers[0] : "-", context, value),
                          _buildDetailCell("Phone Number 2", phoneNumbers.length > 1 ? phoneNumbers[1] : "-", context, value),
                          _buildDetailCell("Emirates", value.getCustomerValue("REGION", "-"), context, value),
                        ],
                      ),
                      sizedBoxHT20,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Street Name", value.getCustomerValue("STREET_NAME", "-"), context, value),
                          _buildDetailCell("WhatsApp Number", value.getCustomerValue("WHATSAPP_NUMBER", "-"), context, value),
                          _buildDetailCell(
                            "Customer Price",
                            "${double.tryParse(value.getCustomerValue("CUSTOMER_PRICE", "0"))?.toStringAsFixed(2) ?? "0.00"} AED",
                            context,
                            value,
                            isBold: true,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row 5: Weekly Cons., Service Day, Main Road
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailCell("Weekly Average Consumption", value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"), context, value, isBold: true, color: blue8ED0),
                          _buildServiceDayCell(context, value),
                          _buildDetailCell("Main Road", value.getCustomerValue("MAIN_ROAD", "-"), context, value),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDetailCell(String label, String valueTxt, BuildContext context, CustomerCareWebMainProvider provider, {bool isLink = false, bool isBold = false, Color? color, bool isExpandedText = false}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: font13,
            fontweight: wt400,
            color: grey9B9B,
          ),
          Row(
            children: [
              isExpandedText 
                ? Expanded(
                    child: Text_Widget(
                      text: valueTxt,
                      fontSize: font12,
                      fontweight: isBold ? wt700 : wt400,
                      color: color ?? (isLink ? blue3F9D : black1111),
                    ),
                  )
                : Text_Widget(
                    text: valueTxt,
                    fontSize: font12,
                    fontweight: isBold ? wt700 : wt400,
                    color: color ?? (isLink ? blue3F9D : black1111),
                  ),
              sizedBoxWT5,
              if (valueTxt != "-" && valueTxt != "Loading..." && valueTxt != "Error" && valueTxt != "No Name")
                buildCopyIcon(
                  textToCopy: valueTxt,
                  context: context,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConditionalDetailCell(String label, String valueTxt, BuildContext context, CustomerCareWebMainProvider provider, {required bool isVisible}) {
    return Expanded(
      child: isVisible 
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: label,
                fontSize: font13,
                fontweight: wt400,
                color: grey9B9B,
              ),
              Row(
                children: [
                  Text_Widget(
                    text: valueTxt,
                    fontSize: font12,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  sizedBoxWT5,
                  if (valueTxt != "-" && valueTxt != "Loading..." && valueTxt != "Error" && valueTxt != "No Name")
                    buildCopyIcon(
                      textToCopy: valueTxt,
                      context: context,
                    ),
                ],
              ),
            ],
          )
        : const SizedBox.shrink(),
    );
  }

  Widget _buildServiceDayCell(BuildContext context, CustomerCareWebMainProvider provider) {
    String deliveryDay = provider.getCustomerValue("DELIVERY_DAY", "-");
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: "Service Day",
            fontSize: font13,
            fontweight: wt400,
            color: grey9B9B,
          ),
          Row(
            children: [
              if (deliveryDay == "-")
                Text_Widget(
                  text: "-",
                  fontSize: font12,
                  fontweight: wt400,
                  color: black1111,
                )
              else
                Expanded(
                  child: Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    children: deliveryDay
                        .split(",")
                        .map((day) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: day.trim(),
                        fontSize: font10,
                        color: blue3F9D,
                        fontweight: wt600,
                      ),
                    ))
                        .toList(),
                  ),
                ),
              sizedBoxWT5,
              if (deliveryDay != "-" && deliveryDay.trim().isNotEmpty)
                buildCopyIcon(
                  textToCopy: deliveryDay,
                  context: context,
                ),
            ],
          ),
        ],
      ),
    );
  }
}