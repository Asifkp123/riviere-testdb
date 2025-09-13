import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/widgets/count_card.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
// import '../../Cashier(Web)/Views/credit_settlement_screen.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/activityLogsProvider.dart';
import '../Widgets/showDialogs/returnProduct_showDialog.dart';
import '../modalClass/activityModel.dart';
import '../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';

class ActivitiesReturnProductTabScreenForCare extends StatelessWidget {
   ActivitiesReturnProductTabScreenForCare({super.key});

  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 8,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context, value, child) {
                    int deliveredCount = value.activityList
                        .where((activity) => activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "completed")
                        .length;
                    int cancelledCount = value.activityList
                        .where((activity) => activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "cancelled")
                        .length;
                    int pendingCount = value.activityList
                        .where((activity) => activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "pending")
                        .length;

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CountCard2(
                          title: "Total",
                          value: value.returnProduct_AllCount.toString(),

                        ),
                        CountCard2(
                          title: "Completed",
                          value: value.returnProduct_CompletedCount.toString(),
                        ),
                        CountCard2(
                          title: "Pending",
                          value: value.returnProduct_PendingCount.toString(),
                        ),

                      ],
                    );
                  },
                ),
              ),
              sizedBoxHT8,
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  height: height / 1.2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: Consumer2<CustomerCareWebMainProvider, ActivityLogsProvider>(
                          builder: (context, val, value12, child) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: tableblue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    height: 54,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: width / 19,
                                          child: Text(
                                            " SL.No",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Agent",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 8,
                                          child: Text(
                                            "Region",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Route",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),

                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                            "Customer type",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Customer Name",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Customer ID",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Mobile Number",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9.5,
                                          child: Text(
                                            "Service Day",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9.5,
                                          child: Text(
                                            "DSR Bottles",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Building Name",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 8,
                                          child: Text(
                                            "Floor Number",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Room Number",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 6,
                                          child: Text(
                                            "Products",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 6,
                                          child: Text(
                                            "Quantity",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),


                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Date",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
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
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),

                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Assigned To",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Return Date",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Customer Message",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        // SizedBox(
                                        //   width: width / 10,
                                        //   child: Text(
                                        //     "Edit",
                                        //     style: GoogleFonts.poppins(
                                        //       color: Colors.black,
                                        //       fontWeight: FontWeight.w500,
                                        //       fontSize: width / 120,
                                        //     ),
                                        //   ),
                                        // ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Status",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120,
                                                ),
                                              ),
                                              SizedBox(width: 8),
                                              Image.asset(
                                                "assets/images/sort icon.png",
                                                scale: height / 125,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, tValue, _) {
                                          if (tValue.isLoadingFetchActivity) {
                                            return SizedBox(
                                              height: height / 2,
                                              width: width,
                                              child: const Center(
                                                child: CircularProgressIndicator(color: Colors.blue),
                                              ),
                                            );
                                          }

                                          if (tValue.activityList.isEmpty) {
                                            return SizedBox(
                                              height: height / 2,
                                              width: width,
                                              child: Center(
                                                child: Text(
                                                  "No records found",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black54,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 80,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                          return Table(
                                            columnWidths: {
                                              0: FixedColumnWidth(width / 19), // SL.No
                                              1: FixedColumnWidth(width / 9), // Agent Name
                                              2: FixedColumnWidth(width / 8), // Region
                                              3: FixedColumnWidth(width / 9), // Route
                                              4: FixedColumnWidth(width / 7), // Customer type
                                              5: FixedColumnWidth(width / 10), // Customer Name
                                              6: FixedColumnWidth(width / 9), // Customer ID
                                              7: FixedColumnWidth(width / 9), // Mobile Number
                                              8: FixedColumnWidth(width / 9.5), // Service Day
                                              9: FixedColumnWidth(width / 9.5), // DSR Bottles
                                              10: FixedColumnWidth(width / 9), // Building Name
                                              11: FixedColumnWidth(width / 8), // Floor Number
                                              12: FixedColumnWidth(width / 9), // Room Number
                                              13: FixedColumnWidth(width / 6), // Products
                                              14: FixedColumnWidth(width / 6), // Quantity
                                              15: FixedColumnWidth(width / 10), // Date
                                              16: FixedColumnWidth(width / 10), // Time

                                              17: FixedColumnWidth(width / 10), // Assigned To
                                              18: FixedColumnWidth(width / 10), // Return Date
                                              19: FixedColumnWidth(width / 10), // Customer Message
                                              20: FixedColumnWidth(width / 10), // Edit
                                              21: FixedColumnWidth(width / 9), // Status
                                            },
                                            children: List.generate(tValue.activityList.length, (index) {
                                              var activity = tValue.activityList[index];
                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                              List<Map<String, String>> returnedProductsList = [];
                                              var productReturnData = activity.productReturnData;

                                              if (productReturnData != null) {
                                                // Add 5 Gallon Bottle return
                                                final fiveGallonReturn = productReturnData['fiveGallonBottle']?['return'];
                                                if (fiveGallonReturn != null && fiveGallonReturn > 0) {
                                                  returnedProductsList.add({
                                                    'name': '5 Gallon Bottle',
                                                    'quantity': fiveGallonReturn.toString(),
                                                  });
                                                }

                                                // Add other returned products
                                                final productsMap = productReturnData['products'] as Map<String, dynamic>? ?? {};
                                                productsMap.forEach((productName, productData) {
                                                  final quantity = productData['return'];
                                                  if (quantity != null && quantity > 0) {
                                                    returnedProductsList.add({
                                                      'name': productName,
                                                      'quantity': quantity.toString(),
                                                    });
                                                  }
                                                });
                                              }


                                              return TableRow(
                                                decoration: BoxDecoration(color: colorRow),
                                                children: [
                                                  tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                                  tableCellText(activity.agentName, width, height),
                                                  tableCellText(activity.customerRegion, width, height),
                                                  tableCellText(activity.customerRoute, width, height),

                                                  tableCellText(activity.customerCategory, width, height),
                                                  tableCellText(activity.customerName, width, height),
                                                  tableCellText(activity.customerId, width, height),
                                                  tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                  tableCellText(activity.deliveryDay, width, height),
                                                  tableCellText(activity.dsrBottles, width, height),
                                                  tableCellText(activity.customerBuildingName, width, height),
                                                  tableCellText(activity.customerFloorNo, width, height),
                                                  tableCellText(activity.customerRoomNo, width, height),
                                                  /// Products Column
                                                  TableCell(
                                                    child: Container(
                                                      width: width / 6,
                                                      alignment: Alignment.centerLeft,
                                                      height: returnedProductsList.isNotEmpty ? null : height / 15,
                                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      child: returnedProductsList.isNotEmpty
                                                          ? Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: returnedProductsList.map((product) {
                                                          return Padding(
                                                            padding: EdgeInsets.symmetric(vertical: 2),
                                                            child: Text(
                                                              product['name']!,
                                                              style: GoogleFonts.poppins(
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: width / 140,
                                                              ),
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          );
                                                        }).toList(),
                                                      )
                                                          : Text(
                                                        "No Products",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.grey,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: width / 140,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  /// Quantity Column
                                                  TableCell(
                                                    child: Container(
                                                      width: width / 10,
                                                      alignment: Alignment.centerLeft,
                                                      height: returnedProductsList.isNotEmpty ? null : height / 15,
                                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      child: returnedProductsList.isNotEmpty
                                                          ? Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: returnedProductsList.map((product) {
                                                          return Padding(
                                                            padding: EdgeInsets.symmetric(vertical: 2),
                                                            child: Text(
                                                              product['quantity']!,
                                                              style: GoogleFonts.poppins(
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: width / 140,
                                                              ),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          );
                                                        }).toList(),
                                                      )
                                                          : Text(
                                                        "—",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.grey,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: width / 140,
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                                  // tableCellText(activity.createdDateTime, width, height),
                                                  // tableCellText(activity.createdDateTime, width, height),

                                                  tableCellText(
                                                      DateFormat('dd-MM-yyyy').format(activity.createdDateTime),
                                                      width,
                                                      height
                                                  ),
                                                  tableCellText(
                                                      DateFormat('hh:mm a').format(activity.createdDateTime),
                                                      width,
                                                      height
                                                  ),

                                                  tableCellText(activity.assignedTo, width, height),
                                                  tableCellText(
                                                      DateFormat('dd-MM-yyyy').format(activity.createdDateTime),
                                                      width,
                                                      height
                                                  ),
                                                  tableCellText(
                                                      DateFormat('hh:mm a').format(activity.createdDateTime),
                                                      width,
                                                      height
                                                  ),
                                                  // tableCellText(
                                                  //   (() {
                                                  //     final value = activity.productReturnData?['returnDate'];
                                                  //     if (value == null) return "-";
                                                  //
                                                  //     if (value is Timestamp) {
                                                  //       return DateFormat('dd-MM-yyyy').format(value.toDate());
                                                  //     } else if (value is String) {
                                                  //       try {
                                                  //         return DateFormat('dd-MM-yyyy').format(DateTime.parse(value));
                                                  //       } catch (e) {
                                                  //         return "-";
                                                  //       }
                                                  //     } else {
                                                  //       return "-";
                                                  //     }
                                                  //   })(),
                                                  //   width,
                                                  //   height,
                                                  // ),
                                                  tableCellText(activity.customerMessage, width, height),
                                                  // _buildEditCell(activity, width, height, context),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Container(
                                                        width: width / 18,
                                                        height: height / 26,
                                                        decoration: BoxDecoration(
                                                          color: activity.returnStatus.trim().toLowerCase() == "completed" ? webFC7 : webBC8,
                                                          borderRadius: BorderRadius.circular(12),
                                                        ),
                                                        child: Center(
                                                          child: Text_Widget(
                                                            text: activity.returnStatus,
                                                            fontSize: width / 135,
                                                            color: Colors.black,
                                                            fontweight: FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child:  PaginationWidget(callType: "PRODUCT RETURN"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget tableCellText(String text, double width, double height, {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: width / 135,
          ),
        ),
      ),
    );
  }

   Widget _buildEditCell(ActivityModel activity, double width, double height, BuildContext context) {
     return SizedBox(
       width: width / 10,
       height: height / 15,
       child: Consumer<CustomerCareWebMainProvider>(
         builder: (context, provider1, child) {
           return InkWell(
             onTap: () async {
               final custPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
               await custPro.loadInHandProductData(activity.customerId); // Use loadInHandProductData
               provider1.initializeReturnProduct(activity.customerId,activity.id, activity); // Initialize with existing data
               showDialog(
                 context: context,
                 builder: (context) {
                   return ReturnProductShowDialog(
                     routeID: activity.assignedRoute,
                     customerId: activity.customerId,
                     docId: activity.id,
                     routeNo: activity.customerRoute,
                   );
                 },
               );
             },
             child: Center(
               child: Container(
                 width: width / 18,
                 height: height / 26,
                 decoration: BoxDecoration(
                   color: Colors.blueAccent,
                   borderRadius: BorderRadius.circular(8),
                 ),
                 child: Center(
                   child: Text_Widget(
                     text: "Edit",
                     fontSize: width / 135,
                     color: Colors.white,
                   ),
                 ),
               ),
             ),
           );
         },
       ),
     );
   }

  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "Select Date";
  }
}
