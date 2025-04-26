import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/ActivityLogsPage.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CancelOrder_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/Reschedule_ShowDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/followUpCall_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activityLogsScreen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/activityModel.dart';
import '../../utils/rescgeduleAlert.dart';
import '../../views/activityLogs/widgets/activityLogsCustomerDetailsDialogue.dart';

// Date format for output
var outputDateTimeFormat = DateFormat('dd-MM-yyyy hh:mm aa');

class ActivityLogs_Widget extends StatelessWidget {
  ActivityLogs_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<ActivityLogsProvider>(
      builder: (context, value, child) {
        print(value.ThreeitemfilteractivityLogsList.map((e) => e.callType,));
        print("saasdadsas");
        // Filter activity logs for different call types
        final phoneOrderLogs = value.ThreeitemfilteractivityLogsList
            .where((log) => log.callType == "PHONEORDER")
            .toList();
        final complaintLogs = value.ThreeitemfilteractivityLogsList
            .where((log) => log.callType == "TICKET")
            .toList();
        final shiftLocLogs = value.ThreeitemfilteractivityLogsList
            .where((log) => log.callType == "SHIFT_LOCATION")
            .toList();
        final markVaction = value.ThreeitemfilteractivityLogsList
            .where((log) => log.callType == "MARK VACATION")
            .toList();
        final otherCall = value.ThreeitemfilteractivityLogsList
            .where((log) => log.callType == "OTHERCALL")
            .toList();
        final newConnection = value.ThreeitemfilteractivityLogsList
            .where((log) => log.callType == "NEW CONNECTION")
            .toList();
        final serviceRequest = value.ThreeitemfilteractivityLogsList
            .where((log) => log.callType == "SERVICE_REQUEST")
            .toList();

        return Row(
          children: [
            Container(
              width: width / 2.35,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  // 1st part: Header
                  value.ThreeitemfilteractivityLogsList.isNotEmpty?   Padding(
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
                            value.applyInitalActivityLogs("TICKET");
                            callNext(const Activitylogsscreen(), context);
                          },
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
                                Icons.arrow_forward_ios,
                                color: blue3F9D,
                                size: 11,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ):SizedBox(),
                  sizedBoxHT5,

                  // 2nd part: Phone Order Section
                  if (phoneOrderLogs.isNotEmpty)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: phoneOrderLogs.length,
                      itemBuilder: (context, index) {
                        final log = phoneOrderLogs[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 33),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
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
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: "Phone Order",
                                      fontSize: font12,
                                      fontweight: wt600,
                                      color: black1111,
                                    ),
                                    Container(
                                      height: height / 35,
                                      width: width / 15,
                                      decoration: BoxDecoration(
                                        color: orange9500.withAlpha(15),
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: log.customerStatus == "Pending"
                                              ? "Pending"
                                              : log.customerStatus,
                                          fontSize: font10,
                                          color: orange9500,
                                          fontweight: wt600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                // Product Details
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                        const NeverScrollableScrollPhysics(),
                                        itemCount: log.productModel.length,
                                        itemBuilder: (context, i) {
                                          final product = log.productModel[i];
                                          return Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                      crossAxisAlignment:
                                      CrossAxisAlignment.end,
                                      children: [
                                        // Row(
                                        //   children: [
                                        //     Text_Widget(
                                        //       text: "Delivery Time :",
                                        //       fontSize: font12,
                                        //       fontweight: wt400,
                                        //       color: grey5454,
                                        //     ),
                                        //     sizedBoxWT10,
                                        //     Text_Widget(
                                        //       text: log.time,
                                        //       fontSize: font12,
                                        //       fontweight: wt500,
                                        //       color: black1111,
                                        //     ),
                                        //   ],
                                        // ),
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
                                              text: log.deliveryDate,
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
                                  children: [
                                    Text_Widget(
                                      text: outputDateTimeFormat
                                          .format(log.createdDateTime),
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Container(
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
                                      // Upload Transaction Document Button
                                      Container(
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 5, vertical: 5),
                                        width: width / 5.8,
                                        height: height / 10,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                          BorderRadius.circular(10),
                                        ),
                                        child: InkWell(
                                          onTap: () async {
                                            await context
                                                .read<
                                                CustomerCareWebMainProvider>()
                                                .pickTicketImage(context,
                                                "activityPhoneOrder", log.id);
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10),
                                            child: Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text:
                                                  "Upload Transaction Document",
                                                  fontSize: font11,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                                const Icon(
                                                  Icons.add_photo_alternate,
                                                  color: blue3F9D,
                                                  size: 21,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT40,
                                      // Show Transaction Verified only if an image is uploaded
                                      if (log.photo != null)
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
                                              text: outputDateTimeFormat.format(
                                                  log.createdDateTime),
                                              fontSize: font8,
                                              color: grey5454,
                                              fontweight: wt400,
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT15,
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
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
                                                  docID: log.id);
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
                                            borderRadius:
                                            BorderRadius.circular(15),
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
                                      InkWell(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return const CancelOrder_showDialogue();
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
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                  // 3rd part: Complaint - Service Section
                  if (complaintLogs.isNotEmpty)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: complaintLogs.length,
                      itemBuilder: (context, index) {
                        final log = complaintLogs[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 33),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                            height: height / 6.6,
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
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: "Complaint - Service",
                                      fontSize: font12,
                                      fontweight: wt600,
                                      color: black1111,
                                    ),
                                    Container(
                                      height: height / 35,
                                      width: width / 15,
                                      decoration: BoxDecoration(
                                        color: greenC759.withAlpha(15),
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: log.customerStatus == "Resolved"
                                              ? "Resolved"
                                              : log.customerStatus,
                                          fontSize: font10,
                                          color: greenC759,
                                          fontweight: wt600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: log.complaintBrief,
                                      fontSize: font12,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(right: 30),
                                      child: Text_Widget(
                                        text: "By ${log.agentName}",
                                        fontSize: font12,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: outputDateTimeFormat
                                          .format(log.createdDateTime),
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                sizedBoxHT15,
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                  // 4th part: Shift Location Section
                  if (shiftLocLogs.isNotEmpty)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: shiftLocLogs.length,
                      itemBuilder: (context, index) {
                        ActivityModel log = shiftLocLogs[index];
                        return InkWell(
                          onTap: () {
                            activityLogsShowDialogue(context, log);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 33),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              height: height / 6.6,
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
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Shift - Location",
                                        fontSize: font12,
                                        fontweight: wt600,
                                        color: black1111,
                                      ),
                                      Container(
                                        height: height / 35,
                                        width: width / 15,
                                        decoration: BoxDecoration(
                                          color: greenC759.withAlpha(15),
                                          borderRadius:
                                          BorderRadius.circular(18),
                                        ),
                                        child: Center(
                                          child: Text_Widget(
                                            text: log.customerStatus ==
                                                "Resolved"
                                                ? "Resolved"
                                                : log.customerStatus,
                                            fontSize: font10,
                                            color: greenC759,
                                            fontweight: wt600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: log.complaintBrief,
                                        fontSize: font12,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      Padding(
                                        padding:
                                        const EdgeInsets.only(right: 30),
                                        child: Text_Widget(
                                          text: "By ${log.agentName}",
                                          fontSize: font12,
                                          fontweight: wt500,
                                          color: grey5454,
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      Text_Widget(
                                        text: outputDateTimeFormat
                                            .format(log.createdDateTime),
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT15,
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                  // The remaining sections (Mark Vacation, Other Call, New Connection, Service Request)
                  // have been refactored into a helper function to reduce duplicate code
                  _buildLogSection(markVaction, "Mark Vacation", context, height, width),
                  _buildLogSection(otherCall, "Other Call", context, height, width),
                  _buildLogSection(newConnection, "New Connection", context, height, width),
                  _buildLogSection(serviceRequest, "Service Request", context, height, width),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper method to reduce duplicate code for similar log sections
  Widget _buildLogSection(List<ActivityModel> logs, String title, BuildContext context, double height, double width) {
    if (logs.isEmpty) return const SizedBox.shrink();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: logs.length,
      itemBuilder: (context, index) {
        final log = logs[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 33),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            height: height / 6.6,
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
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color: greenC759.withAlpha(15),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: log.customerStatus == "Resolved" ? "Resolved" : log.customerStatus,
                          fontSize: font10,
                          color: greenC759,
                          fontweight: wt600,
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
                      text: log.complaintBrief,
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 30),
                      child: Text_Widget(
                        text: "By ${log.agentName}",
                        fontSize: font12,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ),
                  ],
                ),
                sizedBoxHT5,
                Row(
                  children: [
                    Text_Widget(
                      text: outputDateTimeFormat.format(log.createdDateTime),
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ],
                ),
                sizedBoxHT15,
              ],
            ),
          ),
        );
      },
    );
  }
}