import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/widgets/activityLogPaginationWidget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/modals.dart';

class ActivityLogsProductReturn extends StatelessWidget {
  ActivityLogsProductReturn({super.key});

  final selectedRouteNotifier = ValueNotifier<String?>(null);
  final ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<ActivityLogsProvider>(
        builder: (context, provider, child) {
          // Defer state updates for dropdowns
          if (provider.dateRanges.isNotEmpty &&
              !provider.dateRanges.contains(provider.selectedWeek)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              provider.selectCusWeekDate(provider.dateRanges.first);
            });
          }
          if (![
            "Select Month",
            "January",
            "February",
            "March",
            "April",
            "May",
            "June",
            "July",
            "August",
            "September",
            "October",
            "November",
            "December"
          ].contains(provider.selectedMonth)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              provider.selectMonth("Select Month");
            });
          }

          return Column(
            children: [
              sizedBoxHT20,
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  height: height / 1.2,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white),
                  child: Column(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: Consumer<ActivityLogsProvider>(
                          builder: (context, val, child) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        color: tableblue,
                                        borderRadius: BorderRadius.circular(8)),
                                    height: 54,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: width / 19,
                                          child: Text("  SL.No",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),

                                        SizedBox(
                                          width: width / 9,
                                          child: Text("Agent Name",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                        SizedBox(
                                          width: width / 6,
                                          child: Text("Product",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text("Quantity",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                        // SizedBox(
                                        //   width: width / 10,
                                        //   child: Text("Payment Type", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                        // ),
                                        // SizedBox(
                                        //   width: width / 10,
                                        //   child: Text("Urgent Order", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                        // ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text("Date",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text("Time",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),

                                        SizedBox(
                                          width: width / 10,
                                          child: Text("Assigned To",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text("Return Date",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text("Customer Message",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text("Status",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: Consumer<ActivityLogsProvider>(
                                        builder: (context, tValue, _) {
                                          if (tValue
                                              .isLoadingFetchactivityLogs) {
                                            return Container(
                                              height: height / 2,
                                              width: width,
                                              alignment: Alignment.center,
                                              child: const Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: Colors.blue,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          } else if (tValue
                                              .activityLogsList.isEmpty) {
                                            return Container(
                                              height: height / 2,
                                              width: width,
                                              alignment: Alignment.center,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "No records found",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black54,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 80,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          } else {
                                            return Table(
                                              columnWidths: {
                                                0: FixedColumnWidth(
                                                    width / 19), // SL.No
                                                // 1: FixedColumnWidth(width / 8), // Region
                                                // 2: FixedColumnWidth(width / 9), // Route
                                                1: FixedColumnWidth(
                                                    width / 9), // Agent Name
                                                // 4: FixedColumnWidth(width / 7), // Customer type
                                                // 5: FixedColumnWidth(width / 10), // Customer Name
                                                // 6: FixedColumnWidth(width / 9), // Customer ID
                                                // 7: FixedColumnWidth(width / 9), // Mobile Number
                                                // 8: FixedColumnWidth(width / 9.5), // Service Day
                                                // 9: FixedColumnWidth(width / 9), // Building Name
                                                // 10: FixedColumnWidth(width / 8), // Floor Number
                                                // 11: FixedColumnWidth(width / 9), // Room Number
                                                2: FixedColumnWidth(
                                                    width / 6), // Product
                                                3: FixedColumnWidth(
                                                    width / 10), // Quantity
                                                // Dynamic widths for Accessories products
                                                // for (int i = 0; i < tValue.accessoriesListNew.length; i++)
                                                //   14 + i: FixedColumnWidth(screenWidth / 9),
                                                // // Dynamic widths for Pet Bottles products
                                                // for (int i = 0; i < tValue.petBottlesListNew.length; i++)
                                                //   14 + tValue.accessoriesListNew.length + i: FixedColumnWidth(screenWidth / 9),
                                                // // Dynamic widths for Five Gallon products
                                                // for (int i = 0; i < tValue.fiveGallonListNew.length; i++)
                                                //   14 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + i: FixedColumnWidth(screenWidth / 9),
                                                ///
                                                // Static widths for remaining columns
                                                // 4 : FixedColumnWidth(width / 10), // Payment Type
                                                // 5 : FixedColumnWidth(width / 10), // Urgent Order
                                                4: FixedColumnWidth(width /
                                                    10), // Date Of Order
                                                5: FixedColumnWidth(width /
                                                    10), // Time Of Order
                                                6: FixedColumnWidth(
                                                    width / 10), // Assigned To
                                                7: FixedColumnWidth(width /
                                                    10), // Date Of Delivery
                                                8: FixedColumnWidth(width /
                                                    9), // Customer Message
                                                9: FixedColumnWidth(width /
                                                    9), // Delivery Status
                                                // 14 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Payment Type
                                                // 15 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Urgent Order
                                                // 16 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Date Of Order
                                                // 17 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Time Of Order
                                                // 18 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Assigned To
                                                // 19 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Date Of Delivery
                                                // 20 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Customer Message
                                                // 21 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 9), // Delivery Status
                                              },
                                              children: List.generate(
                                                  tValue.activityLogsList
                                                      .length, (index) {
                                                var activity = tValue
                                                    .activityLogsList[index];
                                                Color colorRow = index.isEven
                                                    ? Colors.white
                                                    : whiteF4F4;
                                                // Collect all products with non-zero quantities
                                                // List<Map<String, dynamic>> productsList = [];
                                                //
                                                // // Accessories
                                                // for (var product in tValue.accessoriesListNew) {
                                                //   var matchedProduct = activity.productModel.firstWhere(
                                                //         (p) => p.productID == product.productId,
                                                //     orElse: () => SelectedProduct(
                                                //         productID: '',
                                                //         productName: '',
                                                //         productCategory: '',
                                                //         price: '',
                                                //         quantity: 0),
                                                //   );
                                                //   if (matchedProduct.quantity > 0) {
                                                //     productsList.add({
                                                //       'name': product.productName,
                                                //       'quantity': matchedProduct.quantity.toString(),
                                                //     });
                                                //   }
                                                // }
                                                //
                                                // // Pet Bottles
                                                // for (var product in tValue.petBottlesListNew) {
                                                //   var matchedProduct = activity.productModel.firstWhere(
                                                //         (p) => p.productID == product.productId,
                                                //     orElse: () => SelectedProduct(
                                                //         productID: '',
                                                //         productName: '',
                                                //         productCategory: '',
                                                //         price: '',
                                                //         quantity: 0),
                                                //   );
                                                //   if (matchedProduct.quantity > 0) {
                                                //     productsList.add({
                                                //       'name': product.productName,
                                                //       'quantity': matchedProduct.quantity.toString(),
                                                //     });
                                                //   }
                                                // }
                                                //
                                                // // Five Gallon
                                                // for (var product in tValue.fiveGallonListNew) {
                                                //   var matchedProduct = activity.productModel.firstWhere(
                                                //         (p) => p.productID == product.productId,
                                                //     orElse: () => SelectedProduct(
                                                //         productID: '',
                                                //         productName: '',
                                                //         productCategory: '',
                                                //         price: '',
                                                //         quantity: 0),
                                                //   );
                                                //   if (matchedProduct.quantity > 0) {
                                                //     productsList.add({
                                                //       'name': product.productName,
                                                //       'quantity': matchedProduct.quantity.toString(),
                                                //     });
                                                //   }
                                                // }
                                                List<Map<String, String>>
                                                    returnedProductsList = [];
                                                var productReturnData =
                                                    activity.productReturnData;

                                                if (productReturnData != null) {
                                                  // Add 5 Gallon Bottle return
                                                  final fiveGallonReturn =
                                                      productReturnData[
                                                              'fiveGallonBottle']
                                                          ?['return'];
                                                  if (fiveGallonReturn !=
                                                          null &&
                                                      fiveGallonReturn > 0) {
                                                    returnedProductsList.add({
                                                      'name': '5 Gallon Bottle',
                                                      'quantity':
                                                          fiveGallonReturn
                                                              .toString(),
                                                    });
                                                  }

                                                  // Add other returned products
                                                  final productsMap =
                                                      productReturnData[
                                                                  'products']
                                                              as Map<String,
                                                                  dynamic>? ??
                                                          {};
                                                  productsMap.forEach(
                                                      (productName,
                                                          productData) {
                                                    final quantity =
                                                        productData['return'];
                                                    if (quantity != null &&
                                                        quantity > 0) {
                                                      returnedProductsList.add({
                                                        'name': productName,
                                                        'quantity':
                                                            quantity.toString(),
                                                      });
                                                    }
                                                  });
                                                }
                                                return TableRow(
                                                  decoration: BoxDecoration(
                                                      color: colorRow),
                                                  children: [
                                                    tableCellText(
                                                        ('       ${activity.sl}')
                                                            .toString(),
                                                        width,
                                                        height,
                                                        customHeight:
                                                            height / 15),
                                                    // tableCellText(activity.customerRegion, width, height),
                                                    // tableCellText(activity.customerRoute, width, height),
                                                    tableCellText(
                                                        activity.agentName,
                                                        width,
                                                        height),
                                                    // tableCellText(activity.customerCategory, width, height),
                                                    // tableCellText(activity.customerName, width, height),
                                                    // tableCellText(activity.customerId, width, height),
                                                    // tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                    // tableCellText(activity.customerDeliveryDay, width, height),
                                                    // tableCellText(activity.customerBuildingName, width, height),
                                                    // tableCellText(activity.customerFloorNo, width, height),
                                                    // tableCellText(activity.customerRoomNo, width, height),
                                                    /// Products Column
                                                    TableCell(
                                                      child: Container(
                                                        height: height / 15,
                                                        alignment:
                                                            Alignment.center,
                                                        child: Container(
                                                          width: width / 6,
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height:
                                                              returnedProductsList
                                                                      .isNotEmpty
                                                                  ? null
                                                                  : height,
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  vertical: 4),
                                                          child:
                                                              returnedProductsList
                                                                      .isNotEmpty
                                                                  ? Column(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children:
                                                                          returnedProductsList
                                                                              .map((product) {
                                                                        return Padding(
                                                                          padding:
                                                                              EdgeInsets.symmetric(vertical: 2),
                                                                          child:
                                                                              Text(
                                                                            product['name']!,
                                                                            style:
                                                                                GoogleFonts.poppins(
                                                                              color: Colors.black,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontSize: width / 135,
                                                                            ),
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                          ),
                                                                        );
                                                                      }).toList(),
                                                                    )
                                                                  : Text(
                                                                      "No Products",
                                                                      style: GoogleFonts
                                                                          .poppins(
                                                                        color: Colors
                                                                            .grey,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontSize:
                                                                            width /
                                                                                135,
                                                                      ),
                                                                    ),
                                                        ),
                                                      ),
                                                    ),

                                                    /// Quantity Column
                                                    TableCell(
                                                      child: Container(
                                                        height: height / 15,
                                                        alignment:
                                                            Alignment.center,
                                                        child: Container(
                                                          width: width / 10,
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height:
                                                              returnedProductsList
                                                                      .isNotEmpty
                                                                  ? null
                                                                  : height,
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  vertical: 4),
                                                          child:
                                                              returnedProductsList
                                                                      .isNotEmpty
                                                                  ? Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      children:
                                                                          returnedProductsList
                                                                              .map((product) {
                                                                        return Padding(
                                                                          padding:
                                                                              EdgeInsets.symmetric(vertical: 2),
                                                                          child:
                                                                              Text(
                                                                            product['quantity']!,
                                                                            style: GoogleFonts.poppins(
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                                fontSize: width / 135),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                          ),
                                                                        );
                                                                      }).toList(),
                                                                    )
                                                                  : Text(
                                                                      "—",
                                                                      style: GoogleFonts
                                                                          .poppins(
                                                                        color: Colors
                                                                            .grey,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                        fontSize:
                                                                            width /
                                                                                140,
                                                                      ),
                                                                    ),
                                                        ),
                                                      ),
                                                    ),
                                                    // Accessories quantities
                                                    // for (var product in tValue.accessoriesListNew)
                                                    //   tableCellText(
                                                    //         () {
                                                    //       var matchedProduct = activity.productModel.firstWhere(
                                                    //             (p) => p.productID == product.productId,
                                                    //         orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                    //       );
                                                    //       return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                    //     }(),
                                                    //     screenWidth,
                                                    //     screenHeight,
                                                    //   ),
                                                    // // Pet Bottles quantities
                                                    // for (var product in tValue.petBottlesListNew)
                                                    //   tableCellText(
                                                    //         () {
                                                    //       var matchedProduct = activity.productModel.firstWhere(
                                                    //             (p) => p.productID == product.productId,
                                                    //         orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                    //       );
                                                    //       return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                    //     }(),
                                                    //     screenWidth,
                                                    //     screenHeight,
                                                    //   ),
                                                    // // Five Gallon quantities
                                                    // for (var product in tValue.fiveGallonListNew)
                                                    //   tableCellText(
                                                    //         () {
                                                    //       var matchedProduct = activity.productModel.firstWhere(
                                                    //             (p) => p.productID == product.productId,
                                                    //         orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                    //       );
                                                    //       return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                    //     }(),
                                                    //     screenWidth,
                                                    //     screenHeight,
                                                    //   ),
                                                    // tableCellText(activity.paymentType, width, height), // Payment Type
                                                    // tableCellText(activity.urgentOrder == true ? "Urgent Order" : "---", width, height), // Urgent Order
                                                    tableCellText(
                                                        activity.date,
                                                        width,
                                                        height), // Date Of Order
                                                    tableCellText(
                                                        activity.time,
                                                        width,
                                                        height), // Time Of Order

                                                    tableCellText(
                                                        activity.assignedRoute.isNotEmpty && activity.assignedRoute != ''
                                                            ? activity.assignedRoute
                                                            : activity.assignedStaffName.isNotEmpty
                                                            ? activity.assignedStaffName.join(', ')
                                                            : '',
                                                        width,
                                                        height), // Assigned To
                                                    tableCellText(
                                                      (() {
                                                        final value = activity
                                                                .productReturnData?[
                                                            'returnDate'];
                                                        if (value == null)
                                                          return "-";

                                                        if (value
                                                            is Timestamp) {
                                                          return DateFormat(
                                                                  'dd-MM-yyyy')
                                                              .format(value
                                                                  .toDate());
                                                        } else if (value
                                                            is String) {
                                                          try {
                                                            return DateFormat(
                                                                    'dd-MM-yyyy')
                                                                .format(DateTime
                                                                    .parse(
                                                                        value));
                                                          } catch (e) {
                                                            return "-";
                                                          }
                                                        } else {
                                                          return "-";
                                                        }
                                                      })(),
                                                      width,
                                                      height,
                                                    ), // Date Of Delivery
                                                    tableCellText(
                                                        activity.customerMessage
                                                                .isEmpty
                                                            ? "------"
                                                            : activity
                                                                .customerMessage,
                                                        width,
                                                        height), // Customer Message
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child:
                                                            SingleChildScrollView(
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          child: Row(
                                                            children: [
                                                              Container(
                                                                width:
                                                                    width / 18,
                                                                height:
                                                                    height / 26,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: activity
                                                                              .returnStatus ==
                                                                          "PENDING"
                                                                      ? webBC8
                                                                      : webFC7,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              12),
                                                                ),
                                                                child: Center(
                                                                  child:
                                                                      Text_Widget(
                                                                    text: activity.returnStatus ==
                                                                            "PENDING"
                                                                        ? "Pending"
                                                                        : "Completed",
                                                                    fontSize:
                                                                        width /
                                                                            135,
                                                                    color: Colors
                                                                        .black,
                                                                    fontweight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                ),
                                                              ),
                                                              sizedBoxWT5,
                                                              // Status change dropdown - only show when assigned to Customer Care
                                                              if (activity
                                                                      .assignedTo ==
                                                                  "Customer Care")
                                                                Consumer<
                                                                    ActivityLogsProvider>(
                                                                  builder: (context,
                                                                      activityProvider,
                                                                      child) {
                                                                    return GestureDetector(
                                                                      onTap:
                                                                          () {},
                                                                      child: activityProvider
                                                                          .buildStatusChangeDialog(
                                                                        activity
                                                                            .calledStatus,
                                                                        activity
                                                                            .id,
                                                                        activity
                                                                            .callType,
                                                                        context,
                                                                        activity,
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              }),
                                            );
                                          }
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
                      const ActivityLogPaginationWidget(
                          callType: "PRODUCT RETURN"),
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

  Widget tableCellText(String text, double width, double height,
      {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        child: Text(
          text,
          style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: width / 135),
        ),
      ),
    );
  }

  String formatDate(DateTime? date) {
    return date != null
        ? "${date.day}/${date.month}/${date.year}"
        : "From Date";
  }
}
