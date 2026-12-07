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

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CustomerDetails_edit.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../views/widgets/copy_to_clipboard_widget.dart';

class Customerdetails_Viewmore extends StatefulWidget {
  final String CustID;
  final ValueChanged<bool>? onToggleDropdown;

  Customerdetails_Viewmore({
    super.key,
    required this.CustID,
    this.onToggleDropdown,
  });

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
    // Use PostFrameCallback to ensure the first build completes before fetching names
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchNames());
  }

  void _fetchNames() {
    final value =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    String route = value.getCustomerValue("ROUTE_NUMBER", "-");
    String region = value.getCustomerValue("REGION", "-");
    String section = value.getCustomerValue("SECTION", "-");

    // Fetch names in parallel for efficiency
    Future.wait([
      value.fetchSalesExecutiveName(route, region),
      value.fetchSalesManName(route, region, section),
    ]).then((results) {
      if (mounted) {
        setState(() {
          salesExecutiveName = results[0] ?? "No Name";
          salesManName = results[1] ?? "No Name";
        });
      }
    }).catchError((error) {
      if (mounted) {
        setState(() {
          salesExecutiveName = "Error";
          salesManName = "Error";
        });
      }
    });
  }

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
    if (widget.onToggleDropdown != null) {
      widget.onToggleDropdown!(_isDropdownVisible);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
        builder: (context, value, salesPro, child) {
          // --- CACHE ALL VALUES ONCE AT START OF BUILD ---
          final phoneNumbers =
              value.getCustomerListValue("CUSTOMER_PHONE_NUMBERS", []);
          final customerName = value.getCustomerValue("CUSTOMER_NAME", "-");
          final bldgLoc = value.getCustomerValue("BUILDING_LOCATION", "-");
          final loc = value.getCustomerValue("LOCATION", "-");
          final finalLocation = bldgLoc == "-" ? loc : bldgLoc;
          final deliveryDay = value.getCustomerValue("DELIVERY_DAY", "-");
/////
          // Pack data for the grid methods
          final dataMap = {
            'name': customerName,
            'id': value.getCustomerValue("CUSTOMER_CODE", "-"),
            'code': value.getCustomerValue("CUSTOMER_CODE", "-"),
            'status': value.getCustomerStatus(),
            'STATUS': value.getCustomerValue("STATUS", "-", key1: "status"),
            'route': value.getCustomerValue("ROUTE_NUMBER", "-"),
            'location': loc,
            'bldgLoc': bldgLoc,
            'bldgName': value.getCustomerValue("BUILDING_NAME", "-"),
            'bldgNum': value.getCustomerValue("BUILDING_NUMBER", "-"),
            'floor': value.getCustomerValue("FLOOR", "-"),
            'room': value.getCustomerValue("ROOM_NUMBER", "-"),
            'phone1': phoneNumbers.isNotEmpty ? phoneNumbers[0] : "-",
            'phone2': phoneNumbers.length > 1 ? phoneNumbers[1] : "-",
            'phone3': phoneNumbers.length > 2 ? phoneNumbers[2] : "-",
            'phone4': phoneNumbers.length > 3 ? phoneNumbers[3] : "-",
            'custIdFull': value.getCustomerValue("CUSTOMER_ID", "-"),
            'street': value.getCustomerValue("STREET_NAME", "-"),
            'prevSupplier': value.getCustomerValue("CURRENT_SUPPLIER", "-"),
            'whatsapp': value.getCustomerValue("WHATSAPP_NUMBER",
                value.getCustomerValue("CUSTOMER_WHATSAP", "-")),
            'region': value.getCustomerValue("REGION", "-"),
            'mainRoad': value.getCustomerValue("MAIN_ROAD", "-"),
            'category': value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
            'price':
                "${double.tryParse(value.getCustomerValue("CUSTOMER_PRICE", "0"))?.toStringAsFixed(2) ?? "0.00"} AED",
            'joined': () {
              if (value.customerDetailsForExistingCustomer == null) return "-";
              final cMap = value.customerDetailsForExistingCustomer!;
              final raw = cMap['CUSTOMER_JOINED_DATE'] ??
                  cMap['JOINED_DATE'] ??
                  cMap['customerJoinedDate'] ??
                  cMap['joinedDate'] ??
                  cMap['ADDED_BY_DATE_MILLIS'] ??
                  cMap['ADDED_DATE'] ??
                  cMap['addedDate'] ??
                  cMap['ADDED_DATE_MILLIS'] ??
                  cMap['SALE_DATE'] ??
                  cMap['SALE_DATE_MILLI'] ??
                  cMap['ENQUIRY_DATE'] ??
                  cMap['DATE'] ??
                  cMap['ADDED_BY_DATE'];
              if (raw == null) return "-";
              if (raw is Timestamp) {
                return DateFormat("dd-MM-yyyy").format(raw.toDate());
              }
              if (raw is DateTime) {
                return DateFormat("dd-MM-yyyy").format(raw);
              }
              if (raw is int) {
                final ms = raw < 10000000000 ? raw * 1000 : raw;
                return DateFormat("dd-MM-yyyy")
                    .format(DateTime.fromMillisecondsSinceEpoch(ms));
              }
              if (raw is String) {
                final numVal = int.tryParse(raw);
                if (numVal != null && numVal > 1000000000) {
                  final dt = DateTime.fromMillisecondsSinceEpoch(
                      numVal < 10000000000 ? numVal * 1000 : numVal);
                  return DateFormat("dd-MM-yyyy").format(dt);
                }
                final parsed = DateTime.tryParse(raw);
                if (parsed != null) {
                  return DateFormat("dd-MM-yyyy").format(parsed);
                }
                if (raw.contains('-')) {
                  final parts = raw.split('-');
                  if (parts.length == 3) {
                    if (parts[0].length == 4) {
                      return "${parts[2].padLeft(2, '0')}-${parts[1].padLeft(2, '0')}-${parts[0]}";
                    }
                    return raw;
                  }
                }
                return raw.isNotEmpty ? raw : "-";
              }
              return "-";
            }(),
            'inactiveDate': () {
              if (value.customerDetailsForExistingCustomer == null) return "-";
              final raw = value.customerDetailsForExistingCustomer!['INACTIVE_DATE'] ??
                  value.customerDetailsForExistingCustomer!['inactiveDate'];
              if (raw == null) return "-";
              if (raw is Timestamp) {
                return DateFormat("dd-MM-yyyy").format(raw.toDate());
              }
              if (raw is DateTime) {
                return DateFormat("dd-MM-yyyy").format(raw);
              }
              if (raw is int) {
                final ms = raw < 10000000000 ? raw * 1000 : raw;
                return DateFormat("dd-MM-yyyy")
                    .format(DateTime.fromMillisecondsSinceEpoch(ms));
              }
              if (raw is String) {
                final parsed = DateTime.tryParse(raw);
                if (parsed != null) {
                  return DateFormat("dd-MM-yyyy").format(parsed);
                }
                return raw.isNotEmpty ? raw : "-";
              }
              return "-";
            }(),
            'email': value.getCustomerValue(
                "EMAIL", value.getCustomerValue("EMAIL_ID", "-")),
            'landmark': value.getCustomerValue("LAND_MARK", "-"),
            'remarks': value.getCustomerValue("REMARKS", "-"),
            'commonRemark':
                value.getCustomerValue("CUSTOMER_COMMON_REMARK", "-"),
            'weekly': value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
            'isNewEnquiry':
                value.getCustomerValue("IS_NEW_CUSTOMER_ENQUIRY", "TRUE"),
            'dndStatus': value.getCustomerValue("DND_STATUS", "YES"),
            'added_by': value.getCustomerValue("ADDED_BY_NAME", "-"),
            'isPetBottleCustomer':
                value.getCustomerValue("PET_BOTTLE_CUSTOMER", "-"),
            'ADDED_ADMIN_TYPE': value.getCustomerValue("ADDED_ADMIN_TYPE", "-"),
            'ADDED_BY_NAME': value.getCustomerValue("ADDED_BY_NAME", "-"),
          };

          return Column(
            children: [
              // HEADER ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text_Widget(
                        text: "Customer Details",
                        fontSize: _isDropdownVisible ? font14 : font18,
                        fontweight: wt600,
                      ),
                      if (dataMap['isNewEnquiry'] == "TRUE") ...[
                        sizedBoxWT10,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                  color: Colors.orange[900]!, width: 1)),
                          child: Text_Widget(
                            text: "New Customer Enquiry",
                            fontSize: font10,
                            color: Colors.orange[900],
                            fontweight: wt700,
                          ),
                        ),
                      ] else if (dataMap['isNewEnquiry'] == "FALSE" ||
                          dataMap['isNewEnquiry'] == "false" ||
                          dataMap['isNewEnquiry'] == false) ...[
                        sizedBoxWT10,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                  color: Colors.green[900]!, width: 1)),
                          child: Text_Widget(
                            text: "New Customer",
                            fontSize: font10,
                            color: Colors.green[900],
                            fontweight: wt700,
                          ),
                        ),
                      ],
                      if (dataMap['dndStatus'] == "YES") ...[
                        sizedBoxWT5,
                        Tooltip(
                          message: "Do not disturb",
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 4),
                            // decoration: BoxDecoration(
                            //     border: Border.all(color: Colors.red),
                            //     borderRadius: BorderRadius.circular(4),
                            //     color: redF575A),
                            child: const Icon(
                              Icons.remove_circle,
                              size: 14,
                              color: redF575A,
                            ),
                          ),
                        ),
                      ],
                      dataMap['isPetBottleCustomer'] == "YES"
                          ? sizedBoxWT10
                          : SizedBox(),
                      dataMap['isPetBottleCustomer'] == "YES"
                          ? Image.asset(
                              'assets/petBottles/petBottleCustomerIcon.png',
                              scale: 25,
                            )
                          : SizedBox(),
                      sizedBoxWT10,
                      InkWell(
                        onTap: () {
                          String text = "\nCustomer Code : ${dataMap['id']}"
                              "\nName : ${dataMap['name']}"
                              "\nNumber : ${phoneNumbers.join(', ')}"
                              "\nLocation : $loc"
                              "\nBuilding : ${dataMap['bldgName']}"
                              "\nBuilding Number : ${dataMap['bldgNum']}"
                              "\nFloor  : ${dataMap['floor']}"
                              "\nRoom   : ${dataMap['room']}"
                              "\nService Day   : $deliveryDay"
                              "\nCustomer ID   : ${dataMap['custIdFull']}";
                          Clipboard.setData(ClipboardData(text: text));
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Details copied')));
                        },
                        child: Row(
                          children: [
                            const Icon(Icons.copy, size: 12, color: blue3F9D),
                            sizedBoxWT5,
                            Text_Widget(
                                text: "Copy profile",
                                fontSize: font11,
                                color: blue3F9D),
                          ],
                        ),
                      ),
                    ],
                  ),
                  _buildHeaderActions(value, dataMap, phoneNumbers, deliveryDay,
                      finalLocation, deliveryDay),
                ],
              ),
              sizedBoxHT10,

              // BASIC TOP INFO
              _buildBasicInfoRow(size, dataMap, context, value),
              sizedBoxHT10,

              // DYNAMIC CONTENT (FULL OR COLLAPSED)
              _isDropdownVisible
                  ? _buildDetailedGrid(context, value, salesPro, dataMap)
                  : _buildCollapsedGrid(context, value, dataMap),
            ],
          );
        },
      ),
    );
  }

  // --- HEADER ACTIONS (Toggle) ---
  Widget _buildHeaderActions(
      CustomerCareWebMainProvider value,
      Map<String, String> data,
      List<String> phones,
      String day,
      String loc,
      String deliveryDay) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        InkWell(
          onTap: _toggleDropdown,
          child: Row(
            children: [
              Text_Widget(
                  text: _isDropdownVisible ? "View Less" : "View More",
                  fontSize: font11,
                  color: blue3F9D),
              Icon(
                  _isDropdownVisible
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: blue3F9D,
                  size: 12),
            ],
          ),
        ),
      ],
    );
  }

  // --- BASIC INFO ROW ---
  Widget _buildBasicInfoRow(Size size, Map<String, dynamic> data,
      BuildContext context, CustomerCareWebMainProvider value) {
    final String codeVal = data['code']?.toString().trim() ?? '';
    final bool hasCode = codeVal.isNotEmpty &&
        codeVal != '-' &&
        codeVal.toLowerCase() != 'null' &&
        codeVal.toLowerCase() != 'nil';
    final String displayCode = hasCode ? data['code'] : data['custIdFull'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Text_Widget(
                    text: data['name'], fontSize: font14, fontweight: wt500),
                sizedBoxWT5,
                buildCopyIcon(textToCopy: data['name'], context: context),
                if (data['remarks'] != null &&
                    data['remarks'].toString().trim().isNotEmpty &&
                    data['remarks'].toString().trim() != '-') ...[
                  sizedBoxWT5,
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: blue3F9D, width: 0.5)),
                    child: Text_Widget(
                        text: data['remarks'],
                        fontSize: font10,
                        color: blue3F9D,
                        fontweight: wt600),
                  ),
                ],
                sizedBoxWT12,
                _buildStatusColumn(data, context),
              ]),
              sizedBoxHT5,
              Row(children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      color: redDD100.withOpacity(0.1), borderRadius: BorderRadius.circular(18)),
                  child: Text_Widget(
                      text: displayCode,
                      fontSize: font16,
                      color: redDD100,
                      fontweight: wt800),
                ),
                sizedBoxWT5,
                buildCopyIcon(textToCopy: displayCode, context: context),
                if (data['commonRemark'] != null &&
                    data['commonRemark'].toString().trim().isNotEmpty &&
                    data['commonRemark'].toString().trim() != '-') ...[
                  sizedBoxWT10,
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(
                            text: "remarks: ",
                            fontSize: font11,
                            color: grey5454,
                            fontweight: wt700),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text_Widget(
                                text: data['commonRemark'],
                                fontSize: font11,
                                color: grey5454,
                                fontweight: wt500),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ]),
            ],
          ),
        ),
        // _buildStatusColumn(data, context),
      ],
    );
  }

  Widget _buildStatusColumn(Map<String, dynamic> data, BuildContext context) {

    /// dbstatus = cancelled customer status
    String customerStatus = data['status']?.toString() ?? "-";
    String dbStatus = data['STATUS']?.toString() ?? "-";

    String displayStatus = customerStatus;
    if (dbStatus.toUpperCase() == "CANCEL" &&
        customerStatus.toUpperCase() == "INACTIVE") {
      displayStatus = "CANCEL";
    } else if (customerStatus.toUpperCase() == "INACTIVE") {
      displayStatus = "INACTIVE";
    }

    Color statusColor;

    switch (displayStatus.toUpperCase()) {
      case 'PENDING':
        statusColor = const Color(0xFFFFA726);
        break;

      case 'ACTIVE':
        statusColor = const Color(0xFF4CAF50);
        break;

      case 'CANCELLED':
      case 'CANCEL':
      case 'INACTIVE':
        statusColor = const Color(0xFFC62828);
        break;

      case 'VACATION':
        statusColor = const Color(0xFF91C4BF);
        break;

      default:
        statusColor = Colors.black;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: [
            Text_Widget(
              text: "Customer Status",
              fontSize: font12,
            ),
            sizedBoxWT5,
            Text_Widget(
              text: displayStatus,
              fontSize: font11,
              fontweight: wt700,
              color: statusColor,
            ),
            if (displayStatus != "-")
              buildCopyIcon(
                textToCopy: displayStatus,
                context: context,
              ),
          ],
        ),
        Row(children: []),
      ],
    );
  }
  // --- DETAILED GRID ---
  Widget _buildDetailedGrid(
      BuildContext context,
      CustomerCareWebMainProvider value,
      SalesExecutiveProvider salesPro,
      Map<String, dynamic> data) {
    final String codeVal = data['code']?.toString().trim() ?? '';
    final bool hasCode = codeVal.isNotEmpty &&
        codeVal != '-' &&
        codeVal.toLowerCase() != 'null' &&
        codeVal.toLowerCase() != 'nil';
    final String statusStr =
        (data['status']?.toString() ?? '').trim().toLowerCase();
    final String dbStatusStr =
        (data['STATUS']?.toString() ?? '').trim().toLowerCase();
    final bool isInactive =
        statusStr == 'inactive' || dbStatusStr == 'inactive';
    return Column(
      children: [
        Row(children: [
          _buildDetailCell("route", data['route'], context, value),
          _buildDetailCell("Phone Number 1", data['phone1'], context, value,
              isPhone: true, phoneIndex: 0),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("room", data['room'], context, value),
          _buildDetailCell("Phone Number 2", data['phone2'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("floor", data['floor'], context, value),
          _buildDetailCell("Phone Number 3", data['phone3'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("building no", data['bldgNum'], context, value),
          _buildDetailCell("Phone Number 4", data['phone4'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("building name", data['bldgName'], context, value),
          _buildDetailCell("WhatsApp Number", data['whatsapp'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("location", data['location'], context, value,
              isLink: true, isExpandedText: true),
          _buildDetailCell(
              width: 200, "building location", data['bldgLoc'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("land mark", data['landmark'], context, value),
          _buildDetailCell("Customer Price", data['price'], context, value,
              isBold: true, color: blue3F9D),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildServiceDayCell(context, value),
          _buildDetailCell(
              "Previous Supplier", data['prevSupplier'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("salesman", salesManName, context, value,
              isExpandedText: true),
          _buildDetailCell("Remarks", data['remarks'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          // _buildConditionalDetailCell(
          //     "executive", salesExecutiveName, context, value, 200,
          //     isVisible: salesExecutiveName != "No Name" &&
          //         salesExecutiveName != "NIL" &&
          //         salesExecutiveName != "Error"),
          _buildConditionalDetailCell(
            "executive",
            data['ADDED_ADMIN_TYPE'] == "Sales Executive"
                ? (data['ADDED_BY_NAME'] ?? '')
                : salesExecutiveName,
            context,
            value,
            200,
            isVisible: data['ADDED_ADMIN_TYPE'] == "Sales Executive"
                ? (data['ADDED_BY_NAME'] != null &&
                    data['ADDED_BY_NAME'].toString().isNotEmpty)
                : (salesExecutiveName != "No Name" &&
                    salesExecutiveName != "NIL" &&
                    salesExecutiveName != "Error"),
          ),

          _buildDetailCell("Added By", data['added_by'] ?? '', context, value),
          //const Expanded(child: SizedBox.shrink()),
        ]),
        sizedBoxHT10,
        Row(
          children: [
            _buildDetailCell("Street Name", data['street'], context, value),
            _buildDetailCell("Emirates", data['region'], context, value),
          ],
        ),
        sizedBoxHT10,
        Row(
          children: [
            _buildDetailCell("Main Road", data['mainRoad'], context, value),
            _buildDetailCell("Email", data['email'], context, value,
                color: blue8ED0),
          ],
        ),
        sizedBoxHT10,
        Row(
          children: [
            _buildDetailCell("Customer Type", data['category'], context, value),
            _buildDetailCell("Weekly Average Consumption",
                salesPro.customerAverageConsumption.toString(), context, value,
                isBold: true, color: blue8ED0),
          ],
        ),
        sizedBoxHT10,
        Row(
          children: [
            _buildDetailCell("Weekly Average Consumption",
                salesPro.customerAverageConsumption.toString(), context, value,
                isBold: true, color: blue8ED0),
            _buildDetailCell("Joined Date", data['joined'], context, value),
          ],
        ),
        if (isInactive) ...[
          sizedBoxHT10,
          Row(
            children: [
              const Expanded(child: SizedBox.shrink()),
              _buildDetailCell(
                  "Inactive date", data['inactiveDate'] ?? "-", context, value),
            ],
          ),
        ],
        sizedBoxHT10,
        Row(
          children: [
            _buildDetailCell("Next Service Date",
                value.getNextDeliveryDate(data['weekly']), context, value),
            _buildDetailCell("Customer id", data['custIdFull'], context, value),
          ],
        )
      ],
    );
  }

  // --- COLLAPSED GRID ---
  Widget _buildCollapsedGrid(BuildContext context,
      CustomerCareWebMainProvider value, Map<String, dynamic> data) {
    return Column(
      children: [
        Row(children: [
          _buildDetailCell("Route", data['route'], context, value),
          _buildDetailCell("Location", data['location'], context, value,
              isLink: true, isExpandedText: true),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("Building Number", data['bldgNum'], context, value),
          _buildDetailCell("Floor", data['floor'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("Phone Number 1", data['phone1'], context, value,
              isPhone: true, phoneIndex: 0),
          _buildDetailCell("Phone Number 2", data['phone2'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("Phone Number 4", data['phone4'], context, value),
          _buildDetailCell("Street Name", data['street'], context, value),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildDetailCell("Emirates", data['region'], context, value),
          _buildDetailCell("Customer Price", data['price'], context, value,
              isBold: true, color: blue3F9D),
        ]),
        sizedBoxHT10,
        Row(children: [
          _buildServiceDayCell(context, value),
          _buildDetailCell("Main Road", data['mainRoad'], context, value),
          //const Expanded(child: SizedBox.shrink()),
        ]),
        sizedBoxHT10,
        Row(children: [
          //const Expanded(child: SizedBox.shrink()),
          _buildDetailCell(
              width: 200, "building location", data['bldgLoc'], context, value),
          // const Expanded(child: SizedBox.shrink()),
          _buildDetailCell(
              "Weekly Average Consumption", data['weekly'], context, value,
              isBold: true, color: blue8ED0),
        ]),
        sizedBoxHT10,
        Row(
          children: [
            _buildDetailCell("Building Name", data['bldgName'], context, value),
            _buildDetailCell("Room Number", data['room'], context, value),
          ],
        ),
        sizedBoxHT10,
        Row(
          children: [
            _buildDetailCell("Phone Number 3", data['phone3'], context, value),
            _buildDetailCell(
                "WhatsApp Number", data['whatsapp'], context, value),
          ],
        ),
      ],
    );
  }

  // --- SHARED HELPER WIDGETS ---

  Widget _buildDetailCell(
    String label,
    String valueTxt,
    BuildContext context,
    CustomerCareWebMainProvider provider, {
    bool isLink = false,
    bool isBold = false,
    Color? color,
    bool isExpandedText = false,
    bool isPhone = false,
    int? phoneIndex,
    double? width,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text_Widget(text: label, fontSize: font13, color: grey9B9B),
              sizedBoxWT5,
              Text(":"),
              sizedBoxWT5,
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        width: width,
                        child: Text_Widget(
                            text: valueTxt,
                            fontSize: font12,
                            maxLine: 2,
                            textOverflow: TextOverflow.ellipsis,
                            fontweight: isBold ? wt700 : wt400,
                            color: color ?? (isLink ? blue3F9D : black1111)),
                      ),
                    ),
                    sizedBoxWT5,
                    if (valueTxt != "-" && valueTxt != "Loading...")
                      buildCopyIcon(textToCopy: valueTxt, context: context),
                    if (isPhone && phoneIndex != null && phoneIndex == 0) ...[
                      sizedBoxWT5,
                      InkWell(
                        onTap: () async {
                          if (provider.customerDetailsForExistingCustomer !=
                              null) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return EditCustomerCareDetails(
                                    cusID: widget.CustID);
                              },
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      "Customer data loading. Please wait.")),
                            );
                          }
                          provider.loadCustomerForEdit(widget.CustID);
                        },
                        child:
                            const Icon(Icons.edit, size: 12, color: blue3F9D),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConditionalDetailCell(String label, String valueTxt,
      BuildContext context, CustomerCareWebMainProvider provider, double width,
      {required bool isVisible}) {
    return isVisible
        ? _buildDetailCell(label, valueTxt, context, provider, width: width)
        : const Expanded(child: SizedBox.shrink());
  }

  Widget _buildRemarksSection(
      String remarks, BuildContext context, CustomerCareWebMainProvider value) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(text: "Remarks", fontSize: font13),
            Row(children: [
              Text_Widget(text: remarks, fontSize: font12),
              sizedBoxWT5,
              if (remarks != "-")
                buildCopyIcon(textToCopy: remarks, context: context),
            ]),
          ],
        ),
      ],
    );
  }

  Widget _buildAddedBySection(
      String remarks, BuildContext context, CustomerCareWebMainProvider value) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(text: "Added By", fontSize: font13),
            Row(children: [
              Text_Widget(text: remarks, fontSize: font12),
              sizedBoxWT5,
              if (remarks != "-")
                buildCopyIcon(textToCopy: remarks, context: context),
            ]),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceDayCell(
      BuildContext context, CustomerCareWebMainProvider provider) {
    String deliveryDay = provider.getCustomerValue("DELIVERY_DAY", "-");
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(text: "Service Day", fontSize: font13, color: grey9B9B),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              deliveryDay == "-"
                  ? Text_Widget(text: "-", fontSize: font12)
                  : Flexible(
                      child: Wrap(
                        spacing: 5,
                        children: deliveryDay.split(",").map((day) {
                          String shortDay = day.trim().toLowerCase();
                          if (shortDay == 'monday') {
                            shortDay = 'mon';
                          } else if (shortDay == 'tuesday') {
                            shortDay = 'tue';
                          } else if (shortDay == 'wednesday') {
                            shortDay = 'wed';
                          } else if (shortDay == 'thursday') {
                            shortDay = 'thu';
                          } else if (shortDay == 'friday') {
                            shortDay = 'fri';
                          } else if (shortDay == 'saturday') {
                            shortDay = 'sat';
                          } else if (shortDay == 'sunday') {
                            shortDay = 'sun';
                          } else {
                            shortDay = day.trim();
                          }
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(12)),
                            child: Text_Widget(
                                text: shortDay,
                                fontSize: font10,
                                color: blue3F9D,
                                fontweight: wt600),
                          );
                        }).toList(),
                      ),
                    ),
              sizedBoxWT5,
              if (deliveryDay != "-")
                buildCopyIcon(textToCopy: deliveryDay, context: context),
            ],
          ),
        ],
      ),
    );
  }
}
