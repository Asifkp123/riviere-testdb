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
                                  "Location : ${value.getCustomerValue('BUILDING_LOCATION', '-') == '-'
                                  ? value.getCustomerValue('LOCATION', '-')
                                  : value.getCustomerValue('BUILDING_LOCATION', '-')}\n"
                                  "Building : ${value.getCustomerValue('BUILDING_NAME', '-')}\n"
                                  "Building Numer : ${value.getCustomerValue('BUILDING_NUMBER', '-')}\n"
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
                          // const CircleAvatar(
                          //   backgroundColor: greenCB00,
                          //   radius: 15,
                          //   child: Icon(
                          //     Icons.phone,
                          //     color: whiteFFFF,
                          //     size: 13,
                          //   ),
                          // ),
                          // sizedBoxWT20,
                          ///chat
                          // const CircleAvatar(
                          //   backgroundColor: greenCB00,
                          //   radius: 15,
                          //   child: Icon(
                          //     Icons.chat,
                          //     color: whiteFFFF,
                          //     size: 13,
                          //   ),
                          // ),
                          sizedBoxWT20,
                          // InkWell(
                          //   onTap: () async {
                          //     if (value.customerDetailsForExistingCustomer != null) {
                          //       showDialog(
                          //         context: context,
                          //         builder: (BuildContext context) {
                          //           return EditCustomerCareDetails(cusID: widget.CustID);
                          //         },
                          //       );
                          //     } else {
                          //       ScaffoldMessenger.of(context).showSnackBar(
                          //         const SnackBar(content: Text("Customer not found. Please try again.")),
                          //       );
                          //     }
                          //     value.loadCustomerForEdit(widget.CustID);
                          //
                          //   },
                          //   child: Container(
                          //     width: width / 17,
                          //     height: height / 25,
                          //     decoration: BoxDecoration(
                          //       borderRadius: BorderRadius.circular(20),
                          //       color: blue8ED0,
                          //     ),
                          //     child: Row(
                          //       mainAxisAlignment: MainAxisAlignment.center,
                          //       children: [
                          //         const Icon(
                          //           Icons.edit,
                          //           color: whiteFFFF,
                          //           size: 15,
                          //         ),
                          //         sizedBoxWT5,
                          //         Text_Widget(
                          //           text: "Edit",
                          //           fontSize: font10,
                          //           fontweight: wt500,
                          //           color: whiteFFFF,
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Customer Status",
                            fontSize: font13,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                // text: value.getCustomerValue("CUSTOMER_STATUS", "-"),
                                text: value.getCustomerStatus(),
                                fontSize: font12,
                                fontweight: wt700,
                                color: Colors.greenAccent[700],
                              ),
                              sizedBoxWT5,
                              // if(value.getCustomerValue("CUSTOMER_STATUS", "-") != "-")
                              // buildCopyIcon(
                              //   textToCopy: value.getCustomerValue("CUSTOMER_STATUS", "-"),
                              //   context: context, // required to show SnackBar
                              // ),
                              if(value.getCustomerStatus() != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerStatus(),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          // Dynamically display all phone numbers
                          ...phoneNumbers.asMap().entries.map((entry) {
                            int index = entry.key;
                            String phone = entry.value;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Phone Number ${index + 1}",
                                  fontSize: font13,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: phone,
                                      fontSize: font12,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    sizedBoxWT5,
                                    if(phone != "-")
                                      buildCopyIcon(
                                        textToCopy: phone,
                                        context: context, // required to show SnackBar
                                      ),
                                  ],
                                ),
                                sizedBoxHT20,
                              ],
                            );
                          }).toList(),
                          // If no phone numbers, show a single placeholder
                          if (phoneNumbers.isEmpty)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Phone Number 1",
                                  fontSize: font13,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text: "-",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                              ],
                            ),
                          Text_Widget(
                            text: "Customer ID",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("CUSTOMER_ID", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("CUSTOMER_ID", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("CUSTOMER_ID", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Location",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                // width: width/10,
                                child: Text_Widget(
                                  text: value.getCustomerValue("BUILDING_LOCATION", "-")=="-"?
                                  value.getCustomerValue("LOCATION", "-"):value.getCustomerValue("BUILDING_LOCATION", "-"),
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: blue8ED0,
                                ),
                              ),
                              sizedBoxWT5,
                              (value.getCustomerValue("BUILDING_LOCATION", "-") != "-") ?
                              buildCopyIcon(
                                textToCopy: value.getCustomerValue("BUILDING_LOCATION", "-"),
                                context: context, // required to show SnackBar
                              )
                                  :buildCopyIcon(
                                textToCopy: value.getCustomerValue("LOCATION", "-"),
                                context: context, // required to show SnackBar
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Street Name",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("STREET_NAME", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("STREET_NAME", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("STREET_NAME", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          if(salesExecutiveName != "No Name" && salesExecutiveName != "NIL" && salesExecutiveName != "Error" && salesExecutiveName != "-")
                          sizedBoxHT20,
                          if(salesExecutiveName != "No Name" && salesExecutiveName != "NIL" && salesExecutiveName != "Error" && salesExecutiveName != "-")
                          Text_Widget(
                            text: "Sales Executive",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          if(salesExecutiveName != "No Name" && salesExecutiveName != "NIL" && salesExecutiveName != "Error" && salesExecutiveName != "-")
                          Row(
                            children: [
                              Text_Widget(
                                text: salesExecutiveName,
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(salesExecutiveName != "No Name" && salesExecutiveName != "Loading..." && salesExecutiveName != "Error" && salesExecutiveName != "-")
                                buildCopyIcon(
                                  textToCopy: salesExecutiveName,
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Building Number",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("BUILDING_NUMBER", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("BUILDING_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("BUILDING_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Previous Supplier",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("CURRENT_SUPPLIER", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("CURRENT_SUPPLIER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("CURRENT_SUPPLIER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Weekly Average Consumption",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                // text: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
                                text:salesPro. customerAverageConsumption.toString(),
                                fontSize: font12,
                                fontweight: wt700,
                                color: blue8ED0,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "WhatsApp Number",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("WHATSAPP_NUMBER", value.getCustomerValue("CUSTOMER_WHATSAP", "-")),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("WHATSAPP_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("WHATSAPP_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Service Day",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              if (value.getCustomerValue("DELIVERY_DAY", "-") == "-")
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
                                    children: value
                                        .getCustomerValue("DELIVERY_DAY", "-")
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
                              if (value.getCustomerValue("DELIVERY_DAY", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("DELIVERY_DAY", "-"),
                                  context: context,
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Emirates",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("REGION", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("REGION", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("REGION", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Main Road",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("MAIN_ROAD", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("MAIN_ROAD", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("MAIN_ROAD", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Salesman",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text_Widget(
                                  text: salesManName,
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                              ),
                              sizedBoxWT5,
                              if(salesManName != "No Name" && salesManName != "Loading..." && salesManName != "Error" && salesManName != "-")
                                buildCopyIcon(
                                  textToCopy: salesManName,
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Floor",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("FLOOR", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("FLOOR", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("FLOOR", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),

                          sizedBoxHT20,

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Customer Type",
                                fontSize: font13,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                              Row(
                                children: [
                                  Text_Widget(
                                    text: value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxWT5,
                                  if(value.getCustomerValue("CUSTOMER_CATEGORY", "-") != "-")
                                    buildCopyIcon(
                                      textToCopy: value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
                                      context: context, // required to show SnackBar
                                    ),
                                ],
                              ),

                            ],
                          ),







                          sizedBoxHT20,
                          // Text_Widget(
                          //   text: "Previous Weekly Consumption",
                          //   fontSize: font13,
                          //   fontweight: wt400,
                          //   color: grey9B9B,
                          // ),
                          // Row(
                          //   children: [
                          //     Text_Widget(
                          //       text: value.getCustomerValue("WEEKLY_CONSUMPTION", "-"),
                          //       fontSize: font12,
                          //       fontweight: wt400,
                          //       color: black1111,
                          //     ),
                          //     sizedBoxWT5,
                          //     if(value.getCustomerValue("WEEKLY_CONSUMPTION", "-") != "-")
                          //       buildCopyIcon(
                          //         textToCopy: value.getCustomerValue("WEEKLY_CONSUMPTION", "-"),
                          //         context: context, // required to show SnackBar
                          //       ),
                          //   ],
                          // ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT10,

                          Text_Widget(
                            text: "Customer Price",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                // text: "${value.getCustomerValue("BOTTLE_PRIZE", "-")} AED",
                                text:
                                "${double.tryParse(value.getCustomerValue("CUSTOMER_PRICE", "0"))?.toStringAsFixed(2) ?? "0.00"} AED",

                                fontSize: font12,
                                fontweight: wt700,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("CUSTOMER_PRICE", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("CUSTOMER_PRICE", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Joined Date",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getFormattedDate("ADDED_BY_DATE_MILLIS", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("ADDED_BY_DATE_MILLIS", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("ADDED_BY_DATE_MILLIS", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Next Service Date",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                // text: value.getFormattedDate("DELIVARY_DATE", "-"),

                                text:(value.getCustomerValue("DELIVERY_DAY", "-") != "-" &&
          value.getCustomerValue("DELIVERY_DAY", "-").trim().isNotEmpty)?
                                value.getNextDeliveryDate(value.getCustomerValue("DELIVERY_DAY", "-")):'-',
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("DELIVARY_DATE", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("DELIVARY_DATE", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Email",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("EMAIL_ID", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: blue8ED0,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("EMAIL_ID", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("EMAIL_ID", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Landmark",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("LAND_MARK", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("LAND_MARK", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("LAND_MARK", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Building Name",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("BUILDING_NAME", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("BUILDING_NAME", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("BUILDING_NAME", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Room Number",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("ROOM_NUMBER", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("ROOM_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("ROOM_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                            text: "Route",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("ROUTE_NUMBER", "-"),
                                fontSize: font12  ,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("ROUTE_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("ROUTE_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT10,

                        ],
                      ),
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
                            color: grey9B9B,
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
                                  "Building Numer : ${value.getCustomerValue('BUILDING_NUMBER', '-')}\n"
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
                          // const CircleAvatar(
                          //   backgroundColor: greenCB00,
                          //   radius: 15,
                          //   child: Icon(
                          //     Icons.phone,
                          //     color: whiteFFFF,
                          //     size: 13,
                          //   ),
                          // ),
                          // sizedBoxWT20,
                          ///chat
                          // const CircleAvatar(
                          //   backgroundColor: greenCB00,
                          //   radius: 15,
                          //   child: Icon(
                          //     Icons.chat,
                          //     color: whiteFFFF,
                          //     size: 13,
                          //   ),
                          // ),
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
                          ),                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Customer Status",
                            fontSize: font13,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("CUSTOMER_STATUS", "-"),
                                fontSize: font12,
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
                          sizedBoxHT20,
                          // Display up to two phone numbers in collapsed view
                          ...phoneNumbers.asMap().entries.take(2).map((entry) {
                            int index = entry.key;
                            String phone = entry.value;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Phone Number ${index + 1}",
                                  fontSize: font13,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: phone,
                                      fontSize: font12,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    sizedBoxWT5,
                                    if(phone != "-")
                                      buildCopyIcon(
                                        textToCopy: phone,
                                        context: context, // required to show SnackBar
                                      ),
                                  ],
                                ),
                                sizedBoxHT20,
                              ],
                            );
                          }).toList(),
                          // If fewer than two phone numbers, show placeholders
                          if (phoneNumbers.length < 2)
                            ...List.generate(2 - phoneNumbers.length, (index) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Phone Number ${phoneNumbers.length + index + 1}",
                                    fontSize: font13,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: "-",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                ],
                              );
                            }),
                          Text_Widget(
                            text: "Emirates",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("REGION", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("REGION", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("REGION", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Location",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  // width: width/10,
                                  child: Text_Widget(
                                    text: value.getCustomerValue("BUILDING_LOCATION", "-")=="-"?
                                    value.getCustomerValue("LOCATION", "-"):value.getCustomerValue("BUILDING_LOCATION", "-"),
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: blue8ED0,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              (value.getCustomerValue("BUILDING_LOCATION", "-") != "-") ?
                              buildCopyIcon(
                                textToCopy: value.getCustomerValue("BUILDING_LOCATION", "-"),
                                context: context, // required to show SnackBar
                                )
                                  :buildCopyIcon(
                                textToCopy: value.getCustomerValue("LOCATION", "-"),
                                context: context, // required to show SnackBar
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Landmark",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("LAND_MARK", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("LAND_MARK", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("LAND_MARK", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Floor",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("FLOOR", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("FLOOR", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("FLOOR", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          Text_Widget(
                            text: "Weekly Average Consumption",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
                                fontSize: font12,
                                fontweight: wt700,
                                color: blue8ED0,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Route",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("ROUTE_NUMBER", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("ROUTE_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("ROUTE_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Street Name",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("STREET_NAME", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("STREET_NAME", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("STREET_NAME", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Building Name",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("BUILDING_NAME", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("BUILDING_NAME", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("BUILDING_NAME", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Room Number",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("ROOM_NUMBER", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("ROOM_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("ROOM_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT45,
                        ],
                      ),
                        ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          Text_Widget(
                            text: "Customer Price",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text:
                                "${double.tryParse(value.getCustomerValue("CUSTOMER_PRICE", "0"))?.toStringAsFixed(2) ?? "0.00"} AED",

                                // text: "${value.getCustomerValue("CUSTOMER_PRICE", "-")} AED",
                                fontSize: font12,
                                fontweight: wt700,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("CUSTOMER_PRICE", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("CUSTOMER_PRICE", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "WhatsApp Number",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("WHATSAPP_NUMBER", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("WHATSAPP_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("WHATSAPP_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Service Day",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              if (value.getCustomerValue("DELIVERY_DAY", "-") == "-")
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
                                    children: value
                                        .getCustomerValue("DELIVERY_DAY", "-")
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
                              if (value.getCustomerValue("DELIVERY_DAY", "-") != "-" &&
                                  value.getCustomerValue("DELIVERY_DAY", "-").trim().isNotEmpty)
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("DELIVERY_DAY", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Main Road",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("MAIN_ROAD", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("MAIN_ROAD", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("MAIN_ROAD", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                            text: "Building Number",
                            fontSize: font13,
                            fontweight: wt400,
                            color: grey9B9B,
                          ),
                          Row(
                            children: [
                              Text_Widget(
                                text: value.getCustomerValue("BUILDING_NUMBER", "-"),
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              if(value.getCustomerValue("BUILDING_NUMBER", "-") != "-")
                                buildCopyIcon(
                                  textToCopy: value.getCustomerValue("BUILDING_NUMBER", "-"),
                                  context: context, // required to show SnackBar
                                ),
                            ],
                          ),
                          sizedBoxHT45,
                        ],
                      ),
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
}