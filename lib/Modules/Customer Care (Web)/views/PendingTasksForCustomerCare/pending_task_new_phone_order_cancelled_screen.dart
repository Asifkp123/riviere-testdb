import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Controllers/testPaginationProvider.dart'; // Changed to PaginationProviderTest
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Controllers/testPaginationProvider.dart';
import '../../Widgets/showDialogs/raise_a_ticket.dart';
import '../../modalClass/activityModel.dart';
import '../../modalClass/modals.dart';
import '../../utils/rescgeduleAlert.dart';
import 'loadMoreForPendingTask.dart'; // Changed to PaginationProviderTest
import '../PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import '../../../../Constants/my_functions.dart';



const double standardPadding = 16.0;
const Color blueDDF3 = Color(0xFFDDF3FF); // Example color
const Color whiteF4F4 = Color(0xFFF4F4F4);
const Color whiteFFFF = Color(0xFFFFFFFF);
const Color blueECFF = Color(0xFFECFFFF);
const Color greenFFC7 = Color(0xFFFFC7C7);
const FontWeight wt500 = FontWeight.w500;
const double font12 = 12.0;
const Color black1111 = Color(0xFF111111);

class PendingTaskNewPhoneOrderCancelledScreen extends StatefulWidget {
  const PendingTaskNewPhoneOrderCancelledScreen({super.key});

  @override
  _PendingTaskCancelledOrdersForCCState createState() => _PendingTaskCancelledOrdersForCCState();
}

class _PendingTaskCancelledOrdersForCCState extends State<PendingTaskNewPhoneOrderCancelledScreen> {
  @override
  void initState() {
    super.initState();
    // Call fetchPendingTasks when the widget is first initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("Cancelled",context);

    });
  }
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;

    final height = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;


    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(standardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              fit: FlexFit.tight,
              child: Consumer3<PendingTasksProvider,CustomerCareWebMainProvider,ActivityLogsProvider>(
                builder: (context, val,val2,val3, child) {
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
                                  "SL.No",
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
                                  "Follow-up By ",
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
                                  "Status",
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
                                  "Follow up By",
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
                                  "Action",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Flexible(
                          fit: FlexFit.tight,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Consumer<PendingTasksProvider>(
                              builder: (context, tValue, _) {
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
                                    22: FixedColumnWidth(width / 12), // Date Of Delivery
                                    23: FixedColumnWidth(width / 10), // Edit
                                    24: FixedColumnWidth(width / 10), // Edit
                                    25: FixedColumnWidth(width / 7), // Action
                                    // 23: FixedColumnWidth(width / 9), // Delivery Status
                                  },
                                  children: List.generate(tValue.pendingTaskList.length, (index) {
                                    ActivityModel activity = tValue.pendingTaskList[index];
                                    print(activity.phoneOrderRescheduledDate);
                                    Color colorRow = index.isEven ? Colors.white : whiteF4F4;
print( activity.calledStatus );
print(" activity.calledStatus ");
                                    // Collect all products with non-zero quantities
                                    List<Map<String, dynamic>> productsList = [];

                                    // Accessories
                                    for (var product in val2.accessoriesListNew) {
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
                                    for (var product in val2.petBottlesListNew) {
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
                                    for (var product in val2.fiveGallonListNew) {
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
                                        tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
                                        tableCellText(activity.customerRegion, width, height),
                                        tableCellText(activity.customerRoute, width, height),
                                        tableCellText(activity.agentName, width, height),
                                        tableCellText(activity.customerCategory, width, height),
                                        tableCellText(activity.customerName, width, height),
                                        tableCellText(activity.customerId, width, height),
                                        tableCellText(
                                          activity.customerPhoneNumber.isNotEmpty
                                              ? "${activity.customerPhoneNumber[0]}"
                                              : "N/A",
                                          width,
                                          height,
                                        ),
                                        tableCellText(activity.deliveryDay.join(', '), width, height),
                                        tableCellText(activity.dsrBottles, width, height),
                                        tableCellText(activity.customerBuildingName, width, height),
                                        tableCellText(activity.customerFloorNo, width, height),
                                        tableCellText(activity.customerRoomNo, width, height),
                                        // Products Column with Vertical List
                                        TableCell(
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            height: activity.productModel.isNotEmpty ? null : height / 15, // Dynamic height for multiple products
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            child: productsList.isNotEmpty
                                                ? Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: productsList.map((product) {
                                                return Padding(
                                                  padding: const EdgeInsets.symmetric(vertical: 2),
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
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            child: productsList.isNotEmpty
                                                ? Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: productsList.map((product) {
                                                return Padding(
                                                  padding: const EdgeInsets.symmetric(vertical: 2),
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
                                            if (activity.phoneOrderDeliveryDate == null || activity.phoneOrderDeliveryDate.isEmpty || activity.phoneOrderDeliveryDate == '-') {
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
                                        tableCellText(activity.assignedTo, width, height),
                                        _buildStatusCell(activity, width, height, context, colorRow),
                                        tableCellText(activity.attentingBy, width, height),




                                        TableCell(
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            height: height / 15,
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    _handleReassignPhoneOrder(activity, context);
                                                  },
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                    decoration: BoxDecoration(
                                                      color: const Color(0xFF2C3F9D),
                                                      borderRadius: BorderRadius.circular(15),
                                                    ),
                                                    child: Text_Widget(
                                                      text: "Reassign",
                                                      fontSize: font11,
                                                      fontweight: wt500,
                                                      color: clFFFFFF,
                                                    ),
                                                  ),
                                                ),
                                                if (activity.calledStatus == "Called") ...[
                                                  sizedBoxWT5,
                                                  if (activity.phoneOrderRescheduledDate.isNotEmpty)
                                                    Text(
                                                      activity.phoneOrderRescheduledDate,
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width / 135,
                                                      ),
                                                      overflow: TextOverflow.ellipsis,
                                                    )
                                                  else
                                                    InkWell(
                                                      onTap: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) {
                                                            return Reschedule_ShowDialogForTableRechedule(
                                                              docID: activity.id,
                                                              date: activity.phoneOrderRescheduledDate.isNotEmpty
                                                                  ? activity.phoneOrderRescheduledDate
                                                                  : DateFormat('dd-MM-yyyy').format(DateTime.now()),
                                                              index: index,
                                                            );
                                                          },
                                                        );
                                                      },
                                                      child: Container(
                                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                                        decoration: BoxDecoration(
                                                          border: Border.all(color: blue3F9D),
                                                          borderRadius: BorderRadius.circular(15),
                                                        ),
                                                        child: Text_Widget(
                                                          text: "Reschedule",
                                                          fontSize: font11,
                                                          fontweight: wt500,
                                                          color: blue3F9D,
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ],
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

            ///asa
            PaginationForPendingTaskWidget(callType: "SERVICE_REQUEST")

          ],
        ),
      ),
    );
  }



  // Helper method for status cell
  // Widget _buildStatusCell(ActivityModel activity, double width, double height, BuildContext context, Color colorRow) {
  //   // Ensure value is one of the allowed statuses, default to "IPENDING" if invalid
  //   final currentStatus = activity.calledStatus == "-"? "Pending" : activity.calledStatus;
  //   final validValue = currentStatus.contains(currentStatus) ? currentStatus : "Pending";
  //
  //   // if (!["PENDING", "ATTENDING", "CALLED"].contains(currentStatus)) {
  //   //   currentStatus = "PENDING"; // Default value
  //   // }
  //
  //   return Center(
  //       child: Column(
  //         children: [
  //           SizedBox(height: 10),
  //           Container(
  //             height: height / 30,
  //             width: 100,
  //             decoration: BoxDecoration(color: colorRow),
  //             child: DropdownButtonHideUnderline(
  //               child: DropdownButton<String>(
  //                 value: currentStatus,
  //                 icon: const Icon(Icons.arrow_drop_down, size: 16),
  //                 iconEnabledColor: Colors.black,
  //                 style: GoogleFonts.poppins(
  //                   fontSize: width / 145,
  //                   fontWeight: FontWeight.w500,
  //                   color: Colors.black,
  //                 ),
  //                 dropdownColor: Colors.white,
  //                 isExpanded: true,
  //                 items: <String>["PENDING", "ATTENDING", "CALLED"].map<DropdownMenuItem<String>>((String value) {
  //                   return DropdownMenuItem<String>(
  //                     value: value,
  //                     child: Container(
  //                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  //                       decoration: BoxDecoration(
  //                         color: value == "PENDING"
  //                             ? Colors.red.shade100
  //                             : value == "ATTENDING"
  //                             ? Colors.yellow.shade100 // Adjusted color for ATTENDING
  //                             : value == "CALLED"
  //                             ? Colors.green.shade100
  //                             : Colors.grey.shade100,
  //                         borderRadius: BorderRadius.circular(18),
  //                       ),
  //                       child: Text(
  //                         value,
  //                         textAlign: TextAlign.center,
  //                       ),
  //                     ),
  //                   );
  //                 }).toList(),
  //                 onChanged: (String? newValue) {
  //                   if (newValue != null && newValue != currentStatus) {
  //                     showDialog(
  //                       context: context,
  //                       builder: (context) => AlertDialog(
  //                         backgroundColor: whiteF4F4,
  //                         content: Container(
  //                           height: height / 6,
  //                           width: width / 5,
  //                           child: Column(
  //                             crossAxisAlignment: CrossAxisAlignment.center,
  //                             children: [
  //                               Text(
  //                                 "Confirm Status Change",
  //                                 style: GoogleFonts.poppins(
  //                                   color: black1111,
  //                                   fontWeight: FontWeight.w600,
  //                                   fontSize: 17,
  //                                 ),
  //                               ),
  //                               sizedBoxHT15,
  //                               Text(
  //                                 "Change status to \"$newValue\"?",
  //                                 style: GoogleFonts.poppins(
  //                                   fontSize: 14,
  //                                   fontWeight: FontWeight.w400,
  //                                   color: black1111,
  //                                 ),
  //                                 textAlign: TextAlign.center,
  //                               ),
  //                               sizedBoxHT20,
  //                               Row(
  //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                                 children: [
  //                                   InkWell(
  //                                     onTap: () => Navigator.pop(context),
  //                                     child: Container(
  //                                       padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
  //                                       decoration: BoxDecoration(
  //                                         borderRadius: BorderRadius.circular(63),
  //                                         color: clFFFFFF,
  //                                       ),
  //                                       child: Center(
  //                                         child: Text(
  //                                           "Cancel",
  //                                           style: GoogleFonts.poppins(
  //                                             fontWeight: FontWeight.w500,
  //                                             fontSize: 16,
  //                                             color: blue2C3F,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                   sizedBoxWT10,
  //                                   InkWell(
  //                                     onTap: () {
  //                                       // setState(() {
  //
  //
  //                                       Provider.of<PendingTasksProvider>(context, listen: false).updateCancelledandScheduledStatus(activity.id, newValue);
  //                                       // });
  //                                       ScaffoldMessenger.of(context).showSnackBar(
  //                                         const SnackBar(
  //                                           content: Text('Status changed successfully'),
  //                                           duration: Duration(seconds: 2),
  //                                           backgroundColor: Colors.green,
  //                                           behavior: SnackBarBehavior.floating,
  //                                         ),
  //                                       );
  //                                       Navigator.pop(context);
  //                                     },
  //                                     child: Container(
  //                                       padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
  //                                       decoration: BoxDecoration(
  //                                         borderRadius: BorderRadius.circular(63),
  //                                         color: blue2C3F,
  //                                       ),
  //                                       child: Text(
  //                                         "Confirm",
  //                                         style: GoogleFonts.poppins(
  //                                           fontWeight: FontWeight.w500,
  //                                           fontSize: 16,
  //                                           color: clFFFFFF,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ),
  //                     );
  //                   }
  //                 },
  //                 selectedItemBuilder: (BuildContext context) {
  //                   return <String>["PENDING", "ATTENDING", "CALLED"].map<Widget>((String value) {
  //                     return Container(
  //                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  //                       decoration: BoxDecoration(
  //                         color: value == "PENDING"
  //                             ? Colors.red.shade100
  //                             : value == "ATTENDING"
  //                             ? Colors.yellow.shade100 // Adjusted color for ATTENDING
  //                             : value == "CALLED"
  //                             ? Colors.green.shade100
  //                             : Colors.grey.shade100,
  //                         borderRadius: BorderRadius.circular(18),
  //                       ),
  //                       child: Text(
  //                         value,
  //                         textAlign: TextAlign.center,
  //                         style: GoogleFonts.poppins(
  //                           fontSize: width / 145,
  //                           fontWeight: FontWeight.w500,
  //                           color: Colors.black,
  //                         ),
  //                       ),
  //                     );
  //                   }).toList();
  //                 },
  //               ),
  //             ),
  //           ),
  //         ],
  //       ));
  // }
  Widget _buildStatusCell(ActivityModel activity, double width, double height, BuildContext context, Color colorRow) {
    // Ensure value is one of the allowed statuses, default to "PENDING" if invalid
    final currentStatus = (activity.calledStatus == "-" ? "Pending" : activity.calledStatus).toUpperCase();
    final validValue = ["PENDING", "ATTENDING", "CALLED"].contains(currentStatus) ? currentStatus : "PENDING";

    return Center(
        child: Column(
          children: [
            SizedBox(height: 10),
            Container(
              height: height / 30,
              width: 100,
              decoration: BoxDecoration(color: colorRow),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: validValue,
                  icon: const Icon(Icons.arrow_drop_down, size: 16),
                  iconEnabledColor: Colors.black,
                  style: GoogleFonts.poppins(
                    fontSize: width / 145,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  dropdownColor: Colors.white,
                  isExpanded: true,
                  items: <String>["PENDING", "ATTENDING", "CALLED"].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: value == "PENDING"
                              ? Colors.red.shade100
                              : value == "ATTENDING"
                              ? Colors.yellow.shade100 // Adjusted color for ATTENDING
                              : value == "CALLED"
                              ? Colors.green.shade100
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          value,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null && newValue != validValue) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: whiteF4F4,
                          content: Container(
                            height: height / 6,
                            width: width / 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Confirm Status Change",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 17,
                                  ),
                                ),
                                sizedBoxHT15,
                                Text(
                                  "Change status to \"$newValue\"?",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () => Navigator.pop(context),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(63),
                                          color: clFFFFFF,
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Cancel",
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16,
                                              color: blue2C3F,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    InkWell(
                                      onTap: () {
                                        // setState(() {


                                        Provider.of<PendingTasksProvider>(context, listen: false).updateCancelledandScheduledStatus(activity.id, newValue);
                                        // });
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Status changed successfully'),
                                            duration: Duration(seconds: 2),
                                            backgroundColor: Colors.green,
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(63),
                                          color: blue2C3F,
                                        ),
                                        child: Text(
                                          "Confirm",
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: clFFFFFF,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  },
                  selectedItemBuilder: (BuildContext context) {
                    return <String>["PENDING", "ATTENDING", "CALLED"].map<Widget>((String value) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: value == "PENDING"
                              ? Colors.red.shade100
                              : value == "ATTENDING"
                              ? Colors.yellow.shade100 // Adjusted color for ATTENDING
                              : value == "CALLED"
                              ? Colors.green.shade100
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          value,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: width / 145,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
            ),
          ],
        ));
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
            fontSize: width / 135,
          ),
        ),
      ),
    );
  }


  TableRow _buildTableRow(
      List<String> cells, {
        required bool isHeading,
        bool isOddRow = false,
        int? rowIndex, // Add rowIndex parameter
      }) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.asMap().entries.map((entry) {
        final cell = entry.value;
        final cellIndex = entry.key; // This is the column index
        Widget content;

        // Use Consumer at a higher level to handle both "Pending" and "Completed"
        content = Consumer<PendingTasksProvider>(
          builder: (context, value1, child) {
            // Use rowIndex to access the task

            final task = rowIndex != null ? value1.pendingTaskList[rowIndex] : null;
            if (cell == "Pending") {
              return InkWell(
                onTap: () {
                  print(task!.calledStatus);

                  if (task != null) {
                    value1.cancelledOrderAlert(context,task.calledStatus, task.id);

                    // value1.changeCallingStatusCancelledOrder(); // Assume id exists in task
                  }
                },
                child: Container(
                  width: 95,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xff008ED0),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    cell,
                    style: GoogleFonts.poppins(
                      fontWeight: wt500,
                      fontSize: font12,
                      color: clF2F2F2,
                    ),
                  ),
                ),
              );
            } else if (cell == "Completed") {
              return InkWell(
                onTap: () {


                  if (task != null) {

                    value1.changeCallingStatusCancelledOrder(task.calledStatus, task.id); // Allow status change
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFC7FFC7),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    cell,
                    style: GoogleFonts.poppins(
                      fontWeight: wt500,
                      fontSize: font12,
                      color: black1111,
                    ),
                  ),
                ),
              );
            } else if (cell == "Called") {
              return Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFADD8E6),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  cell,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: black1111,
                  ),
                ),
              );
            } else {
              return Text(
                cell,
                textAlign: TextAlign.center,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              );
            }
          },
        );

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }

  // Placeholder implementations for undefined widgets
  Widget buildSearchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  List<Widget> buildDateFields(BuildContext context, MainProvider mProvider) {
    return [
      TextField(
        decoration: InputDecoration(
          hintText: 'Start Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      TextField(
        decoration: InputDecoration(
          hintText: 'End Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
    ];
  }

  Widget buildDropdownField(
      String label,
      List<String> items,
      ValueNotifier<String?> selectedValueNotifier,
      Function(String?) onChanged,
      double width,
      double height,
      double fontSize,
      double iconSize,
      ) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white,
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
      child: Row(
        children: [
          Expanded(
            child: ValueListenableBuilder<String?>(
              valueListenable: selectedValueNotifier,
              builder: (context, selectedValue, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: DropdownButton<String>(
                    hint: Text(
                      label,
                      style: TextStyle(
                        fontSize: fontSize,
                        color: Colors.black,
                      ),
                    ),
                    value: selectedValue,
                    isExpanded: true,
                    underline: Container(),
                    icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
                    onChanged: (value) {
                      selectedValueNotifier.value = value;
                      onChanged(value);
                    },
                    items: items.map((String item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSearchButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
      child: const Text('Search'),
    );
  }

  Widget buildReplayButton(MainProvider mProvider) {
    return IconButton(
      icon: const Icon(Icons.refresh),
      onPressed: () {
        // Reset filters or reload data
      },
    );
  }

  void _handleReassignPhoneOrder(ActivityModel activity, BuildContext context) async {
    showLoaderDialog(context);
    try {
      final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      await provider.updatePhoneOrder(activity);
      await provider.fetchPhoneOrderJobRoles();
      await provider.getAllProducts(
        activity.customerRegion,
        activity.customerPrice.toString(),
      );
      final activityPro = Provider.of<ActivityLogsProvider>(context, listen: false);
      activityPro.selectedCustomerRegion = activity.customerRegion;
      activityPro.selectedCustomerID = activity.customerId;
      activityPro.selectedCustomerRouteId = activity.customerRoute;
    } catch (e) {
      print("Error in _handleReassignPhoneOrder: $e");
    } finally {
      hideLoader(context);
    }

    final String targetId = (activity.phoneOrderId.isNotEmpty)
        ? activity.phoneOrderId
        : activity.id;

    callNext(
      PhoneOrderPage_CustomerCareWeb(
        isEditDetails: false,
        region: activity.customerRegion,
        cusID: activity.customerId,
        docID: targetId,
        isEdit: true,
        isReassign: true,
        routeId: activity.customerRoute,
        cusDsrBottles: activity.customerDsrBottles ?? 0,
        routeNo: activity.customerRoute,
        customerCode: activity.customerCode,
      ),
      context,
    );
  }
}

class NoBouncingScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics(); // Clamps scrolling to content bounds
  }
}
