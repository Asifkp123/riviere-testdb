import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryControllers.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class InventallGen extends StatelessWidget {
  InventallGen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Date',
    'Time',
    'Particular',
    'Inventory In',
    'Inventory Out',
    'Balance'
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '12:30 PM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '11:24 AM', 'Production Unit DXB', '', '50', '753'],
    ['30/09/2024', '12:50 PM', 'Production Unit AUH', '', '40', '652'],
    ['30/09/2024', '8:00 PM', 'Route -121', '200', '', '2420'],
    ['30/09/2024', '8:00 PM', 'Scrap', '', '50', '753'],
    ['30/09/2024', '8:00 PM', 'Scrap', '', '40', '652'],
    ['30/09/2024', '8:00 PM', 'Route -121', '', '200', '2320'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '12:30 PM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '11:24 AM', 'Production Unit DXB', '', '50', '753'],
    ['30/09/2024', '12:50 PM', 'Production Unit AUH', '', '40', '652'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '12:30 PM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '11:24 AM', 'Production Unit DXB', '', '50', '753'],
    ['30/09/2024', '12:50 PM', 'Production Unit AUH', '', '40', '652'],
    [
      'Total',
      '',
      '',
      '',
      '400',
      '400',
      '652',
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
                dataTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600, // Apply w600 globally
                ),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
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
                        color: black2129,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                ...columns.map((column) {
                  return DataColumn(
                    label: Text(
                      column,
                      style: const TextStyle(
                          color: black2129,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                  );
                }),
              ],
              rows: List.generate(
                rows.length,
                (index) {
                  // Check if the first cell is "Total"
                  if (rows[index][0] == 'Total') {
                    return DataRow(
                      color: MaterialStateProperty.all(
                        const Color(0xffEBEBEB), // Fixed color for "Total" row
                      ),
                      cells: [
                        DataCell(Text(
                          'Total',
                          style: const TextStyle(
                            color: black2129,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                        ...rows[index].sublist(1).asMap().entries.map((entry) {
                          final cell = entry.value;
                          final columnIndex = entry.key + 1;
                          return DataCell(
                            Text(
                              cell,
                              textAlign: _isAlignedRight(columnIndex, columns)
                                  ? TextAlign.end
                                  : TextAlign.start,
                              style: const TextStyle(
                                color: black2129,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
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
                          fontWeight: FontWeight.w600,
                        ),
                      )),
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
                                fontWeight: FontWeight.w600),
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
    final alignedColumns = ['Loaded', 'UnLoaded', 'Balance'];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
  }

  // Widget _buildDataTable(
  //     List<String> columns, List<List<String>> rows, BuildContext context) {
  //   final double tableWidth = MediaQuery.of(context).size.width - 32;
  //
  //   return SizedBox(
  //     width: double.infinity,
  //     child: SingleChildScrollView(
  //       scrollDirection: Axis.horizontal,
  //       child: ConstrainedBox(
  //         constraints: BoxConstraints(minWidth: tableWidth),
  //         child: Theme(
  //           data: Theme.of(context).copyWith(
  //             dataTableTheme: DataTableThemeData(
  //               headingTextStyle: const TextStyle(
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.w500,
  //                 color: Colors.white,
  //               ),
  //               dataTextStyle: const TextStyle(fontSize: 14),
  //               horizontalMargin: 12,
  //               columnSpacing: 20,
  //               dividerThickness: 0.5,
  //               headingRowColor: MaterialStateProperty.all(blue8ED0),
  //             ),
  //           ),
  //           child: DataTable(
  //             border: TableBorder.all(
  //               color: Colors.white,
  //               width: 1.5,
  //             ),
  //             decoration: const BoxDecoration(
  //               color: Colors.white,
  //             ),
  //             columns: [
  //               const DataColumn(
  //                 label: Text(
  //                   'SL',
  //                   style: TextStyle(
  //                       color: whiteFFFF,
  //                       fontSize: 16,
  //                       fontWeight: FontWeight.w500),
  //                 ),
  //               ),
  //               ...columns.map((column) {
  //                 return DataColumn(
  //                   label: Text(
  //                     column,
  //                     style: const TextStyle(
  //                         color: whiteFFFF,
  //                         fontSize: 16,
  //                         fontWeight: FontWeight.w500),
  //                   ),
  //                 );
  //               }),
  //             ],
  //             rows: List.generate(
  //               rows.length,
  //                   (index) {
  //                 // Check if the first cell is "Total"
  //                 if (rows[index][0] == 'Total') {
  //                   return DataRow(
  //                     color: MaterialStateProperty.all(
  //                       index.isEven ? Colors.white : whiteF5F5,
  //                     ),
  //                     cells: [
  //                       DataCell(Text(
  //                         'Total',
  //                         style: const TextStyle(
  //                           color: Color(0xFF545454),
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w600,
  //                         ),
  //                       )),
  //                       ...rows[index]
  //                           .sublist(1) // Skip the first cell as "Total" is handled separately
  //                           .map((cell) => DataCell(Text(
  //                         cell,
  //                         style: const TextStyle(
  //                             color: black2129,
  //                             fontSize: 14,
  //                             fontWeight: FontWeight.w600,
  //                         ),
  //                       ))),
  //                     ],
  //                   );
  //                 }
  //
  //                 // Normal rows with SL number
  //                 return DataRow(
  //                   color: MaterialStateProperty.all(
  //                     index.isEven ? Colors.white : whiteF5F5,
  //                   ),
  //                   cells: [
  //                     DataCell(Text(
  //                       '${index + 1}',
  //                       style: const TextStyle(
  //                           color: Color(0xFF545454),
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w600),
  //                     )),
  //                     ...rows[index].map((cell) => DataCell(Text(
  //                       cell,
  //                       style: const TextStyle(
  //                           color: Color(0xFF545454),
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w600),
  //                     ))),
  //                   ],
  //                 );
  //               },
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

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
            child: Consumer<GeneralProvider>(
              builder: (context, genPro, child) {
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
                                      // genPro.selectFromDate(context);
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
                                            style: TextStyle(fontSize: 15),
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
                                      // genPro.selectToDate(context);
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
                                            style: TextStyle(fontSize: 15),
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
