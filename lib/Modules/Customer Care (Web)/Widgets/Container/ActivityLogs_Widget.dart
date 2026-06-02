import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CancelOrder_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activityLogsScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Widgets/customer_message_editor.dart';

import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/activityModel.dart';
import '../../utils/rescgeduleAlert.dart';
import '../showDialogs/cancel_vacation_show_dialog.dart';

// Date format for output

var outputDateTimeFormat = DateFormat('dd-MM-yyyy hh:mm aa');

class ActivityLogs_Widget extends StatelessWidget {
  const ActivityLogs_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<ActivityLogsProvider>(
      builder: (context, value, child) {
        // Debugging

        // if (value.isLoading) {
        //   return const Center(child: CircularProgressIndicator());
        // }
        if (value.ThreeitemfilteractivityLogsList.isEmpty) {
          return Center(
            child: Text_Widget(
              text: "No activity logs available",
              fontSize: font14,
              fontweight: wt400,
              color: grey5454,
            ),
          );
        }
        return Row(
          children: [
            Container(
              width: width / 2.35,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 10, bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Activity Logs",
                            fontSize: font14,
                            fontweight: wt600,
                            color: black1111,
                          ),
                          InkWell(
                            onTap: () {
                              value.resetFilterActivityLogsFilters();
                              value.applyInitalActivityLogs("CALL_BACK");
                              // value.applyInitalActivityLogsAll();
                              value.setSecondFilter(0);

                              callNext(const Activitylogsscreen(), context);
                            },
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: "View More",
                                  fontSize: font11,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                                const Icon(Icons.arrow_forward_ios,
                                    color: blue3F9D, size: 11),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT5,

                    // Single ListView for all logs
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: value.ThreeitemfilteractivityLogsList.length,
                      itemBuilder: (context, index) {
                        final log =
                            value.ThreeitemfilteractivityLogsList[index];

                        switch (log.callType) {
                          case "PHONEORDER":
                            return _buildPhoneOrderCard(
                                context, log, index, height, width);
                          case "TICKET":
                            return _buildLogCard(
                                context, log, "Ticket Raised", height, width, index);
                          case "SHIFT_LOCATION":
                            return _buildLogCard(context, log,
                                "Shift - Location", height, width, index);
                          case "MARK VACATION":
                            return _buildVacationCard(context, log,
                                "Mark Vacation", height, width, index);
                          case "OTHERCALL":
                            return _buildLogCard(
                                context, log, "Other Call", height, width, index);

                          case "CALL_BACK":
                            return _buildLogCard(
                                context, log, "Call Back", height, width, index);
                          case "NEW_CONNECTION":
                            return _buildLogCard(
                                context, log, "New Connection", height, width, index);
                          case "SERVICE_REQUEST":
                            return _buildLogCard(
                                context, log, "Service Request", height, width, index);
                          case "PRODUCT RETURN":
                            return _buildReturnProductCard(
                                context, log, index, height, width);
                          case "CANCELLED_ORDER":
                            return _buildLogCard(
                                context, log, "Cancelled Order", height, width, index);
                          default:
                            return const SizedBox
                                .shrink(); // Handle unknown call types
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPhoneOrderCard(BuildContext context, ActivityModel log,
      int index, double height, double width) {
    print(
        "Phone Order Log: ${log.id}, Status: ${log.phoneOrderDeliveryStatus} payment Status: ${log.phoneOrderTransactionStatus}");
    print("🟡 Phone Order - productModel.length: ${log.productModel.length}");
    print("🟡 Phone Order - productModel items:");
    for (var i = 0; i < log.productModel.length; i++) {
      var p = log.productModel[i];
      print(
          "  [$i] ${p.productName} | Qty: ${p.quantity} | Price: ${p.productPrice} | Category: ${p.productCategory}");
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.1),
              spreadRadius: -5,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: "Phone Order",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color:
                            log.phoneOrderDeliveryStatus.trim().toLowerCase() ==
                                    "completed"
                                ? Color(0XFFB4FFC7)
                                : log.phoneOrderDeliveryStatus
                                            .trim()
                                            .toLowerCase() ==
                                        "pending"
                                    ? Color(0XFFFFC471)
                                    : log.phoneOrderDeliveryStatus
                                                .trim()
                                                .toLowerCase() ==
                                            "cancelled"
                                        ? Color(0XFFFFCBC8)
                                        : log.phoneOrderDeliveryStatus
                                                    .trim()
                                                    .toLowerCase() ==
                                                "delivered"
                                            ? Color(0XFFB4FFC7)
                                            : log.phoneOrderDeliveryStatus
                                                        .trim()
                                                        .toLowerCase() ==
                                                    "rescheduled"
                                                ? Color(0xffFFAFDDF3)
                                                : Color(0xffC3ECFF),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: log.phoneOrderDeliveryStatus == "-"
                              ? "Pending".toUpperCase()
                              : log.phoneOrderDeliveryStatus == "CANCELLED"
                                  ? "Cancelled".toUpperCase()
                                  : log.phoneOrderDeliveryStatus.toUpperCase(),
                          fontSize: font10,
                          color: Colors.black,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    // Show status change button only when assigned to Customer Care
                    if (log.assignedTo == "Customer Care")
                      Consumer<ActivityLogsProvider>(
                        builder: (context, activityProvider, child) {
                          return GestureDetector(
                            onTap: () {},
                            child: activityProvider.buildStatusChangeDialog(
                              log.calledStatus,
                              log.id,
                              log.callType,
                              context,
                              log,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ],
            ),
            sizedBoxHT5,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: log.productModel.length,
                    itemBuilder: (context, i) {
                      final product = log.productModel[i];
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: product.productName,
                                fontSize: font12,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text:
                                    "${product.quantity} - ${product.productPrice} AED",
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Delivery Date :",
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: log.phoneOrderDeliveryDate,
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            sizedBoxHT5,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: outputDateTimeFormat.format(log.createdDateTime),
                  fontSize: font10,
                  fontweight: wt400,
                  color: grey5454,
                ),
                Text_Widget(
                  text: "Order No: ${log.orderNumber}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),
            sizedBoxHT5,
            log.phoneOrderDeliveryStatus != "CANCELLED"
                ? Column(
                    children: [
                      log.paymentType == "Bank Transfer"
                          ? InkWell(
                              onTap: () {
                                final bytes = log.transactionImage;
                                print(log.photo);
                                print("log.photo");
                                if (bytes == null || bytes.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('No photo available')),
                                  );
                                  return;
                                }

                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('Transaction Document'),
                                    content: ConstrainedBox(
                                      constraints: const BoxConstraints(
                                          maxWidth: 500, maxHeight: 600),
                                      child: InteractiveViewer(
                                        minScale: 0.5,
                                        maxScale: 5,
                                        child: Image.memory(
                                          bytes,
                                          fit: BoxFit.contain,
                                          filterQuality: FilterQuality.high,
                                          gaplessPlayback: true,
                                        ), // Uses Image.memory with Uint8List
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: const Text('Close'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                width: width / 2.6,
                                height: height / 16,
                                decoration: BoxDecoration(
                                  color: greyF4F4,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Row(
                                  children: [
                                    sizedBoxWT40,
                                    // Container(
                                    //   margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                                    //   width: width / 5.8,
                                    //   height: height / 10,
                                    //   decoration: BoxDecoration(
                                    //     color: greyF4F4,
                                    //     borderRadius: BorderRadius.circular(10),
                                    //   ),
                                    //   child:
                                    //   SizedBox(),
                                    //   // InkWell(
                                    //   //   onTap: () async {
                                    //   //     await context
                                    //   //         .read<CustomerCareWebMainProvider>()
                                    //   //         .pickTicketImage(context, "activityPhoneOrder", log.id, index);
                                    //   //   },
                                    //   //   child: Padding(
                                    //   //     padding: const EdgeInsets.symmetric(horizontal: 10),
                                    //   //     child: Row(
                                    //   //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //   //       children: [
                                    //   //         Text_Widget(
                                    //   //           text: "Upload Transaction Document",
                                    //   //           fontSize: font11,
                                    //   //           fontweight: wt400,
                                    //   //           color: black1111,
                                    //   //         ),
                                    //   //         const Icon(
                                    //   //           Icons.add_photo_alternate,
                                    //   //           color: blue3F9D,
                                    //   //           size: 21,
                                    //   //         ),
                                    //   //       ],
                                    //   //     ),
                                    //   //   ),
                                    //   // ),
                                    // ),
                                    sizedBoxWT40,
                                    if (log.phoneOrderTransactionStatus ==
                                        "PAID")
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: height / 35,
                                            width: width / 10,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(18),
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: "Transaction Verified",
                                                fontSize: font10,
                                                color: greenC759,
                                                fontweight: wt600,
                                              ),
                                            ),
                                          ),
                                          sizedBoxHT3,
                                          Text_Widget(
                                            text: outputDateTimeFormat
                                                .format(log.createdDateTime),
                                            fontSize: font8,
                                            color: grey5454,
                                            fontweight: wt400,
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            )
                          : SizedBox(),
                      sizedBoxHT15,
                      log.phoneOrderDeliveryStatus != "COMPLETED"
                          ?
                          // log.addedAdminType != "Customer Care" ?
                          Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return Reschedule_ShowDialog(
                                            docID: log.id,
                                            date: log.deliveryDate,
                                            index: index,
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      width: width / 10,
                                      height: height / 25,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: blue3F9D),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.calendar_today,
                                            color: blue3F9D,
                                            size: 19,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: "Reschedule",
                                            fontSize: font12,
                                            fontweight: wt500,
                                            color: blue3F9D,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT5,
                                  Consumer<ActivityLogsProvider>(
                                      builder: (context1, value10, child) {
                                    return InkWell(
                                      onTap: () {
                                        value10.clearCancelCt();
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return CancelOrder_showDialogue(
                                                id: log.id, index: index);
                                          },
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 5),
                                        width: width / 10,
                                        height: height / 25,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: red3B30),
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.cancel,
                                              color: red3B30,
                                              size: 21,
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: "Cancel Order",
                                              fontSize: font12,
                                              fontweight: wt500,
                                              color: red3B30,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            )
                          // : const SizedBox()
                          : const SizedBox(),
                    ],
                  )
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  Widget _buildReturnProductCard(
    BuildContext context,
    ActivityModel log,
    int index,
    double height,
    double width,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.1),
              spreadRadius: -5,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            /// 🔹 Title + Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: "Product Return",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color: log.returnStatus.trim().toLowerCase() ==
                                "completed"
                            ? const Color(0XFFB4FFC7)
                            : log.returnStatus.trim().toLowerCase() == "pending"
                                ? const Color(0XFFFFC471)
                                : log.returnStatus.trim().toLowerCase() ==
                                        "cancelled"
                                    ? const Color(0XFFFFCBC8)
                                    : log.returnStatus.trim().toLowerCase() ==
                                            "delivered"
                                        ? const Color(0XFFB4FFC7)
                                        : log.returnStatus
                                                    .trim()
                                                    .toLowerCase() ==
                                                "rescheduled"
                                            ? const Color(0xffFFAFDDF3)
                                            : const Color(0xffC3ECFF),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: log.returnStatus,
                          fontSize: font10,
                          fontweight: wt600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    Consumer<ActivityLogsProvider>(
                      builder: (context, activityProvider, child) {
                        return GestureDetector(
                          onTap: () {},
                          child: activityProvider.buildStatusChangeDialog(
                            log.returnStatus,
                            log.id,
                            log.callType,
                            context,
                            log,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),

            sizedBoxHT5,

            /// 🔹 Product Return Details
            if (log.productReturnData != null) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// LEFT: Products
                  Expanded(
                    child: ListView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        /// 5 Gallon Bottle
                        if ((log.productReturnData?['fiveGallonBottle']
                                    ?['return'] ??
                                0) >
                            0)
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Text_Widget(
                                  text: '5 Gallon Bottle',
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Center(
                                  child: Text_Widget(
                                    text:
                                        '${log.productReturnData?['fiveGallonBottle']?['return']}',
                                    fontSize: font12,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ],
                          ),

                        /// Other Products
                        ...((log.productReturnData?['products']
                                    as Map<String, dynamic>?) ??
                                {})
                            .entries
                            .map((entry) {
                          final productName = entry.key;
                          final returnCount = entry.value['return'] ?? 0;

                          if (returnCount > 0) {
                            return Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text_Widget(
                                    text: productName,
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Center(
                                    child: Text_Widget(
                                      text: '$returnCount',
                                      fontSize: font12,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        }).toList(),
                      ],
                    ),
                  ),

                  /// RIGHT: Return Date
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text_Widget(
                            text: "Return Date :",
                            fontSize: font11,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: (log.productReturnData?['returnDate'] !=
                                        null &&
                                    log.productReturnData!['returnDate']
                                        .toString()
                                        .isNotEmpty)
                                ? DateFormat('dd-MM-yyyy').format(
                                    DateTime.parse(
                                        log.productReturnData?['returnDate']),
                                  )
                                : "-",
                            fontSize: font12,
                            fontweight: wt500,
                            color: black1111,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],

            sizedBoxHT5,

            /// 🔹 Created Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: outputDateTimeFormat.format(log.createdDateTime),
                  fontSize: font10,
                  fontweight: wt400,
                  color: grey5454,
                ),
                Text_Widget(
                  text: "Order No: ${log.orderNumber}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),

            sizedBoxHT5,
            
            if (log.returnStatus.toUpperCase() != "COMPLETED" &&
                log.returnStatus.toUpperCase() != "CANCELLED" &&
                log.returnStatus.toUpperCase() != "RESOLVED") ...[
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          String taskDate = (log.deliveryDate.isNotEmpty && log.deliveryDate != "-")
                              ? log.deliveryDate
                              : log.date;
                          return Reschedule_ShowDialog(
                            docID: log.id,
                            date: taskDate,
                            index: index,
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: blue3F9D),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            color: blue3F9D,
                            size: 16,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Reschedule",
                            fontSize: font11,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT5,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVacationCard(
    BuildContext context,
    ActivityModel log,
    String title,
    double height,
    double width,
    int index,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        // height: height / 6.6,
        width: width / 2.6,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.1),
              spreadRadius: -5,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: title,
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color: //log.phoneOrderDeliveryStatus.trim().toLowerCase() == "completed" ? Color(0XFFB4FFC7) :
                            //log.phoneOrderDeliveryStatus.trim().toLowerCase() == "pending" ? Color(0XFFFFC471) :
                            log.vacationStatus.trim().toLowerCase() ==
                                        "cancelled" ||
                                    (log.vacationStatus == "ON_VACATION" &&
                                        (log.vacationToDate_dateTime
                                                ?.isAfter(DateTime.now()) ??
                                            false)) ||
                                    log.vacationStatus.trim().toLowerCase() ==
                                        "no"
                                ? //Color(0XFFFFCBC8):Color(0XFFFFCBC8),
                                Color(0XFFFFCBC8)
                                : Color(0XFFFFC471),
                        //   log.phoneOrderDeliveryStatus.trim().toLowerCase() == "delivered" ?   Color(0XFFB4FFC7) :
                        // log.phoneOrderDeliveryStatus.trim().toLowerCase() == "rescheduled" ? Color(0xffFFAFDDF3) :
                        // Color(0xffC3ECFF),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: title == "Shift - Location"
                              ? log.shiftedStatus
                              : title == "Mark Vacation"
                                  ? log.vacationStatus == "-" ||
                                          log.vacationStatus == "NO"
                                      ? "Pending"
                                      : log.vacationStatus == "ON_VACATION" &&
                                              (log.vacationToDate_dateTime
                                                      ?.isAfter(
                                                          DateTime.now()) ??
                                                  false)
                                          ? "ON VACATION"
                                          : log.vacationStatus ==
                                                      "ON_VACATION" &&
                                                  (log.vacationToDate_dateTime
                                                          ?.isBefore(
                                                              DateTime.now()) ??
                                                      true)
                                              ? "ACTIVE"
                                              : log.vacationStatus
                                  : title == "Call Back"
                                      ? log.calledStatus
                                      : title == "Ticket Raised"
                                          ? log.calledStatus == "-"
                                              ? "Pending"
                                              : log.calledStatus
                                          : title == "Product Return"
                                              ? log.returnStatus
                                              : log.customerStatus == "Resolved"
                                                  ? "Resolved"
                                                  : log.customerStatus,
                          fontSize: font10,
                          color: greenC759,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    Consumer<ActivityLogsProvider>(
                      builder: (context, activityProvider, child) {
                        return GestureDetector(
                          onTap: () {},
                          child: activityProvider.buildStatusChangeDialog(
                            log.vacationStatus,
                            log.id,
                            log.callType,
                            context,
                            log,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            sizedBoxHT5,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: title == "Shift - Location"
                      ? log.shiftingLocation
                      : title == "Mark Vacation"
                          ? log.customerMessage
                          : title == "Ticket Raised"
                              ? log.customerMessage
                              : title == "Call Back"
                                  ? log.customerMessage
                                  : title == "New Connection"
                                      ? log.customerName
                                      : log.complaintBrief,
                  fontSize: font12,
                  fontweight: wt400,
                  color: black1111,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 0),
                  child: SizedBox(
                    width: width / 14,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text_Widget(
                        text: "By ${log.agentName}",
                        fontSize: font11,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            sizedBoxHT5,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: outputDateTimeFormat.format(log.createdDateTime),
                  fontSize: font10,
                  fontweight: wt400,
                  color: grey5454,
                ),
                Text_Widget(
                  text: "Order No: ${log.orderNumber}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),
            sizedBoxHT15,
            log.vacationStatus == 'ON_VACATION' &&
                    (log.vacationToDate_dateTime?.isAfter(DateTime.now()) ??
                        false)
                ? Consumer<ActivityLogsProvider>(
                    builder: (context1, value10, child) {
                    return Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: () {
                          print("sdfsdfmmnmmm ${log.id}");
                          value10.clearCancelCt();
                          showDialog(
                            context: context,
                            builder: (context) {
                              return CancelVacationShowDialog(
                                id: log.id,
                                index: index,
                                customerId: log.customerId,
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          width: width / 10,
                          height: height / 25,
                          decoration: BoxDecoration(
                            border: Border.all(color: red3B30),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.cancel,
                                color: red3B30,
                                size: 21,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Cancel Vacation",
                                fontSize: font12,
                                fontweight: wt500,
                                color: red3B30,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  })
                : SizedBox(),
          ],
        ),
      ),
    );
  }

  Widget _buildLogCard(BuildContext context, ActivityModel log, String title,
      double height, double width, int index) {
    print('========== ACTIVITY LOG CARD DETAILS ==========');
    print('Document ID: ${log.id}');
    print('Title: $title');
    print('Acknowledgment Status: ${log.acknowledgmentStatus}');
    print('Rejection Remark: ${log.rejectionRemark ?? "N/A"}');
    print('Customer Name: ${log.customerName}');
    print('Customer ID: ${log.customerId}');
    print('Call Type: ${log.callType}');
    print('Issue: ${log.issue}');
    print('Main Issue: ${log.mainIssue}');
    print('Sub Issue: ${log.subIssue}');
    print('Complaint Brief: ${log.complaintBrief}');
    print('Customer Message: ${log.customerMessage}');
    print('Agent Name: ${log.agentName}');
    print('Created Date: ${outputDateTimeFormat.format(log.createdDateTime)}');
    print('Called Status: ${log.calledStatus}');
    print('Phone Order Status: ${log.phoneOrderDeliveryStatus}');
    print('Customer Status: ${log.customerStatus}');
    print('Return Status: ${log.returnStatus}');
    print('Other Call Status: ${log.otherCallStatus}');
    print('Vacation Status: ${log.vacationStatus}');
    print('Complaint Status: ${log.complaintStatus}');
    print('Cancelled Order Status: ${log.cancelledOrderStatus}');
    print('Shifted Status: ${log.shiftedStatus}');
    print('Completed By: ${log.completedBy}');
    print('Remarks: ${log.remarks}');
    print('================================================');

    bool canReschedule = true;
    String status = log.calledStatus.toUpperCase();
    String typeStatus = log.otherCallStatus.toUpperCase();
    String returnStatus = log.returnStatus.toUpperCase();
    String customerStatus = log.customerStatus.toUpperCase();
    String vacationStatus = log.vacationStatus.toUpperCase();
    String callType = log.callType.toUpperCase();

    if (status == "COMPLETED" || status == "CANCELLED" || status == "RESOLVED" ||
        typeStatus == "COMPLETED" || typeStatus == "CANCELLED" || typeStatus == "RESOLVED" ||
        returnStatus == "COMPLETED" || returnStatus == "CANCELLED" ||
        customerStatus == "COMPLETED" || customerStatus == "CANCELLED" || customerStatus == "RESOLVED" ||
        vacationStatus == "COMPLETED" || vacationStatus == "CANCELLED") {
      canReschedule = false;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        // height: height / 6.2,
        width: width / 2.6,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.1),
              spreadRadius: -5,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: title,
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        // color: greenC759.withAlpha(15),
                        color: (title == "Ticket Raised"
                                    ? log.otherCallStatus.trim().toLowerCase()
                                    : log.phoneOrderDeliveryStatus
                                        .trim()
                                        .toLowerCase()) ==
                                "completed"
                            ? Color(0XFFB4FFC7)
                            : log.phoneOrderDeliveryStatus.trim().toLowerCase() ==
                                    "pending"
                                ? Color(0XFFFFC471)
                                : log.phoneOrderDeliveryStatus.trim().toLowerCase() ==
                                        "cancelled"
                                    ? Color(0XFFFFCBC8)
                                    : log.phoneOrderDeliveryStatus
                                                .trim()
                                                .toLowerCase() ==
                                            "delivered"
                                        ? Color(0XFFB4FFC7)
                                        : log.phoneOrderDeliveryStatus
                                                    .trim()
                                                    .toLowerCase() ==
                                                "rescheduled"
                                            ? Color(0xffFFAFDDF3)
                                            : title == "Cancelled Order"
                                                ? log.calledStatus
                                                            .trim()
                                                            .toLowerCase() ==
                                                        "pending"
                                                    ? Color(0XFFFFC471)
                                                    : log.calledStatus
                                                                .trim()
                                                                .toLowerCase() ==
                                                            "attending"
                                                        ? Colors.purple[100]!
                                                        : log.calledStatus
                                                                    .trim()
                                                                    .toLowerCase() ==
                                                                "completed"
                                                            ? Color(0XFFB4FFC7)
                                                            : Color(0xffC3ECFF)
                                                : log.customerStatus
                                                            .trim()
                                                            .toLowerCase() ==
                                                        "active"
                                                    ? Color(0XFFB4FFC7)
                                                    : Color(0xffC3ECFF),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: title == "Shift - Location"
                              ? log.otherCallStatus
                              : title == "Mark Vacation"
                                  ? log.vacationStatus
                                  : title == "Call Back"
                                      ? log.calledStatus == "Pending"
                                          ? "PENDING"
                                          : log.calledStatus
                                      : title == "New Connection"
                                          ? log.customerStatus == "PENDING"
                                              ? 'pending'
                                              : 'completed'
                                          : title == "Other Call"
                                              ? log.calledStatus == "Pending"
                                                  ? "PENDING"
                                                  : log.calledStatus
                                              : title == "Ticket Raised"
                                                  ? log.otherCallStatus == "-"
                                                      ? "PENDING"
                                                      : log.otherCallStatus
                                                  : title == "Product Return"
                                                      ? log.returnStatus
                                                      : title ==
                                                              "Cancelled Order"
                                                          ? log.calledStatus ==
                                                                  "Pending"
                                                              ? "PENDING"
                                                              : log.calledStatus
                                                          : log.customerStatus ==
                                                                  "Resolved"
                                                              ? "Resolved"
                                                              : log
                                                                  .customerStatus,
                          fontSize: font10,
                          color: Colors.black,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    Consumer<ActivityLogsProvider>(
                      builder: (context, activityProvider, child) {
                        return GestureDetector(
                          onTap: () {},
                          child: activityProvider.buildStatusChangeDialog(
                            log.calledStatus,
                            log.id,
                            log.callType,
                            context,
                            log,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            sizedBoxHT5,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text_Widget(
                    text: title == "Shift - Location"
                        ? log.shiftingLocation
                        : title == "Mark Vacation"
                            ? log.customerMessage
                            : title == "Ticket Raised"
                                ? log.customerMessage
                                : title == "Call Back"
                                    ? log.customerMessage
                                    : title == "Cancelled Order"
                                        ? log.cancellationReason
                                        : title == "New Connection"
                                            ? log.customerName
                                            : (log.complaintBrief != null &&
                                                    log.complaintBrief
                                                        .isNotEmpty &&
                                                    log.complaintBrief != "-" &&
                                                    log.complaintBrief
                                                            .toLowerCase() !=
                                                        "null"
                                                ? log.complaintBrief
                                                : log.subIssue),
                    textOverflow: TextOverflow.ellipsis,
                    fontSize: font12,
                    fontweight: wt400,
                    color: black1111,
                  ),
                ),
              ],
            ),
            sizedBoxHT5,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text_Widget(
                  text: outputDateTimeFormat.format(log.createdDateTime),
                  fontSize: font10,
                  fontweight: wt400,
                  color: grey5454,
                ),
                Text_Widget(
                  text: "Order No: ${log.orderNumber}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),
            if (log.acknowledgmentStatus.trim().toUpperCase() ==
                'REJECTED') ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.cancel, color: Colors.red.shade400, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    "Rejected",
                    style: TextStyle(
                      color: Colors.red.shade400,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (log.rejectionRemark != null &&
                      log.rejectionRemark!.isNotEmpty) ...[
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        "• ${log.rejectionRemark}",
                        style: TextStyle(
                          color: Colors.red.shade300,
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ],
              ),
            ],
            
            if (canReschedule) ...[
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          String taskDate = (log.deliveryDate.isNotEmpty && log.deliveryDate != "-")
                              ? log.deliveryDate
                              : log.date;
                          return Reschedule_ShowDialog(
                            docID: log.id,
                            date: taskDate,
                            index: index,
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: blue3F9D),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            color: blue3F9D,
                            size: 16,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Reschedule",
                            fontSize: font11,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
            sizedBoxHT15,
          ],
        ),
      ),
    );
  }

  Widget buildStatusChip(String status, {VoidCallback? onTap}) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;
    IconData? icon;
    Image? image;

    switch (status.toLowerCase()) {
      case 'pending':
        backgroundColor = Color(0xffFFF5CC);
        textColor = Color(0xffE5B800);
        borderColor = Color(0xffE5B800);
        icon = null;
        image = const Image(
          image: AssetImage(
            "assets/pending_icon.png",
          ),
          height: 15,
          width: 15,
        );
        break;
      case 'attending':
        backgroundColor = Colors.purple[50]!;
        textColor = Colors.purple[700]!;
        borderColor = Colors.purple[200]!;
        icon = Icons.person;
        break;
      case 'completed':
        backgroundColor = Colors.green[50]!;
        textColor = Colors.green[700]!;
        borderColor = Colors.green[200]!;
        icon = Icons.check_circle;
        break;
      default:
        backgroundColor = Colors.grey[50]!;
        textColor = Colors.grey[700]!;
        borderColor = Colors.grey[200]!;
        icon = Icons.info;
    }

    Widget statusWidget = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          (icon == null && image != null)
              ? image
              : Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            status,
            style: GoogleFonts.poppins(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          // if (onTap != null) ...[
          const SizedBox(width: 4),
          Icon(Icons.keyboard_arrow_down, size: 18, color: textColor),
          // ],
        ],
      ),
    );

    // Wrap with GestureDetector if onTap is provided
    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: statusWidget,
      );
    }

    return statusWidget;
  }
}
