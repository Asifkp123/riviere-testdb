import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../widgets/widget_for_customer_care_manager.dart';

class PhoneOrdersForCustomerCareManager extends StatelessWidget {
  const PhoneOrdersForCustomerCareManager({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: basePadding, vertical: basePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHT10,
            Container(
              height: screenHeight * 0.08,
              padding: EdgeInsets.symmetric(
                horizontal: basePadding,
                vertical: basePadding,
              ),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular((screenWidth / 1920) * 30),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: basePadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        back(context);
                      },
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: baseIconSize,
                      ),
                    ),
                    SizedBox(width: basePadding),
                    Expanded(
                      child: Text_Widget(
                        text: "Phone Orders",
                        fontSize: baseFontSize * 1.2,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT20,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Search Container
                Flexible(
                  flex: 5,
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: grey9B9B),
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
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search,
                            color: grey9B9B, size: baseIconSize),
                        hintText: "Search Customer Name , Id",
                        hintStyle:
                            TextStyle(color: grey9B9B, fontSize: baseFontSize),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 0, horizontal: 16),
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
                sizedBoxWT5,

                // Date Fields
                Flexible(
                  flex: 3,
                  child:
                      Consumer<MainProvider>(builder: (context, value, child) {
                    return InkWell(
                      onTap: () {
                        value.selectCusFromDate(context);
                      },
                      child: Container(
                        height: 41,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: whiteFFFF,
                          border: Border.all(color: grey9B9B),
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_month_outlined,
                                size: baseIconSize, color: grey5454),
                            sizedBoxWT5,
                            Flexible(
                              child: Consumer<MainProvider>(
                                  builder: (context, value, child) {
                                return Text(
                                  value.formattedCusFromDate,
                                  style: TextStyle(
                                      fontSize: baseFontSize, color: grey5454),
                                  overflow: TextOverflow.ellipsis,
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                sizedBoxWT5,

                // Follow Up Date
                Flexible(
                  flex: 3,
                  child: Consumer<MainProvider>(builder: (context, val, child) {
                    return InkWell(
                      onTap: () {
                        val.selectCusToDate(context);
                      },
                      child: Container(
                        height: 41,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: whiteFFFF,
                          border: Border.all(color: grey9B9B),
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_month_outlined,
                                size: baseIconSize, color: grey5454),
                            sizedBoxWT5,
                            Flexible(
                              child: Text(
                                val.formattedCusToDate,
                                style: TextStyle(
                                    fontSize: baseFontSize, color: grey5454),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                sizedBoxWT5,
                Flexible(
                  flex: 3,
                  child:
                      Consumer<MainProvider>(builder: (context, value, child) {
                    return InkWell(
                      onTap: () {
                        value.selectCusWeekDate(context);
                      },
                      child: Container(
                        height: 41,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: whiteFFFF,
                          border: Border.all(color: grey9B9B),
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_month_outlined,
                                size: baseIconSize, color: grey5454),
                            sizedBoxWT5,
                            Flexible(
                              child: Consumer<MainProvider>(
                                  builder: (context, value, child) {
                                return Text(
                                  value.formattedCusWeek,
                                  style: TextStyle(
                                      fontSize: baseFontSize, color: grey5454),
                                  overflow: TextOverflow.ellipsis,
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                sizedBoxWT5,
                Flexible(
                  flex: 3,
                  child:
                      Consumer<MainProvider>(builder: (context, value, child) {
                    return InkWell(
                      onTap: () {
                        value.selectCusMonthDate(context);
                      },
                      child: Container(
                        height: 41,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: whiteFFFF,
                          border: Border.all(color: grey9B9B),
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_month_outlined,
                                size: baseIconSize, color: grey5454),
                            sizedBoxWT5,
                            Flexible(
                              child: Consumer<MainProvider>(
                                  builder: (context, value, child) {
                                return Text(
                                  value.formattedCusMonth,
                                  style: TextStyle(
                                      fontSize: baseFontSize, color: grey5454),
                                  overflow: TextOverflow.ellipsis,
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                sizedBoxWT5,
                // Dropdowns
                Consumer<MainProvider>(builder: (context, value1, child) {
                  return Flexible(
                    flex: 2,
                    child: buildDropdownField(
                      'Select Region',
                      ['Region 1', 'Region 2', 'Region 3'],
                      value1.selectedRegionNotifier,
                      (value) {},
                      double.infinity,
                      41,
                      baseFontSize,
                      baseIconSize,
                    ),
                  );
                }),
                sizedBoxWT5,

                Consumer<MainProvider>(builder: (context, value2, child) {
                  return Flexible(
                    flex: 2,
                    child: buildDropdownField(
                      'Select Route',
                      ['Route 1', 'Route 2', 'Route 3'],
                      value2.selectedRouteNotifier,
                      (value) {},
                      double.infinity,
                      41,
                      baseFontSize,
                      baseIconSize,
                    ),
                  );
                }),
                sizedBoxWT5,
                Consumer<MainProvider>(builder: (context, value2, child) {
                  return Flexible(
                    flex: 2,
                    child: buildDropdownField(
                      'Select Product',
                      ['Product 1', 'Product 2', 'Product 3'],
                      value2.selectedProductNotifier,
                      (value) {},
                      double.infinity,
                      41,
                      baseFontSize,
                      baseIconSize,
                    ),
                  );
                }),
                sizedBoxWT5,

                // Search Button
                Container(
                  height: 41,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(28),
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search, color: whiteFFFF, size: baseIconSize),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Search",
                        fontSize: baseFontSize,
                        fontweight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT5,

                // Replay Button
                Consumer<MainProvider>(builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.rePlayPhone();
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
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
                      child: Icon(Icons.replay,
                          color: whiteFFFF, size: baseIconSize),
                    ),
                  );
                }),
              ],
            ),
            sizedBoxHT20,
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    "Total Orders",
                    "200",
                    blueF3FF,
                    screenWidth,
                    baseFontSize,
                  ),
                ),
                SizedBox(width: basePadding),
                Expanded(
                  child: _buildSummaryCard(
                    "Delivered Orders",
                    "100",
                    blueF3FF,
                    screenWidth,
                    baseFontSize,
                  ),
                ),
                SizedBox(width: basePadding),
                Expanded(
                  child: _buildSummaryCard(
                    "Pending Orders",
                    "80",
                    blueF3FF,
                    screenWidth,
                    baseFontSize,
                  ),
                ),
                SizedBox(width: basePadding),
                Expanded(
                  child: _buildSummaryCard(
                    "Cancelled Orders ",
                    "20",
                    blueF3FF,
                    screenWidth,
                    baseFontSize,
                  ),
                ),
                SizedBox(width: basePadding),
                Expanded(
                  child: Container(
                    height: 60,
                    width: 200,
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/web/icons/downloadicon.png", scale: 4),
                        sizedBoxWT5,
                        Text_Widget(
                          text: 'Download',
                          fontSize: baseFontSize,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: basePadding * 2),
            Flexible(
              fit: FlexFit.tight,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal, // Enable horizontal scrolling
                child: Consumer<MainProvider>(
                  builder: (context, val, _) {
                    final headings = [
                      "SL.No",
                      "Region",
                      "Route",
                      "Agent Name",
                      "Customer Type",
                      "Customer Name",
                      "Customer ID",
                      "Mobile Number",
                      "Service Day",
                      "DSR Bottles",
                      "Building Name",
                      "Floor Number",
                      "Room Number",
                      "5 Gallon Bottle",
                      "Dispenser",
                      "Hot&Cool Dispenser",
                      "Manual Pump",
                      "Manual Rak",
                      "Other",
                      "Payment Type",
                      "Urgent Order",
                      "Date of Order",
                      "Time of Order",
                      "Customer Message",
                      "Assigned To",
                      "Date of Delivery",
                      "Edit",
                      "Delivery Status",
                      "Call"
                    ];

                    final rowData = [
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Delivered",
                        "Call"
                      ],
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Cancelled",
                        "Call"
                      ],
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Pending",
                        "Call"
                      ],
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Delivered",
                        "Call"
                      ],
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Delivered",
                        "Call"
                      ],
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Delivered",
                        "Call"
                      ],
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Delivered",
                        "Call"
                      ],
                      [
                        "1",
                        "Dubai",
                        "106",
                        "Farhan",
                        "Residence Customer",
                        "Aflah Shadil",
                        "10265",
                        "+971 2-8765432",
                        "Monday",
                        "2",
                        "Shadhiya STC",
                        "12",
                        "56",
                        "1",
                        "1",
                        "------------",
                        "----------",
                        "-----------",
                        "------------",
                        "Cash",
                        "Urgent Order",
                        "12/11/2024",
                        "10.10 AM",
                        "----------",
                        "Sales Manager",
                        "15/11/2024",
                        "Edit",
                        "Delivered",
                        "Call"
                      ],
                    ];

                    final List<TableRow> dataRows = [];
                    for (int index = 0; index < rowData.length; index++) {
                      dataRows.add(
                        _buildTableRow(
                          rowData[index],
                          isHeading: false,
                          isOddRow: index % 2 == 1,
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Table(
                        border: const TableBorder.symmetric(
                          inside:
                              BorderSide(color: Colors.transparent, width: 1),
                        ),
                        columnWidths: {
                          for (int i = 0; i < headings.length; i++)
                            i: const FixedColumnWidth(150),
                        },
                        children: [
                          _buildTableRow(headings, isHeading: true),
                          ...dataRows, // Data rows
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Consumer<MainProvider>(builder: (context, val, child) {
              return Container(
                // height: height / 12,
                // padding: EdgeInsets.only(left: height / 97),
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        val.previousPage();
                      },
                      child: Icon(
                        Icons.arrow_back_ios_rounded,
                        size: 15,
                      ),
                    ),
                    SizedBox(width: 20),
                    Row(
                      children: [
                        if (val.currentPage > 1)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              '1',
                              style: TextStyle(
                                fontWeight: 1 == val.currentPage
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: 1 == val.currentPage
                                    ? Color(0xffEE2724)
                                    : Colors.black,
                              ),
                            ),
                          ),
                        if (val.currentPage > 2)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              '2',
                              style: TextStyle(
                                fontWeight: 2 == val.currentPage
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: 2 == val.currentPage
                                    ? Color(0xffEE2724)
                                    : Colors.black,
                              ),
                            ),
                          ),

                        if (val.currentPage > 3 && val.totalPages > 5)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text("..."),
                          ),

                        // This condition ensures we only show the previous pages relevant to the current page
                        if (val.currentPage > 3)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              (val.currentPage - 2).toString(),
                              style: TextStyle(
                                fontWeight:
                                    (val.currentPage - 2) == val.currentPage
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                color: (val.currentPage - 2) == val.currentPage
                                    ? Color(0xffEE2724)
                                    : Colors.black,
                              ),
                            ),
                          ),
                        if (val.currentPage > 2)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              (val.currentPage - 1).toString(),
                              style: TextStyle(
                                fontWeight:
                                    (val.currentPage - 1) == val.currentPage
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                color: (val.currentPage - 1) == val.currentPage
                                    ? Color(0xffEE2724)
                                    : Colors.black,
                              ),
                            ),
                          ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            val.currentPage.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xffEE2724),
                            ),
                          ),
                        ),

                        // Make sure to check totalPages to prevent index out of bounds
                        if (val.currentPage < val.totalPages)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              (val.currentPage + 1).toString(),
                              style: TextStyle(
                                fontWeight:
                                    (val.currentPage + 1) == val.currentPage
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                color: (val.currentPage + 1) == val.currentPage
                                    ? Color(0xffEE2724)
                                    : Colors.black,
                              ),
                            ),
                          ),

                        if (val.currentPage < val.totalPages - 1)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              (val.currentPage + 2).toString(),
                              style: TextStyle(
                                fontWeight:
                                    (val.currentPage + 2) == val.currentPage
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                color: (val.currentPage + 2) == val.currentPage
                                    ? Color(0xffEE2724)
                                    : Colors.black,
                              ),
                            ),
                          ),

                        if (val.currentPage < val.totalPages - 3)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text("..."),
                          ),
                        if (val.totalPages > 5)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              val.totalPages.toString(),
                              style: TextStyle(
                                fontWeight: val.currentPage == val.totalPages
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: val.currentPage == val.totalPages
                                    ? Color(0xffEE2724)
                                    : Colors.black,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(width: 20),
                    InkWell(
                      onTap: () {
                        val.nextPage();
                      },
                      child: Icon(
                        Icons.arrow_forward_ios_outlined,
                        size: 15,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String number,
    Color color,
    double screenWidth,
    double fontSize,
  ) {
    return Container(
      width: screenWidth * 0.2,
      padding: EdgeInsets.all(screenWidth / 100),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: fontSize, color: grey5454, fontWeight: wt400),
          ),
          const SizedBox(height: 5),
          Text(
            number,
            style: TextStyle(
              fontSize: fontSize * 1.6,
              color: blue3F9D,
              fontWeight: wt700,
            ),
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow(
    List<String> cells, {
    required bool isHeading,
    bool isOddRow = false,
  }) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        Widget content;

        if (!isHeading) {
          if (cell == "Delivery Status") {
            content = Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/web/icons/filtericon.png',
                  color: Colors.red,
                ),
                const SizedBox(width: 8),
                Text(
                  cell,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: black1111,
                  ),
                ),
              ],
            );
          } else if (cell == "Pending") {
            content = Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: blueECFF,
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
          } else if (cell == "Delivered") {
            content = Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: greenFFC7,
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
          } else if (cell == "Cancelled") {
            content = Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: redCBC8,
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
          } else if (cell == "Edit") {
            content = Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                cell,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: whiteFFFF,
                ),
              ),
            );
          } else if (cell == "Call") {
            content = GestureDetector(
              onTap: () {
                // Handle Call action
              },
              child: Container(
                alignment: Alignment.center,
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "Call",
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: whiteFFFF,
                  ),
                ),
              ),
            );
          } else {
            content = Text(
              cell,
              textAlign: TextAlign.center,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            );
          }
        } else {
          content = Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: wt600,
              fontSize: font12,
              color: black1111,
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }
}
