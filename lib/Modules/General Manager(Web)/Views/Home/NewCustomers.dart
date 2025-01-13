import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Sales/New Customer/RegionWidget.dart';

class NewCustomersGM extends StatelessWidget {
  NewCustomersGM({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Routs',
    'Customer Name',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles'
  ];
  List<List<String>> allRows = [
    ['109', 'Muhammed AI Waris', '08/12/2024', 'Rahman KP', '2', '2'],
    [
      '109',
      'Faris KP',
      '08/12/2024',
      'Muhammed RC',
      '2',
      '2',
    ],
    [
      '108',
      'Rahman TH',
      '08/12/2024',
      'Mustafa',
      '2',
      '2',
    ],
    [
      '108',
      'Mustafa',
      '08/12/2024',
      'Faris',
      '2',
      '2',
    ],
    [
      '106',
      'Muhammed',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '122',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '125',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '152',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '125',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '120',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
    ],
    [
      'Total',
      '',
      '',
      '',
      '',
      '2',
      '2',
    ],
  ];

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;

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
                headingRowColor: MaterialStateProperty.all(blue8ED0),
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
                    'SL',
                    style: TextStyle(
                        color: whiteFFFF,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                ...columns.map((column) {
                  Widget label;
                  // Add the icon for specific columns
                  if (column == 'Joined Date' ||
                      column == 'Initial Bottles' ||
                      column == 'DSR Bottles') {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          column,
                          style: const TextStyle(
                              color: whiteFFFF,
                              fontSize: 16,
                              fontWeight: FontWeight.w500),
                        ),
                        sizedBoxWT10, // Add spacing between text and icon
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16, // Adjust icon size as needed
                          width: 16,
                        ),
                      ],
                    );
                  } else {
                    label = Text(
                      column,
                      style: const TextStyle(
                          color: whiteFFFF,
                          fontSize: 16,
                          fontWeight: FontWeight.w500),
                    );
                  }

                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                rows.length,
                    (index) {
                  // Check if the first cell is "Total"
                  if (rows[index][0] == 'Total') {
                    return DataRow(
                      color: MaterialStateProperty.all(
                        index.isEven ? Colors.white : whiteF5F5,
                      ),
                      cells: [
                        DataCell(Text(
                          'Total',
                          style: const TextStyle(
                            color: Color(0xFF545454),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                        ...rows[index]
                            .sublist(
                            1) // Skip the first cell as "Total" is handled separately
                            .map((cell) => DataCell(Text(
                          cell,
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        ))),
                      ],
                    );
                  }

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
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      )),
                      ...rows[index].map((cell) => DataCell(Text(
                        cell,
                        style: const TextStyle(
                            color: Color(0xFF545454),
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ))),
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

  Widget _buildPagination() {
    return Container(
      decoration: const BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x1F000000),
            offset: Offset(0, -1),
            blurRadius: 16.6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
            color: Colors.grey,
          ),
          for (int i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          TextButton(
            onPressed: () {},
            child: const Text('35', style: TextStyle(color: Colors.grey)),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {},
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);

    final homeProvider = Provider.of<AdminControllerTwo>(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 17),
            child: Container(
              height: 60,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                  color: Colors
                      .transparent, // Changed transparent to Colors.transparent
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.34))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousScreen();
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                              color: CupertinoColors.inactiveGray
                                  .withOpacity(0.34)),
                          shape: BoxShape.circle),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: 16,
                      ),
                    ),
                  ),
                  sizedBoxWT15,
                  Expanded(
                    flex: 3,
                    child: Text_Widget(
                      text: "New Customers",
                      fontSize: 18,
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
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(child: RegionSelectionForNewCustomerGM("All", 0)),
              Expanded(child:RegionSelectionForNewCustomerGM("Dubai", 1)),
              Expanded(child: RegionSelectionForNewCustomerGM("Abu Dhabi", 2)),
              Expanded(child: RegionSelectionForNewCustomerGM("Al Ain", 3)),
              Expanded(child: RegionSelectionForNewCustomerGM("Sharjah", 4)),
              Expanded(child: RegionSelectionForNewCustomerGM("Ajman", 5)),
            ],
          ),
          Expanded(
            child: Padding(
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
                  child: Consumer<AdminWebController>(
                    builder: (context, filterProvider, child) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          sizedBoxHT10,

                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 14,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          onTap: () {
                                            homeProvider
                                                .selectFromDate(context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(12),
                                              color: Colors
                                                  .white, // Replace with your actual color
                                              border: Border.all(
                                                  color: Colors
                                                      .grey), // Replace with your actual color
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  homeProvider
                                                      .formattedSelectedFromDate,
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                  ),
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 16.0),
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          onTap: () {
                                            homeProvider.selectToDate(context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(12),
                                              color: Colors
                                                  .white, // Replace with your actual color
                                              border: Border.all(
                                                  color: Colors
                                                      .grey), // Replace with your actual color
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  homeProvider
                                                      .formattedSelectedToDate,
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                  ),
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 16.0),
                                      Expanded(
                                          flex: 1,
                                          child: CustomAutocomplete(
                                            showTitle: false,
                                            title: "",
                                            hintText: "Route 109",
                                            options: const [
                                              '101',
                                              '102',
                                              '103',
                                              '104',
                                              '105',
                                              '106',
                                              '109',
                                            ],
                                            onSelected: (String selection) {},
                                            borderRadius: 12,
                                            borderColor: grey,
                                          )),
                                      SizedBox(width: 16.0),
                                      Expanded(
                                          flex: 1,
                                          child: CustomAutocomplete(
                                            showTitle: false,
                                            title: "",
                                            hintText: "Sales Excecutive",
                                            options: const [
                                              'All',
                                            ],
                                            onSelected: (String selection) {},
                                            borderRadius: 12,
                                            borderColor: grey,
                                          )),
                                      // Expanded(
                                      //     flex: 1,
                                      //
                                      //     child: DropdownButtonExample(
                                      //
                                      //       options: [
                                      //         '',
                                      //         'All',
                                      //       ],
                                      //       initialValue: 'Sales Excecutive',
                                      //
                                      //     ),
                                      // ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 10.0),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 100),
                                  decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.search,
                                        color: whiteFFFF,
                                      ),
                                      sizedBoxWT5,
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

                          sizedBoxHT10,

                          // Data Table
                          _buildDataTable(allColumns, allRows, context),

                          // Pagination
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: _buildPagination(),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
