import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/widgets/buildDownloadButton.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/widgets/buildInfoCard.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../Branch Controller/crmController.dart';
import '../widgets/buildPagination.dart';

class TotalRaisedTickets extends StatelessWidget {
  TotalRaisedTickets({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Region',
    'Route',
    'Agent Name',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Mobile Number',
    'Service Day'
  ];
  List<List<String>> allRows = [
    [
      'Dubai',
      '106',
      'Muhammed Faris',
      'Residence Customer',
      'Aflah Shadil',
      '10265',
      '+9712-8765432',
      'Monday'
    ],
    [
      'Abu Dhabi',
      '108',
      'Adil Rahman',
      'Residence Customer',
      'Adil Rahman',
      '10265',
      '+9712-8765432',
      'Tuesday'
    ],
    [
      'Ajman',
      '109',
      'Muhammed Faris',
      'Residence Customer',
      'Muhammed Faris',
      '10265',
      '+9712-8765432',
      'Wenesday'
    ],
    [
      'Ajman',
      '106',
      'Rahman',
      'Residence Customer',
      'Rahman',
      '10265',
      '+9712-8765432',
      'Thursday'
    ],
    [
      'Ajman',
      '104',
      'Muhammed Faris',
      'Residence Customer',
      'Muhammed',
      '10265',
      '+9712-8765432',
      'Friday'
    ],
    [
      'Ajman',
      '102',
      'Muhammed Faris',
      'Residence Customer',
      'Muhammed Faris',
      '10265',
      '+9712-8765432',
      'Saturday'
    ],
    [
      'Ajman',
      '109',
      'Muhammed Faris',
      'Residence Customer',
      'Muhammed Faris',
      '10265',
      '+9712-8765432',
      'Sunday'
    ],
    [
      'Ajman',
      '109',
      'Muhammed Faris',
      'Residence Customer',
      'Muhammed Faris',
      '10265',
      '+9712-8765432',
      'Sunday'
    ],
    [
      'Ajman',
      '109',
      'Muhammed Faris',
      'Residence Customer',
      'Muhammed Faris',
      '10265',
      '+9712-8765432',
      'Sunday'
    ],
  ];
  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;

    // Filter out the "Total" row from the rows data permanently
    final filteredRows = rows.where((row) => row[0] != 'Total').toList();

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF0FA),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                const DataColumn(
                  label: Text(
                    'SL.No',
                    style: TextStyle(
                        color: black2129,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                ...columns.map((column) {
                  return DataColumn(
                    label: Text(
                      column,
                      style: const TextStyle(
                          color: black2129,
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                  );
                }),
              ],
              rows: List.generate(
                filteredRows.length,
                (index) {
                  // Normal rows with SL number
                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      DataCell(Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Color(0xFF545454),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      )),
                      ...filteredRows[index].asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text(
                            cell,
                            textAlign: columnIndex == 3 || columnIndex == 4
                                ? TextAlign
                                    .end // Aligning columns for 'Loaded' and 'UnLoaded'
                                : TextAlign.start, // Default alignment
                            style: const TextStyle(
                              color: black2129,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<InventoryControllers>(
              builder: (context, inventoryPro, child) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 80,
                        padding:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                          border: Border.all(color: whiteEBEB),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  0, 4), // Changes position of shadow
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            InkWell(
                                onTap: () {
                                  provider.backToPreviousScreen();
                                },
                                child: Image.asset(
                                  "assets/icons/navigate.png",
                                )),
                            Text_Widget(
                              text: "Tickets Raised",
                              fontSize: 18,
                              fontweight: FontWeight.w500,
                            )
                          ],
                        ),
                      ),

                      sizedBoxHT20,

                      Consumer<CRMController>(
                        builder: (context, crmPro, child) {
                          return Row(
                            children: [
                              Expanded(
                                flex: 14,
                                child: Row(
                                  children: [
                                    // From Date Picker
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectFromDate(context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "From Date",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: black1111,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),

                                    // To Date Picker
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectToDate(context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "To Date",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: black1111,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(width: 16.0),
                                    //select week
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectWeek(context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "Select Week",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: black1111,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),

                                    //select month
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectMonth(context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "Select Month",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: black1111,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // SizedBox(width: 16.0),
                                    // Expanded(
                                    //   child: Container(
                                    //     height: 50,
                                    //     width: 200,
                                    //     decoration: BoxDecoration(
                                    //       borderRadius: BorderRadius.circular(20),
                                    //       color: whiteFFFF,
                                    //       border: Border.all(color: grey),
                                    //       boxShadow: [
                                    //         BoxShadow(
                                    //           color: Colors.grey.withOpacity(0.1),
                                    //           spreadRadius: 1,
                                    //           blurRadius: 2,
                                    //           offset: const Offset(0, 4),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //     child: DropDownButton_Widget(
                                    //       items: ['Dubai', 'Ajman', 'Abu Dubai',],
                                    //       label: 'Select Region',
                                    //       fontSize: 12,
                                    //       fontWeight: wt400,
                                    //       textColor: black1111,
                                    //     ),
                                    //   ),
                                    // ),
                                    // SizedBox(width: 16.0),
                                    SizedBox(width: 150),

                                    Expanded(
                                      child: Container(
                                        height: 50,
                                        width: 200,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: whiteFFFF,
                                          border: Border.all(color: grey),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: DropDownButton_Widget(
                                          items: ['106', '108', '109'],
                                          label: 'Select Route',
                                          fontSize: 12,
                                          fontWeight: wt400,
                                          textColor: black1111,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),
                                    // DropDownButton Widget

                                    Expanded(
                                      child: Container(
                                        height: 50,
                                        width: 200,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: whiteFFFF,
                                          border: Border.all(color: grey),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: DropDownButton_Widget(
                                          items: [
                                            'Category1',
                                            'Category2',
                                            'Category3',
                                            'Category4'
                                          ],
                                          label: 'Select Category',
                                          fontSize: 12,
                                          fontWeight: wt400,
                                          textColor: black1111,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),

                                    // Search Button
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 50),
                                      decoration: BoxDecoration(
                                        color: blue3F9D,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.search,
                                            color: whiteFFFF,
                                          ),
                                          SizedBox(width: 5),
                                          Text_Widget(
                                            text: 'Search',
                                            fontSize: 15,
                                            fontweight: FontWeight.w500,
                                            color: whiteF4F4,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      sizedBoxHT25,
                      Container(
                        width: 550, // Fixed width to make the container smaller
                        height: 50,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: grey),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  0, 4), // Changes position of shadow
                            ),
                          ],
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            prefixIcon:
                                Icon(Icons.search, color: grey9B9B, size: 20),
                            hintText: "Search Customer Name,Id",
                            hintStyle: TextStyle(color: grey9B9B, fontSize: 16),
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
                      sizedBoxHT25,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          buildInfoCard(
                              title: "Total Tickets Raised", subtitle: "60"),
                          sizedBoxWT10,
                          buildInfoCard(
                              title: "Resolved Balance", subtitle: "40"),
                          sizedBoxWT10,
                          buildInfoCard(title: "Pending", subtitle: "20"),
                          sizedBoxWT10,
                          buildDownloadButton()
                        ],
                      ),

                      sizedBoxHT10,

                      // Data Table
                      _buildDataTable(allColumns, allRows, context),

                      // Pagination
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: buildPagination(),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
