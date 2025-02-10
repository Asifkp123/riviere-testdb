import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:flutter/cupertino.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../Branch Controller/salesController.dart';

class NewCustomerScreen extends StatelessWidget {
  NewCustomerScreen({super.key});
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Route',
    'Customer',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last week'
  ];
  List<List<String>> allRows = [
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Faris KP',
      '08/12/2024/',
      'Muhammed RC',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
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
                ...columns.map((column) {
                  Widget label = Text(
                    column,
                    style: const TextStyle(
                      color: whiteFFFF,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  );

                  // Check if we need to add the sort icon
                  if ([
                    'Joined Date',
                    'Initial Bottles',
                    'DSR Bottles',
                    'This Week',
                    'Last Week',
                    '2nd Last week'
                  ].contains(column)) {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        label,
                        sizedBoxWT10, // Add spacing between text and icon
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16, // Adjust icon size as needed
                          width: 16,
                        ),
                      ],
                    );
                  }

                  return DataColumn(
                    label: label,
                  );
                }),
              ],
              rows: List.generate(
                rows.length,
                (index) {
                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      ...rows[index].asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text(
                            cell,
                            textAlign: _isAlignedRight(columnIndex, columns)
                                ? TextAlign.end
                                : TextAlign.start,
                            style: const TextStyle(
                              color: black2129,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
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

  bool _isAlignedRight(int columnIndex, List<String> columns) {
    // Define the columns to align to the right
    final alignedColumns = [
      'Initial Bottles',
      'DSR Bottles',
      'This Week',
      'Last Week',
      '2nd Last week'
    ];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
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
            child: Consumer<SalesProvider>(
              builder: (context, salesPro, child) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: width / 4.3,
                            padding: EdgeInsets.all(width / 91.42),
                            decoration: BoxDecoration(
                                color: blueDAEE,
                                borderRadius:
                                    BorderRadius.circular(width / 128)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                sizedBoxWT10,
                                Flexible(
                                  // Added Flexible
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Opening Balance",
                                        fontSize: 14,
                                        color: black1111,
                                        fontweight: FontWeight.w600,
                                      ),
                                      Text_Widget(
                                        text: "2152",
                                        fontSize: 14,
                                        color: black1111,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          sizedBoxWT10,
                          Container(
                            width: width / 4.3,
                            padding: EdgeInsets.all(width / 91.42),
                            decoration: BoxDecoration(
                                color: blueDAEE,
                                borderRadius:
                                    BorderRadius.circular(width / 128)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                sizedBoxWT10,
                                Flexible(
                                  // Added Flexible
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Closing Balance",
                                        fontSize: 14,
                                        color: black1111,
                                        fontweight: FontWeight.w600,
                                      ),
                                      Text_Widget(
                                        text: "2152",
                                        fontSize: 14,
                                        color: black1111,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,

                      Row(
                        children: [
                          Expanded(
                            flex: 14,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 300, // Fixed width for Route 109
                                  child: CustomAutocomplete(
                                    showTitle: false,
                                    title: "",
                                    hintText: "Route 109",
                                    hintTextWeight: FontWeight.w600,
                                    hintTextSize: 16,
                                    hintTextColor: black5454,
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
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                SizedBox(
                                  width: 300, // Fixed width for FromDate
                                  child: InkWell(
                                    onTap: () {
                                      salesPro.selectFromDate(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white,
                                        border: Border.all(color: Colors.grey),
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
                                            // inventoryPro.formattedSelectedToDate,
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: black5454),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                SizedBox(
                                  width: 300, // Fixed width for ToDate
                                  child: InkWell(
                                    onTap: () {
                                      salesPro.selectToDate(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white,
                                        border: Border.all(color: Colors.grey),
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
                                            // inventoryPro.formattedSelectedToDate,
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: black5454),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                Flexible(
                                  flex:
                                      2, // Larger width for Filled 5 Gallon Bottle
                                  fit: FlexFit.tight,
                                  child: CustomAutocomplete(
                                    showTitle: false,
                                    title: "",
                                    hintText: "Filled 5 Gallon Bottle",
                                    hintTextWeight: FontWeight.w600,
                                    hintTextSize: 16,
                                    hintTextColor: black5454,
                                    options: const [
                                      'All',
                                    ],
                                    onSelected: (String selection) {},
                                    borderRadius: 12,
                                    borderColor: grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
