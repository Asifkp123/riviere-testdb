///without the serial number code

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../Constants/SizedBox.dart';
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Providers/MainProvider.dart';
// import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
// import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';
// class ProductionDistributionReport extends StatelessWidget {
//    ProductionDistributionReport({super.key});
//
//   List<String> allColumns = [
//     'Date',
//     'Time',
//     'Sales Executive',
//     'Provided',
//     'Returned',
//     'Balance'
//   ];
//   List<List<String>> allRows = [
//     ['30/09/2024', '8:30 AM', 'Production Unit DXB', '10', '10', '50'],
//     ['30/09/2024', '5:30 PM', 'Production Unit AUH', '200', '10', '50'],
//     ['30/09/2024', '8:30 AM', 'Production Unit DXB', '200', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '200', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Route-121', '200', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Route-121', '200', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Scrap', '200', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Scrap', '200', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Sharjah Warehouse', '200', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Al Ain Warehouse', '200', '10', '50'],
//   ];
//   List<String> inventoryInColumns = [
//     'Date',
//     'Time',
//     'Particulars',
//     'Count',
//     'Balance'
//   ];
//   List<List<String>> inventoryInRows = [
//     ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
//     ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
//   ];
//   List<String> inventoryOutColumns = [
//     'Date',
//     'Time',
//     'Particulars',
//     'Count',
//     'Balance'
//   ];
//   List<List<String>> inventoryOutRows = [
//     ['30/09/2024', '10:30 AM', 'Production Unit DXB', '50', '753'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
//     ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
//   ];
//   List<String> provideColumns = [
//     'Date',
//     'Time',
//     'Sales Executive',
//     'Returned',
//     'Balance'
//   ];
//   List<List<String>> provideRows = [
//     ['30/09/2024', '8:30 AM', 'Production Unit DXB',  '10', '50'],
//     ['30/09/2024', '5:30 PM', 'Production Unit AUH',  '10', '50'],
//     ['30/09/2024', '8:30 AM', 'Production Unit DXB', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Route-121', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Route-121',  '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Scrap',  '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Scrap', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Sharjah Warehouse', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Al Ain Warehouse', '10', '50'],
//   ];
//
//   List<String> returnColumns = [
//     'Date',
//     'Time',
//     'Sales Executive',
//     'Provided',
//     'Balance'
//   ];
//   List<List<String>> returnRows = [
//     ['30/09/2024', '8:30 AM', 'Production Unit DXB',  '10', '50'],
//     ['30/09/2024', '5:30 PM', 'Production Unit AUH',  '10', '50'],
//     ['30/09/2024', '8:30 AM', 'Production Unit DXB', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Route-121', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Route-121',  '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Scrap',  '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Scrap', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Sharjah Warehouse', '10', '50'],
//     ['30/09/2024', '10:30 AM', 'Al Ain Warehouse', '10', '50'],
//   ];
//
//   List<DataRow> buildDataRows(List<List<String>> rowData) {
//     return rowData.map((row) {
//       return DataRow(
//         cells: row.map((cellData) {
//           return DataCell(
//             Text_Widget(
//               text: cellData,
//               fontSize: font14,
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
//    ///
//    // List<DataRow> buildDataRows(List<List<String>> rowData) {
//    //   return rowData.asMap().map((index, row) {
//    //     // Add serial number to the beginning of each row
//    //     row.insert(0, (index + 1).toString());
//    //
//    //     return MapEntry(index, DataRow(
//    //       cells: row.map((cellData) {
//    //         return DataCell(
//    //           Text_Widget(
//    //             text: cellData,
//    //             fontSize: font14,
//    //           ),
//    //         );
//    //       }).toList(),
//    //     ));
//    //   }).values.toList();
//    // }
//    //
//    // List<DataColumn> buildDataColumns(List<String> columnLabels) {
//    //   // Add "S. No" to the column labels
//    //   return [
//    //     DataColumn(
//    //       label: Text_Widget(
//    //         text: 'S. No',
//    //         fontSize: font16,
//    //         fontweight: wt500,
//    //         color: whiteFFFF,
//    //       ),
//    //     ),
//    //     ...columnLabels.map((label) {
//    //       return DataColumn(
//    //         label: Text_Widget(
//    //           text: label,
//    //           fontSize: font16,
//    //           fontweight: wt500,
//    //           color: whiteFFFF,
//    //         ),
//    //       );
//    //     }).toList(),
//    //   ];
//    // }
//
//
//    Widget _buildSection(String filter) {
//     switch (filter) {
//       case 'All':
//         return Column(
//           children: [
//
//             sizedBoxHT10,
//             _buildDataTable(allColumns, allRows),
//           ],
//         );
//
//       case 'Provide':
//         return Column(children: [
//
//           sizedBoxHT10,
//           _buildDataTable(provideColumns, provideRows),
//         ]);
//       case 'Return':
//         return Column(children: [
//
//           sizedBoxHT10,
//           _buildDataTable(returnColumns, returnRows),
//         ]);
//       default:
//         return const Text('All content');
//     }
//   }
//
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
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: const Appbar_Widget(title: 'Product Distribution Report'),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           child:
//
//
//           Column(
//             children: [
//               sizedBoxHT10,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: _buildDateField('From Date', true),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: _buildDateField('To Date', false),
//                   ),
//                 ],
//               ),
//               sizedBoxHT10,
//               Consumer<MainProvider>(builder: (context, filterProvider, child) {
//                 return Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: ['All', 'Provide', 'Return'].map((filter) {
//                     // Check if the filter is "Route" or "Warehouse" to wrap it in Expanded
//                     if (filter == 'Provide' || filter == 'Return') {
//                       return Expanded(
//                         child: Padding(
//                           padding: const EdgeInsets.only(right: 5),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: filterProvider.selectedSalesFilter == filter
//                                   ? blue8ED0
//                                   : whiteFFFF,
//                               border: Border.all(
//                                 color: filterProvider.selectedSalesFilter == filter
//                                     ? blue8ED0
//                                     : Colors.transparent,
//                               ),
//                               borderRadius: BorderRadius.circular(
//                                   8.0), // Adjust the radius as needed
//                             ),
//                             padding: EdgeInsets.symmetric(
//                               vertical: 8.0,
//                               horizontal: 16.0, // Adjust padding as needed
//                             ),
//                             child: InkWell(
//                               onTap: () {
//                                 filterProvider.setSelectedSalesFilter(
//                                   filterProvider.selectedSalesFilter == filter
//                                       ? 'All'
//                                       : filter,
//                                 );
//                               },
//                               child:
//                               Center(
//                                 child: Text(
//                                   filter,
//                                   style: TextStyle(
//                                     fontSize: font12,
//                                     fontWeight: FontWeight.w500,
//
//                                     color: filterProvider.selectedSalesFilter == filter
//                                         ? whiteFFFF
//                                         : grey5454,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//                     } else {
//                       // For "All", return a regular Container without Expanded
//                       return Padding(
//                         padding: const EdgeInsets.only(right: 5),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: filterProvider.selectedSalesFilter == filter
//                                 ? blue8ED0
//                                 : whiteFFFF,
//                             border: Border.all(
//                               color: filterProvider.selectedSalesFilter == filter
//                                   ? blue8ED0
//                                   : Colors.transparent,
//                             ),
//                             borderRadius: BorderRadius.circular(
//                                 8.0), // Adjust the radius as needed
//                           ),
//                           padding: EdgeInsets.symmetric(
//                             vertical: 8.0,
//                             horizontal: 16.0, // Adjust padding as needed
//                           ),
//                           child: InkWell(
//                             onTap: () {
//                               filterProvider.setSelectedSalesFilter(
//                                 filterProvider.selectedSalesFilter == filter
//                                     ? 'All'
//                                     : filter,
//                               );
//                             },
//                             child: Center(
//                               child: Text(
//                                 filter,
//                                 style: TextStyle(
//                                   fontSize: font12,
//                                   fontWeight: FontWeight.w500,
//                                   color: filterProvider.selectedSalesFilter == filter
//                                       ? whiteFFFF
//                                       : grey5454,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//                     }
//                   }).toList(),
//                 );
//               }),
//               sizedBoxHT10,
//               Consumer<MainProvider>(builder: (context, filterProvider, child) {
//                 return Column(
//                   children: [
//                     if (filterProvider.selectedSalesFilter == 'All')
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             //height: height / 20.4,
//                             width: width / 2.5,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(6),
//                               color: whiteFFFF,
//                             ),
//                             child: const DropDownButton_Widget(
//                               label: "Sales Executive", fontSize: 14,
//                               textColor: black0000,
//                               fontWeight: FontWeight.w500,
//                               items: ['Executive 1', 'Executive 2', 'Executive 3'],
//                               // hint:'Rainbow Water LLC' ,
//                             ),
//                           ),
//                           SizedBox(
//                             width: 8,
//                           ),
//                           Expanded(
//                             child: Container(
//                               //height: height / 20.4,
//                               width: width / 2.2,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(6),
//                                 color: whiteFFFF,
//                               ),
//                               child: const DropDownButton_Widget(
//                                 label: "Filled 5 Gallon", fontSize: 14,
//                                 textColor: black0000,
//                                 fontWeight: FontWeight.w500,
//                                 items: [
//                                   'Filled 5 Gallon Bottle ',
//                                   '330 Ml',
//                                   '500 Ml',
//                                 ],
//                                 // hint:'Rainbow Water LLC' ,
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//                     else
//                       Container(
//                         //height: height / 20.4,
//                         width: width,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(6),
//                           color: whiteFFFF,
//                         ),
//                         child: const DropDownButton_Widget(
//                           label: "Filled 5 Gallon", fontSize: 14,
//                           textColor: black0000,
//                           fontWeight: FontWeight.w500,
//                           items: [
//                             'Filled 5 Gallon Bottle ',
//                             '330 Ml',
//                             '500 Ml',
//                           ],
//                           // hint:'Rainbow Water LLC' ,
//                         ),
//                       ),
//                     sizedBoxHT10,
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
//                     sizedBoxHT10,
//                     _buildSection(filterProvider.selectedSalesFilter),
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
//   // Reusable date field widget
//   Widget _buildDateField(String label, bool isFromDate) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         color: whiteFFFF,
//       ),
//       child: LeftCalendarTextFieldWidget(
//         label: label,
//         iconColor: blue3F9D,
//         isFromDate: isFromDate,
//       ),
//     );
//   }
// }

///


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
class ProductionDistributionReport extends StatelessWidget {
  ProductionDistributionReport({super.key});

  List<String> allColumns = [
    'Date',
    'Time',
    'Sales Executive',
    'Provided',
    'Returned',
    'Balance'
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '8:30 AM', 'Production Unit DXB', '10', '10', '50'],
    ['30/09/2024', '5:30 PM', 'Production Unit AUH', '200', '10', '50'],
    ['30/09/2024', '8:30 AM', 'Production Unit DXB', '200', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '200', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Route-121', '200', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Route-121', '200', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Scrap', '200', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Scrap', '200', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Sharjah Warehouse', '200', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Al Ain Warehouse', '200', '10', '50'],
  ];
  List<String> inventoryInColumns = [
    'Date',
    'Time',
    'Particulars',
    'Count',
    'Balance'
  ];
  List<List<String>> inventoryInRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
  ];
  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'Particulars',
    'Count',
    'Balance'
  ];
  List<List<String>> inventoryOutRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '50', '753'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
  ];
  List<String> provideColumns = [
    'Date',
    'Time',
    'Sales Executive',
    'Returned',
    'Balance'
  ];
  List<List<String>> provideRows = [
    ['30/09/2024', '8:30 AM', 'Production Unit DXB',  '10', '50'],
    ['30/09/2024', '5:30 PM', 'Production Unit AUH',  '10', '50'],
    ['30/09/2024', '8:30 AM', 'Production Unit DXB', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Route-121', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Route-121',  '10', '50'],
    ['30/09/2024', '10:30 AM', 'Scrap',  '10', '50'],
    ['30/09/2024', '10:30 AM', 'Scrap', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Sharjah Warehouse', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Al Ain Warehouse', '10', '50'],
  ];

  List<String> returnColumns = [
    'Date',
    'Time',
    'Sales Executive',
    'Provided',
    'Balance'
  ];
  List<List<String>> returnRows = [
    ['30/09/2024', '8:30 AM', 'Production Unit DXB',  '10', '50'],
    ['30/09/2024', '5:30 PM', 'Production Unit AUH',  '10', '50'],
    ['30/09/2024', '8:30 AM', 'Production Unit DXB', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Route-121', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Route-121',  '10', '50'],
    ['30/09/2024', '10:30 AM', 'Scrap',  '10', '50'],
    ['30/09/2024', '10:30 AM', 'Scrap', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Sharjah Warehouse', '10', '50'],
    ['30/09/2024', '10:30 AM', 'Al Ain Warehouse', '10', '50'],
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

      // Add serial number at the start of the row
      row.insert(0, (index + 1).toString());

      // Ensure row length matches column count
      assert(row.length == columnCount,
      'Row length (${row.length}) does not match the expected column count ($columnCount) for row index $index. Row: $row');

      return MapEntry(
        index,
        DataRow(
          cells: row.map((cellData) {
            return DataCell(
              Text_Widget(
                text: cellData,
                fontSize: font14,
              ),
            );
          }).toList(),
        ),
      );
    }).values.toList();
  }

  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    // Add "S. No" to the column labels
    return [
      DataColumn(
        label: Text_Widget(
          text: 'S. No',
          fontSize: font16,
          fontweight: wt500,
          color: whiteFFFF,
        ),
      ),
      ...columnLabels.map((label) {
        return DataColumn(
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

  Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
    // Calculate the total column count, including the serial number column
    int columnCount = columns.length + 1;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows, columnCount),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

  Widget _buildSection(String filter) {
    switch (filter) {
      case 'All':
        return Column(
          children: [

            sizedBoxHT10,
            // _buildDataTable(allColumns, allRows),
          _buildDataTable(allColumns, allRows)

          ],
        );

      case 'Provide':
        return Column(children: [

          sizedBoxHT10,
          _buildDataTable(provideColumns, provideRows),
          //   _buildDataTable(provideColumns, provideRows, adjustColumnCount: true)
        ]);
      case 'Return':
        return Column(children: [

          sizedBoxHT10,
          _buildDataTable(returnColumns, returnRows),
          // _buildDataTable(returnColumns, returnRows, adjustColumnCount: true)
        ]);
      default:
        return const Text('All content');
    }
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Product Distribution Report'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child:


          Column(
            children: [
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildDateField('From Date', true),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: _buildDateField('To Date', false),
                  ),
                ],
              ),
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: ['All', 'Provide', 'Return'].map((filter) {
                    // Check if the filter is "Route" or "Warehouse" to wrap it in Expanded
                    if (filter == 'Provide' || filter == 'Return') {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: filterProvider.selectedSalesFilter == filter
                                  ? blue8ED0
                                  : whiteFFFF,
                              border: Border.all(
                                color: filterProvider.selectedSalesFilter == filter
                                    ? blue8ED0
                                    : Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(
                                  8.0), // Adjust the radius as needed
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: 8.0,
                              horizontal: 16.0, // Adjust padding as needed
                            ),
                            child: InkWell(
                              onTap: () {
                                filterProvider.setSelectedSalesFilter(
                                  filterProvider.selectedSalesFilter == filter
                                      ? 'All'
                                      : filter,
                                );
                              },
                              child:
                              Center(
                                child: Text(
                                  filter,
                                  style: TextStyle(
                                    fontSize: font12,
                                    fontWeight: FontWeight.w500,

                                    color: filterProvider.selectedSalesFilter == filter
                                        ? whiteFFFF
                                        : grey5454,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    } else {
                      // For "All", return a regular Container without Expanded
                      return Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: Container(
                          decoration: BoxDecoration(
                            color: filterProvider.selectedSalesFilter == filter
                                ? blue8ED0
                                : whiteFFFF,
                            border: Border.all(
                              color: filterProvider.selectedSalesFilter == filter
                                  ? blue8ED0
                                  : Colors.transparent,
                            ),
                            borderRadius: BorderRadius.circular(
                                8.0), // Adjust the radius as needed
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 16.0, // Adjust padding as needed
                          ),
                          child: InkWell(
                            onTap: () {
                              filterProvider.setSelectedSalesFilter(
                                filterProvider.selectedSalesFilter == filter
                                    ? 'All'
                                    : filter,
                              );
                            },
                            child: Center(
                              child: Text(
                                filter,
                                style: TextStyle(
                                  fontSize: font12,
                                  fontWeight: FontWeight.w500,
                                  color: filterProvider.selectedSalesFilter == filter
                                      ? whiteFFFF
                                      : grey5454,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                  }).toList(),
                );
              }),
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return Column(
                  children: [
                    if (filterProvider.selectedSalesFilter == 'All')
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            //height: height / 20.4,
                            width: width / 2.5,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: whiteFFFF,
                            ),
                            child: const DropDownButton_Widget(
                              label: "Sales Executive", fontSize: 14,
                              textColor: black0000,
                              fontWeight: FontWeight.w500,
                              items: ['Executive 1', 'Executive 2', 'Executive 3'],
                              // hint:'Rainbow Water LLC' ,
                            ),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: Container(
                              //height: height / 20.4,
                              width: width / 2.2,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: whiteFFFF,
                              ),
                              child: const DropDownButton_Widget(
                                label: "Filled 5 Gallon", fontSize: 14,
                                textColor: black0000,
                                fontWeight: FontWeight.w500,
                                items: [
                                  'Filled 5 Gallon Bottle ',
                                  '330 Ml',
                                  '500 Ml',
                                ],
                                // hint:'Rainbow Water LLC' ,
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      Container(
                        //height: height / 20.4,
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: whiteFFFF,
                        ),
                        child: const DropDownButton_Widget(
                          label: "Filled 5 Gallon", fontSize: 14,
                          textColor: black0000,
                          fontWeight: FontWeight.w500,
                          items: [
                            'Filled 5 Gallon Bottle ',
                            '330 Ml',
                            '500 Ml',
                          ],
                          // hint:'Rainbow Water LLC' ,
                        ),
                      ),
                    sizedBoxHT10,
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
                    sizedBoxHT10,
                    _buildSection(filterProvider.selectedSalesFilter),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
  // Reusable date field widget
  Widget _buildDateField(String label, bool isFromDate) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: whiteFFFF,
      ),
      child: LeftCalendarTextFieldWidget(
        label: label,
        iconColor: blue3F9D,
        isFromDate: isFromDate,
      ),
    );
  }
}
