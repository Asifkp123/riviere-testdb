import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/showDialogs/returnProduct_showDialog.dart';
import '../../modalClass/activityModel.dart';
import '../../modalClass/modals.dart';
import '../PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import 'loadMoreForPendingTask.dart';

class PendingTaskReturnProuct extends StatefulWidget {
  PendingTaskReturnProuct({super.key});

  @override
  State<PendingTaskReturnProuct> createState() =>
      _PhoneordersForAssignedtabsState();
}

class _PhoneordersForAssignedtabsState extends State<PendingTaskReturnProuct> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("PRODUCT RETURN", context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingReturnProductCount();
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Consumer<PendingTasksProvider>(
        builder: (context, provider, child) {
          return Expanded(
            child: Column(
              children: [
                sizedBoxHT8,
                Consumer<PendingTasksProvider>(
                  builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: height / 16.5,
                          width: width / 5.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text_Widget(
                                    text: "Total Orders",
                                    fontSize: width / 138,
                                    fontweight: FontWeight.w500),
                                sizedBoxWT30,
                                Text_Widget(
                                  text: value.pendingTaskDocCount.toString(),
                                  fontSize: width / 98,
                                  fontweight: FontWeight.w700,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        // Container(
                        //   height: height / 16.5,
                        //   width: width / 5.8,
                        //   decoration: BoxDecoration(
                        //       color: blueF3FF,
                        //       borderRadius: BorderRadius.circular(8)),
                        //   child: Padding(
                        //     padding: const EdgeInsets.all(5),
                        //     child: Row(
                        //       mainAxisAlignment: MainAxisAlignment.start,
                        //       crossAxisAlignment: CrossAxisAlignment.center,
                        //       children: [
                        //         Text_Widget(
                        //             text: "Delivered Orders",
                        //             fontSize: width / 138,
                        //             fontweight: FontWeight.w500),
                        //         sizedBoxWT30,
                        //         Text_Widget(
                        //           text: value.phoneOrders_DeliveredCount.toString(),
                        //           fontSize: width / 98,
                        //           fontweight: FontWeight.w700,
                        //           color: blue3F9D,
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        sizedBoxWT5,
                        Container(
                          height: height / 16.5,
                          width: width / 4.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text_Widget(
                                    text: "Pending",
                                    fontSize: width / 138,
                                    fontweight: FontWeight.w500),
                                sizedBoxWT30,
                                Text_Widget(
                                  text: value.returnProduct_PendingCount
                                      .toString(),
                                  fontSize: width / 98,
                                  fontweight: FontWeight.w700,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Container(
                          height: height / 16.5,
                          width: width / 5.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text_Widget(
                                    text: "Attending",
                                    fontSize: width / 138,
                                    fontweight: FontWeight.w500),
                                sizedBoxWT30,
                                Text_Widget(
                                  text: value.returnProduct_AttentingCount
                                      .toString(),
                                  fontSize: width / 98,
                                  fontweight: FontWeight.w700,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ),
                        // sizedBoxWT5,
                        // Container(
                        //   height: height / 16.5,
                        //   width: width / 5.8,
                        //   decoration: BoxDecoration(
                        //       color: blueF3FF,
                        //       borderRadius: BorderRadius.circular(8)),
                        //   child: Padding(
                        //     padding: const EdgeInsets.all(5),
                        //     child: Row(
                        //       mainAxisAlignment: MainAxisAlignment.start,
                        //       crossAxisAlignment: CrossAxisAlignment.center,
                        //       children: [
                        //         Text_Widget(
                        //             text: "Completed",
                        //             fontSize: width / 138,
                        //             fontweight: FontWeight.w500),
                        //         sizedBoxWT30,
                        //         Text_Widget(
                        //           text: value.returnProduct_CompletedCount.toString(),
                        //           fontSize: width / 98,
                        //           fontweight: FontWeight.w700,
                        //           color: blue3F9D,
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        sizedBoxWT5,
                        InkWell(
                          onTap: () {
                            value.exportActivityReportToExcel(
                                "PHONEORDER", context);
                          },
                          child: Container(
                            height: height / 16.5,
                            width: width / 8.5,
                            decoration: BoxDecoration(
                              color: blue3F9D,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2)),
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 6,
                                    spreadRadius: -0.25,
                                    offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/web/images/excel icon.png",
                                    scale: 4.5),
                                sizedBoxWT5,
                                Text_Widget(
                                    text: "Download",
                                    fontSize: width / 108,
                                    fontweight: wt500,
                                    color: Colors.white),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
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
                        Container(
                          height: height / 1.65,
                          child: Consumer3<
                              PendingTasksProvider,
                              CustomerCareWebMainProvider,
                              ActivityLogsProvider>(
                            builder: (context, val, val2, val3, child) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.vertical,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // Header Row
                                            Container(
                                              decoration: BoxDecoration(
                                                color: tableblue,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              height: 54,
                                              child: Row(
                                                children: [
                                                  SizedBox(
                                                    width: width / 19,
                                                    child: Text(
                                                      "SL.No",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 8,
                                                    child: Text(
                                                      "Region",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9,
                                                    child: Text(
                                                      "Route",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9,
                                                    child: Text(
                                                      "Agent Name",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 7,
                                                    child: Text(
                                                      "Customer type",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Customer Name",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9,
                                                    child: Text(
                                                      "Customer ID",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9,
                                                    child: Text(
                                                      "Mobile Number",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9.5,
                                                    child: Text(
                                                      "Service Day",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9.5,
                                                    child: Text(
                                                      "DSR Bottles",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9,
                                                    child: Text(
                                                      "Building Name",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 8,
                                                    child: Text(
                                                      "Floor Number",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9,
                                                    child: Text(
                                                      "Room Number",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Payment Type",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Urgent Order",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Date Of Order",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Time Of Order",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Customer Message",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Assigned To",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Text(
                                                      "Date Of Return",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 10,
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 56),
                                                      child: Text(
                                                        "Edit",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 9,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          "Delivery Status",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize:
                                                                width / 120,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 8),
                                                        Image.asset(
                                                          "assets/web/images/sort icon.png",
                                                          scale: height / 125,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Consumer<PendingTasksProvider>(
                                              builder: (context, tValue, _) {
                                                if (tValue
                                                    .isLoadingFetchpendingTask) {
                                                  return Container(
                                                    height: height / 2,
                                                    width: width,
                                                    alignment: Alignment.center,
                                                    child: const Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Center(
                                                          child:
                                                              CircularProgressIndicator(
                                                                  color: Colors
                                                                      .blue),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                } else if (tValue
                                                    .pendingTaskList.isEmpty) {
                                                  return Container(
                                                    height: height / 2,
                                                    width: width,
                                                    alignment: Alignment.center,
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          "No records found",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color:
                                                                Colors.black54,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize:
                                                                width / 80,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                } else {
                                                  return SizedBox(
                                                    child: Column(
                                                      children: List.generate(
                                                          tValue.pendingTaskList
                                                              .length, (index) {
                                                        var activity = tValue
                                                                .pendingTaskList[
                                                            index];
                                                        Color colorRow =
                                                            index.isEven
                                                                ? Colors.white
                                                                : whiteF4F4;

                                                        return Container(
                                                          decoration:
                                                              BoxDecoration(
                                                                  color:
                                                                      colorRow),
                                                          child: Row(
                                                            children: [
                                                              Container(
                                                                width:
                                                                    width / 19,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  (activity.sl)
                                                                      .toString(),
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 8,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerRegion,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerRoute,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .agentName,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 7,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerCategory,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerName,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerId,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity.customerPhoneNumber
                                                                          .isNotEmpty
                                                                      ? "${activity.customerPhoneNumber[0]}"
                                                                      : "N/A",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9.5,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .deliveryDay
                                                                      .join(
                                                                          ', '),
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9.5,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerDsrBottles
                                                                      .toString(),
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerBuildingName,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 8,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerFloorNo,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 9,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerRoomNo,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .paymentType,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity.urgentOrder
                                                                      ? "Yes"
                                                                      : "No",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity.date,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity.time,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .customerMessage,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  activity
                                                                      .assignedTo,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),
                                                              // Container(
                                                              //   width: width / 10,
                                                              //   height: height / 15,
                                                              //   alignment: Alignment.centerLeft,
                                                              //   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                              //   child: Text(
                                                              //         () {
                                                              //       if (activity.phoneOrderDeliveryDate == null ||
                                                              //           activity.phoneOrderDeliveryDate.isEmpty) {
                                                              //         return "N/A";
                                                              //       }
                                                              //       try {
                                                              //         final parsedDate =
                                                              //         DateTime.parse(activity.phoneOrderDeliveryDate);
                                                              //         return DateFormat('dd-MM-yyyy').format(parsedDate);
                                                              //       } catch (e) {
                                                              //         print(
                                                              //             'Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                                              //         return "Invalid Date";
                                                              //       }
                                                              //     }(),
                                                              //     style: GoogleFonts.poppins(
                                                              //       color: Colors.black,
                                                              //       fontWeight: FontWeight.w400,
                                                              //       fontSize: width / 140,
                                                              //     ),
                                                              //   ),
                                                              // ),
                                                              Container(
                                                                width:
                                                                    width / 10,
                                                                height:
                                                                    height / 15,
                                                                alignment: Alignment
                                                                    .centerLeft,
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        4),
                                                                child: Text(
                                                                  () {
                                                                    try {
                                                                      if (activity
                                                                              .returnDate !=
                                                                          null) {
                                                                        return DateFormat('dd-MM-yyyy')
                                                                            .format(activity.returnDate!);
                                                                      } else {
                                                                        return "N/A";
                                                                      }
                                                                    } catch (e) {
                                                                      print(
                                                                          'Error formatting returnDate: ${activity.returnDate}, Error: $e');
                                                                      return "Invalid Date";
                                                                    }
                                                                  }(),
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        width /
                                                                            140,
                                                                  ),
                                                                ),
                                                              ),

                                                              activity.phoneOrderDeliveryStatus
                                                                          .toUpperCase() ==
                                                                      "COMPLETED"
                                                                  ? SizedBox(
                                                                      width:
                                                                          width *
                                                                              .1,
                                                                    )
                                                                  : _buildEditCell(
                                                                      activity,
                                                                      width,
                                                                      height,
                                                                      context),
                                                              //  _buildEditCell(activity, width, height, context),
                                                              _buildStatusCell(
                                                                  activity,
                                                                  width,
                                                                  height,
                                                                  context,
                                                                  colorRow),
                                                            ],
                                                          ),
                                                        );
                                                      }),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        PaginationForPendingTaskWidget(
                            callType: "PRODUCT RETURN")
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusCell(ActivityModel activity, double width, double height,
      BuildContext context, Color colorRow) {
    String currentStatus = activity.calledStatus.toUpperCase();
    print("Current status for activity ID ${activity.id}: $currentStatus");
    if (!["PENDING", "ATTENDING"].contains(currentStatus)) {
      currentStatus = "PENDING";
    }
    // if (!["PENDING", "COMPLETED", "ATTENDING"].contains(currentStatus)) {
    //   currentStatus = "PENDING";
    // }
    final List<String> statusOptions = ["PENDING", "ATTENDING"];

    return Center(
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            height: height / 30,
            width: 100,
            decoration: BoxDecoration(color: colorRow),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: currentStatus,
                icon: const Icon(Icons.arrow_drop_down, size: 16),
                iconEnabledColor: Colors.black,
                style: GoogleFonts.poppins(
                  fontSize: width / 145,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                dropdownColor: Colors.white,
                isExpanded: true,
                items:
                    statusOptions.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: value == "PENDING"
                            ? Colors.red.shade100
                            : Colors.green.shade100,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(value, textAlign: TextAlign.center),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null && newValue != currentStatus) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: whiteF4F4,
                        content: SizedBox(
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () => Navigator.pop(context),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 25, vertical: 8),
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
                                    onTap: () async {
                                      final provider =
                                          Provider.of<PendingTasksProvider>(
                                              context,
                                              listen: false);
                                      print(
                                          "Updating status to $newValue for activity ID: ${activity.id}");
                                      await provider.updatePhoneOrderStatus(
                                          activity.id, newValue);
                                      await provider
                                          .fetchAllPendingReturnProductCount();
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Status changed successfully'),
                                          duration: Duration(seconds: 2),
                                          backgroundColor: Colors.green,
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 25, vertical: 8),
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
                  return statusOptions.map<Widget>((String value) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: value == "PENDING"
                            ? Colors.red.shade100
                            : Colors.green.shade100,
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
      ),
    );
  }

  Widget _buildEditCell(ActivityModel activity, double width, double height,
      BuildContext context) {
    final bool isReassign = activity.customerStatus.toUpperCase() == 'REASSIGN' ||
        activity.calledStatus.toUpperCase() == 'REASSIGN' ||
        activity.otherCallStatus.toUpperCase() == 'REASSIGN' ||
        activity.returnStatus.toUpperCase() == 'REASSIGN' ||
        activity.acknowledgmentStatus.toUpperCase() == 'REJECTED';

    return SizedBox(
      width: width / 10,
      height: height / 15,
      child: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider1, child) {
          return InkWell(
            onTap: () async {
              if (activity.phoneOrderDeliveryStatus.toUpperCase() ==
                  "COMPLETED") {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text(
                        "Editing is not allowed for completed orders."),
                    backgroundColor: Colors.redAccent,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
                return; // Exit early
              }

              final custPro =
                  Provider.of<CustomerDetailsProvider>(context, listen: false);
              await custPro.loadInHandProductData(activity.customerId);
              provider1.initializeReturnProduct(
                  activity.customerId, activity.id, activity);

              showDialog(
                context: context,
                builder: (context) {
                  return ReturnProductShowDialog(
                    routeID: activity.assignedRoute,
                    customerId: activity.customerId,
                    docId: activity.id,
                    routeNo: activity.customerRoute,
                    region: activity.customerRegion,
                    isReassign: isReassign,
                  );
                },
              );
            },
            child: Center(
              child: Container(
                width: width / 18,
                height: height / 26,
                decoration: BoxDecoration(
                  color: isReassign ? const Color(0xFFE65100) : Colors.blueAccent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text_Widget(
                    text: isReassign ? "Reassign" : "Edit",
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
}

class CustomerStatusBadge extends StatelessWidget {
  final String status;
  final double width;
  final double height;

  const CustomerStatusBadge({
    super.key,
    required this.status,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isDelivered = status.trim().toLowerCase() == "delivered";

    return Container(
      alignment: Alignment.centerLeft,
      height: height / 15,
      child: Container(
        width: width / 18,
        height: height / 26,
        decoration: BoxDecoration(
          color: isDelivered ? webFC7 : webBC8,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text_Widget(
            text: status,
            fontSize: width / 135,
            color: Colors.black,
            fontweight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
