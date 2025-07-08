import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../Controllers/activityLogsProvider.dart';
import '../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';
import '../modalClass/modals.dart';
import 'PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import 'PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

class ActivitiesPhoneordersTabScreenForCare extends StatelessWidget {
  ActivitiesPhoneordersTabScreenForCare({super.key});
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              SizedBox(height: 10,),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: height / 12.5,
                          width: width / 4.10,
                          decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(text: "Total Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                                sizedBoxHT5,
                                Text_Widget(text: value.activityDocCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Container(
                          height: height / 12.5,
                          width: width / 4.10,
                          decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(text: "Delivered Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                                sizedBoxHT5,
                                Text_Widget(text: value.phoneOrders_DeliveredCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Container(
                          height: height / 12.5,
                          width: width / 4.10,
                          decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(text: "Pending Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                                sizedBoxHT5,
                                  Text_Widget(text: value.phoneOrders_PendingCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Container(
                          height: height / 12.5,
                          width: width / 4.10,
                          decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(text: "Cancelled Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                                sizedBoxHT5,
                                Text_Widget(text: value.phoneOrders_CancelledCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                      ],
                    );
                  },
                ),
              ),
              sizedBoxHT10,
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
                                          width: width / 9,
                                          child: Text(
                                            "Agent Name",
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
                                            "Payment Type",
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
                                            "Urgent Order",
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
                                            "Date Of Order",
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
                                            "Time Of Order",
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
                                            "Date Of Delivery",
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
                                            "Edit",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Delivery Status",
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
                                              1: FixedColumnWidth(width / 8), // Region
                                              2: FixedColumnWidth(width / 9), // Route
                                              3: FixedColumnWidth(width / 9), // Agent Name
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
                                              15: FixedColumnWidth(width / 10), // Payment Type
                                              16: FixedColumnWidth(width / 10), // Urgent Order
                                              17: FixedColumnWidth(width / 10), // Date Of Order
                                              18: FixedColumnWidth(width / 10), // Time Of Order
                                              19: FixedColumnWidth(width / 10), // Customer Message
                                              20: FixedColumnWidth(width / 10), // Assigned To
                                              21: FixedColumnWidth(width / 10), // Date Of Delivery
                                              22: FixedColumnWidth(width / 10), // Edit
                                              23: FixedColumnWidth(width / 9), // Delivery Status
                                            },
                                            children: List.generate(tValue.activityList.length, (index) {
                                              var activity = tValue.activityList[index];
                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                              // Collect all products with non-zero quantities
                                              List<Map<String, dynamic>> productsList = [];

                                              // Accessories
                                              for (var product in val.accessoriesListNew) {
                                                var matchedProduct = activity.productModel.firstWhere(
                                                      (p) => p.productID == product.productId,
                                                  orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                );
                                                if (matchedProduct.quantity > 0) {
                                                  productsList.add({
                                                    'name': product.productName,
                                                    'quantity': matchedProduct.quantity.toString(),
                                                  });
                                                }
                                              }

                                              // Pet Bottles
                                              for (var product in val.petBottlesListNew) {
                                                var matchedProduct = activity.productModel.firstWhere(
                                                      (p) => p.productID == product.productId,
                                                  orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                );
                                                if (matchedProduct.quantity > 0) {
                                                  productsList.add({
                                                    'name': product.productName,
                                                    'quantity': matchedProduct.quantity.toString(),
                                                  });
                                                }
                                              }

                                              // Five Gallon
                                              for (var product in val.fiveGallonListNew) {
                                                var matchedProduct = activity.productModel.firstWhere(
                                                      (p) => p.productID == product.productId,
                                                  orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                );
                                                if (matchedProduct.quantity > 0) {
                                                  productsList.add({
                                                    'name': product.productName,
                                                    'quantity': matchedProduct.quantity.toString(),
                                                  });
                                                }
                                              }

                                              return TableRow(
                                                decoration: BoxDecoration(color: colorRow),
                                                children: [
                                                  tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                                  tableCellText(activity.customerRegion, width, height),
                                                  tableCellText(activity.customerRoute, width, height),
                                                  tableCellText(activity.agentName, width, height),
                                                  tableCellText(activity.customerCategory, width, height),
                                                  tableCellText(activity.customerName, width, height),
                                                  tableCellText(activity.customerId, width, height),
                                                  tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                  tableCellText(activity.deliveryDay, width, height),
                                                  tableCellText(activity.dsrBottles, width, height),
                                                  tableCellText(activity.customerBuildingName, width, height),
                                                  tableCellText(activity.customerFloorNo, width, height),
                                                  tableCellText(activity.customerRoomNo, width, height),
                                                  // Products Column with Vertical List
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: productsList.isNotEmpty ? null : height / 15, // Dynamic height for multiple products
                                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      child: productsList.isNotEmpty
                                                          ? Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: productsList.map((product) {
                                                          return Padding(
                                                            padding: EdgeInsets.symmetric(vertical: 2),
                                                            child: Text(
                                                              product['name'],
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
                                                  // Quantity Column with Vertical List
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: productsList.isNotEmpty ? null : height / 15, // Dynamic height for multiple quantities
                                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      child: productsList.isNotEmpty
                                                          ? Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: productsList.map((product) {
                                                          return Padding(
                                                            padding: EdgeInsets.symmetric(vertical: 2),
                                                            child: Text(
                                                              product['quantity'],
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
                                                  tableCellText(activity.paymentType, width, height),
                                                  tableCellText(activity.urgentOrder ? "Yes" : "No", width, height),
                                                  tableCellText(activity.date, width, height),
                                                  tableCellText(activity.time, width, height),
                                                  tableCellText(activity.customerMessage, width, height),
                                                  tableCellText(activity.assignedTo, width, height),
                                                  tableCellText(
                                                        () {
                                                      if (activity.phoneOrderDeliveryDate == null || activity.phoneOrderDeliveryDate.isEmpty) {
                                                        return "N/A";
                                                      }
                                                      try {
                                                        final parsedDate = DateTime.parse(activity.phoneOrderDeliveryDate);
                                                        return DateFormat('dd-MM-yyyy').format(parsedDate);
                                                      } catch (e) {
                                                        print('Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                                        return "Invalid Date";
                                                      }
                                                    }(),
                                                    width,
                                                    height,
                                                  ),
                                                  TableCell(
                                                    child: InkWell(
                                                      onTap: () async {
                                                        val.updatePhoneOrder(activity);
                                                        value12.selectedCustomerRegion = activity.customerRegion;
                                                        value12.selectedCustomerID = activity.customerId;
                                                        value12.selectedCustomerRouteId = activity.customerRoute;
                                                        var customers = await val.fetchCustomerDetails(activity.customerMainPhoneNumber);
                                                        callNext(
                                                          PhoneOrderPage_CustomerCareWeb(
                                                            region: activity.customerRegion,
                                                            cusID: activity.customerId,
                                                            docID: activity.id,
                                                            isEdit: true, routeId:activity.customerRoute ,
                                                          ),
                                                          context,
                                                        );
                                                      },
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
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
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Container(
                                                        width: width / 18,
                                                        height: height / 26,
                                                        decoration: BoxDecoration(
                                                          color: activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "completed" ? webFC7 : webBC8,
                                                          borderRadius: BorderRadius.circular(12),
                                                        ),
                                                        child: Center(
                                                          child: Text_Widget(
                                                            text: activity.phoneOrderDeliveryStatus,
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
                        child: const PaginationWidget(callType: "PHONEORDER"),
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

  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "Select Date";
  }
}