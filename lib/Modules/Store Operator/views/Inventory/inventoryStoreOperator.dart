import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class InventoryStoreOperator extends StatelessWidget {
  InventoryStoreOperator({super.key});

  List<String> generateRoutes() {
    // Generate the list of routes
    List<String> routes = List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );

    // Set the first element to "All"
    routes[0] = 'All';

    return routes;
  }

  List<String> allColumns = [
    'Date',
    'Time',
    'Route',
    'Loaded',
    'Unloaded',
    // 'Balance'
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '08:00 AM', 'Route-121', '200', ''],
    ['30/09/2024', '08:05 AM', 'Route-121', '', ''],
    ['30/09/2024', '08:10 AM', 'Route-122', '180', ''],
    ['30/09/2024', '08:15 AM', 'Route-122', '', ''],
    ['30/09/2024', '08:20 AM', 'Route-123', '150', ''],
    ['30/09/2024', '08:25 AM', 'Route-123', '', ''],
    ['30/09/2024', '08:30 AM', 'Route-124', '180', ''],
    ['30/09/2024', '08:35 AM', 'Route-124', '', ''],
    ['30/09/2024', '08:40 AM', 'Route-125', '210', ''],
    ['30/09/2024', '08:45 AM', 'Route-125', '', ''],
    ['Total', '', '', '920', '0'],
  ];

  List<DataRow> buildDataRows(List<List<String>> rowData, int columnCount) {
    return rowData.asMap().map((index, row) {
      // Truncate the row if it exceeds the expected column count
      if (row.length > columnCount - 1) {
        row = row.sublist(0, columnCount - 1);
      }

      // Pad the row if it's shorter than the expected column count
      while (row.length < columnCount - 1) {
        row.add(""); // Add empty strings to match the column count
      }

      // Determine if the current row is a footer row
      bool isFooterRow = row[0] == 'Total'; // Adjust condition as needed

      // Add serial number or blank space at the start of the row
      if (isFooterRow) {
        row.insert(0, ""); // Blank space for footer row
      } else {
        row.insert(0, (index + 1).toString()); // Serial number for other rows
      }

      // Ensure row length matches column count
      assert(row.length == columnCount,
      'Row length (${row.length}) does not match the expected column count ($columnCount) for row index $index. Row: $row');

      return MapEntry(
        index,
        DataRow(
          color: MaterialStateProperty.resolveWith(
                (states) => isFooterRow ? whiteE6E6 : whiteFFFF,
          ),
          cells: row.map((cellData) {
            return DataCell(
              Text_Widget(
                text: cellData,
                fontSize: font14,
                color: isFooterRow ? black2129 : black2129,
              ),
            );
          }).toList(),
        ),
      );
    }).values.toList();
  }


  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    return [
      DataColumn(
          label: Text_Widget(text: "SL", fontSize: 16,fontweight: FontWeight.w500,color: whiteFFFF,)
      ),
      ...columnLabels.map((label) {
        return
          DataColumn(
            label: Text_Widget(
              text: label,
              fontSize: font16,
              fontweight: wt500,
              color: whiteFFFF,
            ),
          );
      }).toList(),
    ];

  }

  Widget _buildCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        color: blueEDFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(text: title, fontSize: font10, fontweight: wt500),
          Text_Widget(text: value, fontSize: font14, fontweight: wt500),
        ],
      ),
    );
  }

  Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
    int columnCount = columns.length + 1;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows,columnCount),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildDateField('From Date', true, context),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: _buildDateField('To Date', false, context),
                  ),
                ],
              ),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10)),
                      child: DropDownButton_Widget(
                        label: 'Filled 5 Gallon Bottle',
                        textColor: black1111,
                        fontSize: font14,
                        fontWeight: FontWeight.w500,
                        items: const [
                          'Filled Five Gallon',
                          '220 ml x 1 Carton',
                          '330 ml x 24 Pcs',
                          '500 ml x 24 Pcs',
                          '1.5 Ltr x 12 Pcs',
                          'Hot & Cool Dispenser',
                          'Bottle Rak',
                          'Mini Water Dispenser',
                          'Manual Pump',
                          'Tissue 1x5 150 Double Ply'
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(8)),
                      child: Autocomplete<String>(
                        optionsBuilder: (TextEditingValue textEditingValue) {
                          return generateRoutes()
                              .where((String route) => route
                              .toLowerCase()
                              .contains(
                              textEditingValue.text.toLowerCase()))
                              .toList();
                        },
                        displayStringForOption: (String option) => option,
                        fieldViewBuilder: (BuildContext context,
                            TextEditingController fieldTextEditingController,
                            FocusNode fieldFocusNode,
                            VoidCallback onFieldSubmitted) {
                          return TextField(
                            textAlign: TextAlign.left,
                            focusNode: fieldFocusNode,
                            controller: fieldTextEditingController,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 7),
                              border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(8),
                                  ),
                                  borderSide: BorderSide.none
                                // borderSide: BorderSide(
                                //     width: 0.5, color: Color(0xFF545454)), // grey5454
                              ),
                              // focusedBorder: const OutlineInputBorder(
                              //   borderRadius: BorderRadius.all(Radius.circular(8)),
                              //   borderSide: BorderSide(
                              //       width: 0.5, color: Color(0xFF545454)), // grey5454
                              // ),
                              // enabledBorder: const OutlineInputBorder(
                              //   borderRadius: BorderRadius.all(Radius.circular(8)),
                              //   borderSide: BorderSide(
                              //       width: 0.5, color: Color(0xFF545454)), // grey5454
                              // ),
                              hintText: "Select Routes",
                              hintStyle: TextStyle(
                                color: grey5454,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: wt500,
                                height: 0,
                              ),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  fieldFocusNode.requestFocus();
                                },
                                child: const Icon(Icons.keyboard_arrow_down,
                                    color: grey5454),
                              ),
                            ),
                            style: TextStyle(fontWeight: wt400, fontSize: 14),
                          );
                        },
                        onSelected: (String selection) {
                          print("Selected route: $selection");
                        },
                        optionsViewBuilder: (BuildContext context,
                            AutocompleteOnSelected<String> onSelected,
                            Iterable<String> options) {
                          return Align(
                            alignment: Alignment.topLeft,
                            child: Material(
                              child: Container(
                                width: width - 30,
                                height: 200,
                                color: Colors.white,
                                child: ListView.builder(
                                  padding: const EdgeInsets.all(10.0),
                                  itemCount: options.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    final String option =
                                    options.elementAt(index);

                                    return GestureDetector(
                                      onTap: () {
                                        onSelected(option);
                                      },
                                      child: Container(
                                        color: Colors.white,
                                        height: 50,
                                        width: width - 30,
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(option,
                                                style: TextStyle(
                                                    fontWeight: wt500,
                                                    color: grey5454)),
                                            const SizedBox(height: 10),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_sharp, color: whiteFFFF),
                          sizedBoxWT5,
                          Text(
                            "Search",
                            style: TextStyle(
                                fontSize: font16,
                                fontWeight: FontWeight.w500,
                                color: whiteFFFF),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT20,
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: _buildCard('Opening Balance', '2,152'),
                    //     ),
                    //     sizedBoxWT20,
                    //     Expanded(
                    //       child: _buildCard('Closing Balance', '2,000'),
                    //     ),
                    //   ],
                    // ),

                    _buildDataTable(allColumns, allRows),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: LeftCalendarTextFieldWidget(
          label: label,
          iconColor: blue3F9D,
          isFromDate: isFromDate,
        ),
      ),
    );
  }
}
///old code
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../Constants/SizedBox.dart';
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Providers/MainProvider.dart';
// import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
// import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';
//
// class InventoryStoreOperator extends StatelessWidget {
//   InventoryStoreOperator({super.key});
//
//   List<String> generateRoutes() {
//     // Generate the list of routes
//     List<String> routes = List.generate(
//       55,
//       (index) => 'Route-${101 + index}',
//     );
//
//     // Set the first element to "All"
//     routes[0] = 'All';
//
//     return routes;
//   }
//
//   List<String> allColumns = [
//     'Date',
//     'Time',
//     'Route',
//     'Loaded',
//     'Unloaded',
//     // 'Balance'
//   ];
//   List<List<String>> allRows = [
//     ['30/09/2024', '08:00 AM', 'Route-121', '200', ''],
//     ['30/09/2024', '08:05 AM', 'Route-121', '200', ''],
//     ['30/09/2024', '08:10 AM', 'Route-122', '180', ''],
//     ['30/09/2024', '08:15 AM', 'Route-122', '200', ''],
//     ['30/09/2024', '08:20 AM', 'Route-123', '150', ''],
//     ['30/09/2024', '08:25 AM', 'Route-123', '200', ''],
//     ['30/09/2024', '08:30 AM', 'Route-124', '180', ''],
//     ['30/09/2024', '08:35 AM', 'Route-124', '200', ''],
//     ['30/09/2024', '08:40 AM', 'Route-125', '210', ''],
//     ['30/09/2024', '08:45 AM', 'Route-125', '200', ''],
//     ['Total', '', '', '1920', '0'],
//   ];
//
//   List<DataRow> buildDataRows(List<List<String>> rowData) {
//     return rowData.map((row) {
//       bool isFooterRow = row[0] == 'Total';
//       return DataRow(
//         color: MaterialStateProperty.resolveWith(
//           (states) => isFooterRow ? whiteE6E6 : whiteFFFF,
//         ),
//         cells: row.map((cellData) {
//           return DataCell(
//             Text_Widget(
//               text: cellData,
//               fontSize: font14,
//               color: isFooterRow ? black2129 : black2129,
//             ),
//           );
//         }).toList(),
//       );
//     }).toList();
//   }
//
//   List<DataColumn> buildDataColumns(List<String> columnLabels) {
//     return columnLabels.map((label) {
//       return DataColumn(
//         label: Text_Widget(
//           text: label,
//           fontSize: font16,
//           fontweight: wt500,
//           color: whiteFFFF,
//         ),
//       );
//     }).toList();
//   }
//
//   Widget _buildCard(String title, String value) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       decoration: const BoxDecoration(
//         borderRadius: BorderRadius.all(Radius.circular(8)),
//         color: blueEDFF,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text_Widget(text: title, fontSize: font10, fontweight: wt500),
//           Text_Widget(text: value, fontSize: font14, fontweight: wt500),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: DataTable(
//         dividerThickness: 0,
//         border: TableBorder.all(color: whiteF7F7),
//         columns: buildDataColumns(columns),
//         rows: buildDataRows(rows),
//         headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
//         dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               sizedBoxHT10,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: _buildDateField('From Date', true, context),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: _buildDateField('To Date', false, context),
//                   ),
//                 ],
//               ),
//               sizedBoxHT10,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: Container(
//                       decoration: BoxDecoration(
//                           color: whiteFFFF,
//                           borderRadius: BorderRadius.circular(10)),
//                       child: DropDownButton_Widget(
//                         label: 'Filled 5 Gallon Bottle',
//                         textColor: black1111,
//                         fontSize: font14,
//                         fontWeight: FontWeight.w500,
//                         items: const [
//                           'Filled Five Gallon',
//                           '220 ml x 1 Carton',
//                           '330 ml x 24 Pcs',
//                           '500 ml x 24 Pcs',
//                           '1.5 Ltr x 12 Pcs'
//                         ],
//                       ),
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     flex: 2,
//                     child: Container(
//                       height: 46,
//                       decoration: BoxDecoration(
//                           color: whiteFFFF,
//                           borderRadius: BorderRadius.circular(8)),
//                       child: Autocomplete<String>(
//                         optionsBuilder: (TextEditingValue textEditingValue) {
//                           return generateRoutes()
//                               .where((String route) => route
//                                   .toLowerCase()
//                                   .contains(
//                                       textEditingValue.text.toLowerCase()))
//                               .toList();
//                         },
//                         displayStringForOption: (String option) => option,
//                         fieldViewBuilder: (BuildContext context,
//                             TextEditingController fieldTextEditingController,
//                             FocusNode fieldFocusNode,
//                             VoidCallback onFieldSubmitted) {
//                           return TextField(
//                             textAlign: TextAlign.left,
//                             focusNode: fieldFocusNode,
//                             controller: fieldTextEditingController,
//                             decoration: InputDecoration(
//                               contentPadding: const EdgeInsets.symmetric(
//                                   horizontal: 20, vertical: 7),
//                               border: const OutlineInputBorder(
//                                   borderRadius: BorderRadius.all(
//                                     Radius.circular(8),
//                                   ),
//                                   borderSide: BorderSide.none
//                                   // borderSide: BorderSide(
//                                   //     width: 0.5, color: Color(0xFF545454)), // grey5454
//                                   ),
//                               // focusedBorder: const OutlineInputBorder(
//                               //   borderRadius: BorderRadius.all(Radius.circular(8)),
//                               //   borderSide: BorderSide(
//                               //       width: 0.5, color: Color(0xFF545454)), // grey5454
//                               // ),
//                               // enabledBorder: const OutlineInputBorder(
//                               //   borderRadius: BorderRadius.all(Radius.circular(8)),
//                               //   borderSide: BorderSide(
//                               //       width: 0.5, color: Color(0xFF545454)), // grey5454
//                               // ),
//                               hintText: "Select Routes",
//                               hintStyle: TextStyle(
//                                 color: grey5454,
//                                 fontSize: 14,
//                                 fontFamily: 'Poppins',
//                                 fontWeight: wt500,
//                                 height: 0,
//                               ),
//                               suffixIcon: GestureDetector(
//                                 onTap: () {
//                                   fieldFocusNode.requestFocus();
//                                 },
//                                 child: const Icon(Icons.keyboard_arrow_down,
//                                     color: grey5454),
//                               ),
//                             ),
//                             style: TextStyle(fontWeight: wt400, fontSize: 14),
//                           );
//                         },
//                         onSelected: (String selection) {
//                           print("Selected route: $selection");
//                         },
//                         optionsViewBuilder: (BuildContext context,
//                             AutocompleteOnSelected<String> onSelected,
//                             Iterable<String> options) {
//                           return Align(
//                             alignment: Alignment.topLeft,
//                             child: Material(
//                               child: Container(
//                                 width: width - 30,
//                                 height: 200,
//                                 color: Colors.white,
//                                 child: ListView.builder(
//                                   padding: const EdgeInsets.all(10.0),
//                                   itemCount: options.length,
//                                   itemBuilder:
//                                       (BuildContext context, int index) {
//                                     final String option =
//                                         options.elementAt(index);
//
//                                     return GestureDetector(
//                                       onTap: () {
//                                         onSelected(option);
//                                       },
//                                       child: Container(
//                                         color: Colors.white,
//                                         height: 50,
//                                         width: width - 30,
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Text(option,
//                                                 style: TextStyle(
//                                                     fontWeight: wt500,
//                                                     color: grey5454)),
//                                             const SizedBox(height: 10),
//                                           ],
//                                         ),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               sizedBoxHT10,
//               Consumer<MainProvider>(builder: (context, filterProvider, child) {
//                 return Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 10),
//                       decoration: BoxDecoration(
//                         color: blue3F9D,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Icon(Icons.search_sharp, color: whiteFFFF),
//                           sizedBoxWT5,
//                           Text(
//                             "Search",
//                             style: TextStyle(
//                                 fontSize: font16,
//                                 fontWeight: FontWeight.w500,
//                                 color: whiteFFFF),
//                           ),
//                         ],
//                       ),
//                     ),
//                     sizedBoxHT20,
//                     // Row(
//                     //   children: [
//                     //     Expanded(
//                     //       child: _buildCard('Opening Balance', '2,152'),
//                     //     ),
//                     //     sizedBoxWT20,
//                     //     Expanded(
//                     //       child: _buildCard('Closing Balance', '2,000'),
//                     //     ),
//                     //   ],
//                     // ),
//
//                     _buildDataTable(allColumns, allRows),
//                   ],
//                 );
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: whiteFFFF,
//         ),
//         child: LeftCalendarTextFieldWidget(
//           label: label,
//           iconColor: blue3F9D,
//           isFromDate: isFromDate,
//         ),
//       ),
//     );
//   }
// }
