// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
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
// class InventoryReport_driver extends StatelessWidget {
//   InventoryReport_driver({super.key});
//
//   List<String> allColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Loaded',
//     'Unloaded',
//     'Balance'
//   ];
//   List<List<String>> allRows = [
//     ['30/09/2024', '10:30 AM', 'Warehouse AUH', '180', '', '230'],
//     ['30/09/2024', '5:30 AM', 'Warehouse AUH', '', '180', '0'],
//     ['30/09/2024', '8:30 AM', 'Route 108', '5', '10', '200'],
//     ['30/09/2024', '5:30 PM', 'Route 106', '10', '', '105'],
//   ];
//   List<String> inventoryOutColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Count',
//     'Balance'
//   ];
//   List<List<String>> inventoryOutRows = [
//     ['30/09/2024', '10:30 AM', 'Production Unit DXB', '50', '753'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
//     ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
//     ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
//   ];
//   List<String> routeColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Loaded',
//     'Unloaded',
//     'Balance'
//   ];
//   List<List<String>> routeRows = [
//     ['30/09/2024', '10:00 AM', 'Route 102', '31', '', '2420'],
//     ['30/09/2024', '12:30 AM', 'Route 104', '22', '', '150'],
//     ['30/09/2024', '10:30 AM', 'Route 106', '', '5', '160'],
//     ['30/09/2024', '10:30 AM', 'Route 108', '10', '10', '200'],
//   ];
//   List<String> wareHouseColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Loaded',
//     'Unloaded',
//     'Balance'
//   ];
//   List<List<String>> wareHouseRows = [
//     ['30/09/2024', '08:00 AM', 'Warehouse AUH', '180', '', '230'],
//     ['30/09/2024', '10:30 PM', 'Warehouse AUH', '', '180', '0'],
//     ['30/09/2024', '10:30 AM', 'Warehouse AUH', '200', '', '200'],
//     ['30/09/2024', '10:30 PM', 'Warehouse AUH', '', '180', '0'],
//   ];
//   List<String> inventoryInColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Loaded',
//     'Unloaded',
//     'Balance'
//   ];
//   List<List<String>> inventoryInRows = [
//     ['30/09/2024', '08:00 AM', 'Sales Executive Name', '180', '', '230'],
//     ['30/09/2024', '10:30 PM', 'Sales Executive Name', '', '180', '0'],
//     ['30/09/2024', '10:30 AM', 'Sales Executive Name', '200', '', '200'],
//     ['30/09/2024', '10:30 PM', 'Sales Executive Name', '', '180', '0'],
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
//
//   Widget _buildSection(String filter) {
//     switch (filter) {
//       case 'All':
//         return Column(
//           children: [
//             sizedBoxHT15,
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildCard('Opening Balance', '150'),
//                 ),
//                 sizedBoxWT20,
//                 Expanded(
//                   child: _buildCard('Closing Balance', '80'),
//                 ),
//               ],
//             ),
//             sizedBoxHT10,
//             _buildDataTable(allColumns, allRows),
//           ],
//         );
//       case 'Route':
//         return Column(children: [
//           sizedBoxHT15,
//           Row(
//             children: [
//               Expanded(
//                 child: _buildCard('Opening Balance', '150'),
//               ),
//               sizedBoxWT20,
//               Expanded(
//                 child: _buildCard('Closing Balance', '80'),
//               ),
//             ],
//           ),
//           sizedBoxHT10,
//           _buildDataTable(routeColumns, routeRows),
//         ]);
//       case 'Warehouse':
//         return Column(children: [
//           sizedBoxHT15,
//           Row(
//             children: [
//               Expanded(
//                 child: _buildCard('Opening Balance', '200'),
//               ),
//               sizedBoxWT20,
//               Expanded(
//                 child: _buildCard('Closing Balance', '0'),
//               ),
//             ],
//           ),
//           sizedBoxHT10,
//           _buildDataTable(wareHouseColumns, wareHouseRows),
//         ]);
//       case 'Sales Executive':
//         return Column(children: [
//           sizedBoxHT15,
//           Row(
//             children: [
//               Expanded(
//                 child: _buildCard('Opening Balance', '200'),
//               ),
//               sizedBoxWT20,
//               Expanded(
//                 child: _buildCard('Closing Balance', '0'),
//               ),
//             ],
//           ),
//           sizedBoxHT10,
//           _buildDataTable(inventoryInColumns, inventoryInRows),
//         ]);
//       default:
//         return const Text('All content');
//     }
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
//                     child: _buildDateField('From Date', true),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: _buildDateField('To Date', false),
//                   ),
//                 ],
//               ),
//               sizedBoxHT10,
//               Consumer<MainProvider>(
//                 builder: (context, filterProvider, child) {
//                   return Align(
//                     alignment: Alignment.centerLeft,
//                     child: Row(
//                       // mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: ['All', 'Route', 'Warehouse', 'Sales Executive']
//                           .map((filter) {
//                         return Padding(
//                           padding: const EdgeInsets.only(right: 5),
//                           child: FilterChip(
//                             label: Text(
//                               filter,
//                               style: TextStyle(
//                                 fontSize: font12,
//                                 fontWeight: FontWeight.w500,
//                                 color: filterProvider.selectedFilter == filter
//                                     ? whiteFFFF
//                                     : grey5454,
//                               ),
//                             ),
//                             showCheckmark: false,
//                             backgroundColor: whiteFFFF,
//                             side: BorderSide.none,
//                             selectedColor: blue8ED0,
//                             selected: filterProvider.selectedFilter == filter,
//                             onSelected: (isSelected) {
//                               filterProvider.setSelectedFilter(
//                                   isSelected ? filter : 'All');
//                             },
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 5, vertical: 5),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   );
//                 },
//               ),
//               // sizedBoxHT20,
//               Consumer<MainProvider>(
//                 builder: (context, filterProvider, child) {
//                   return Column(
//                     children: [
//                       if (filterProvider.selectedFilter == 'Route') ...[
//                         // Row with dropdowns for 'Route'
//                         Row(
//                           children: [
//                             Expanded(
//                                 flex: 1,
//                                 child: CustomAutocomplete(
//                                     title: '',
//                                     hintTextSize: 15,
//                                     height: 45,
//                                     borderRadius: 15,
//                                     showTitle: false,
//                                     hintText: 'Route',
//                                     options: [
//                                       'All',
//                                       '101',
//                                       '103',
//                                       '104',
//                                       '105',
//                                       '106',
//                                       '107',
//                                       '108'
//                                     ],
//                                     onSelected: (String value) {})),
//                             sizedBoxWT10,
//                             Expanded(
//                               flex: 2,
//                               child: DropDownButton_Widget(
//                                 label: 'Filled 5 Gallon Bottle',
//                                 textColor: black1111,
//                                 fontSize: font14,
//                                 fontWeight: FontWeight.w500,
//                                 items: [
//                                   'Five Gallon Bottle',
//                                   'Hot&Cool Dispenser',
//                                   'Bottle Rak',
//                                   'Mini Water Dispenser',
//                                   'Manual Pump',
//                                   'Tissuel 1x5 150 Doubly ply',
//                                   '220 ml x 1 Carton',
//                                   '330 ml x 24 Pcs',
//                                   '500 ml x 24 Pcs',
//                                   '1.5Ltrx12Pcs',
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                         sizedBoxHT5,
//                         // Search button below the row
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             color: blue3F9D,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Icon(Icons.search_sharp, color: whiteFFFF),
//                               sizedBoxWT5,
//                               Text(
//                                 "Search",
//                                 style: TextStyle(
//                                   fontSize: font16,
//                                   fontWeight: FontWeight.w500,
//                                   color: whiteFFFF,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // sizedBoxHT20,
//                         // Table below the search button
//                         Container(
//                           height: 0.8,
//                           color: const Color(0xFFE6E6E6),
//                         ),
//                         // sizedBoxHT10,
//                         _buildSection(filterProvider.selectedFilter),
//
//                       ],
//                       if (filterProvider.selectedFilter != 'Route') ...[
//
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Expanded(
//                               flex: 2,
//                               child: DropDownButton_Widget(
//                                 label: 'Filled 5 Gallon Bottle',
//                                 textColor: black1111,
//                                 fontSize: font14,
//                                 fontWeight: FontWeight.w500,
//                                 items: const [
//                                   'Five Gallon Bottle',
//                                   'Hot&Cool Dispenser',
//                                   'Bottle Rak',
//                                   'Mini Water Dispenser',
//                                   'Manual Pump',
//                                   'Tissuel 1x5 150 Doubly ply',
//                                   '220 ml x 1 Carton',
//                                   '330 ml x 24 Pcs',
//                                   '500 ml x 24 Pcs',
//                                   '1.5Ltrx12Pcs',
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 10, vertical: 10),
//                               decoration: BoxDecoration(
//                                 color: blue3F9D,
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   const Icon(Icons.search_sharp,
//                                       color: whiteFFFF),
//                                   sizedBoxWT5,
//                                   Text(
//                                     "Search",
//                                     style: TextStyle(
//                                       fontSize: font16,
//                                       fontWeight: FontWeight.w500,
//                                       color: whiteFFFF,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                         // sizedBoxHT20,
//                         // Table below the row
//                         Container(
//                           height: 0.8,
//                           color: const Color(0xFFE6E6E6),
//                         ),
//                         // sizedBoxHT10,
//                         _buildSection(filterProvider.selectedFilter),
//                       ],
//                     ],
//                   );
//                 },
//               ),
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
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/modals/class.dart';

class InventoryReport_driver extends StatelessWidget {
  InventoryReport_driver({super.key});

  List<String> allColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '180', '', '230'],
    ['30/09/2024', '5:30 AM', 'Warehouse AUH', '', '180', '0'],
    ['30/09/2024', '8:30 AM', 'Route 108', '5', '10', '200'],
    ['30/09/2024', '5:30 PM', 'Route 106', '10', '', '105'],
  ];
  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'Particular',
    'Count',
    'Balance'
  ];
  List<List<String>> inventoryOutRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '50', '753'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
  ];
  List<String> routeColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> routeRows = [
    ['30/09/2024', '10:00 AM', 'Route 102', '31', '', '2420'],
    ['30/09/2024', '12:30 AM', 'Route 104', '22', '', '150'],
    ['30/09/2024', '10:30 AM', 'Route 106', '', '5', '160'],
    ['30/09/2024', '10:30 AM', 'Route 108', '10', '10', '200'],
  ];
  List<String> wareHouseColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> wareHouseRows = [
    ['30/09/2024', '08:00 AM', 'Warehouse AUH', '180', '', '230'],
    ['30/09/2024', '10:30 PM', 'Warehouse AUH', '', '180', '0'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '200', '', '200'],
    ['30/09/2024', '10:30 PM', 'Warehouse AUH', '', '180', '0'],
  ];
  List<String> inventoryInColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> inventoryInRows = [
    ['30/09/2024', '08:00 AM', 'Sales Executive Name', '180', '', '230'],
    ['30/09/2024', '10:30 PM', 'Sales Executive Name', '', '180', '0'],
    ['30/09/2024', '10:30 AM', 'Sales Executive Name', '200', '', '200'],
    ['30/09/2024', '10:30 PM', 'Sales Executive Name', '', '180', '0'],
  ];

  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row) {
      return DataRow(
        cells: row.map((cellData) {
          return DataCell(
            Text_Widget(
              text: cellData,
              fontSize: font14,
            ),
          );
        }).toList(),
      );
    }).toList();
  }

  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    return columnLabels.map((label) {
      return DataColumn(
        label: Text_Widget(
          text: label,
          fontSize: font16,
          fontweight: wt500,
          color: whiteFFFF,
        ),
      );
    }).toList();
  }

  Widget _buildSection(String filter, DriverProvider provider) {

    final stockTransfersFuture = provider.fetchStockTransferData();

    late List<List<String>> rowData;
    return FutureBuilder<List<StockTransferClass>>(
        future: stockTransfersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No data available'));
          }

          List<StockTransferClass> transfers = snapshot.data!;


          List<StockTransferClass> filteredTransfers = [];

          switch (filter) {
            case 'All':
              filteredTransfers = transfers;
              break;
            case 'Route':
            // Only Driver added routes
              filteredTransfers = transfers.where((transfer) =>
              transfer.addedByType == "Driver" &&
                  transfer.transferTo == "Route").toList();
              break;
            case 'Warehouse':

              filteredTransfers = transfers.where((transfer) =>
              (transfer.addedByType == "Store Manager" ||
                  transfer.addedByType == "Store Operator")).toList();
              break;
            case 'Sales Executive':

              filteredTransfers = transfers.where((transfer) =>
              transfer.addedByType == "Driver" &&
                  transfer.transferTo == "Sales Executive").toList();
              break;
            default:
              filteredTransfers = transfers;
          }


          if (filteredTransfers.isEmpty) {
            return Center(child: Text('No data available'));
          }

          switch (filter) {
            case 'All':
              List<List<String>> routeRows = provider.prepareRouteData(filteredTransfers);
              List<List<String>> executiveRows = provider.prepareExecutiveData(filteredTransfers);

              rowData = [...routeRows, ...executiveRows];


              if (rowData.isEmpty) {
                return Center(child: Text('No data available'));
              }

              return Column(
                children: [
                  sizedBoxHT15,
                  Row(
                    children: [
                      Expanded(
                        child: _buildCard('Opening Balance', '150'),
                      ),
                      sizedBoxWT20,
                      Expanded(
                        child: _buildCard('Closing Balance', '80'),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  _buildDataTable(allColumns, rowData),
                ],
              );

            case 'Route':
              rowData = provider.prepareRouteData(filteredTransfers);


              if (rowData.isEmpty) {
                return Center(child: Text('No data available'));
              }

              return Column(children: [
                sizedBoxHT15,
                Row(
                  children: [
                    Expanded(
                      child: _buildCard('Opening Balance', '150'),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: _buildCard('Closing Balance', '80'),
                    ),
                  ],
                ),
                sizedBoxHT10,
                _buildDataTable(routeColumns, rowData),
              ]);

            case 'Warehouse':  // Added the Warehouse case
              List<List<String>> routeRows = provider.prepareRouteData(filteredTransfers);
              List<List<String>> executiveRows = provider.prepareExecutiveData(filteredTransfers);

              rowData = [...routeRows, ...executiveRows];

              // Check if warehouse data is empty
              if (rowData.isEmpty) {
                return Center(child: Text('No data available'));
              }

              return Column(children: [
                sizedBoxHT15,
                Row(
                  children: [
                    Expanded(
                      child: _buildCard('Opening Balance', '150'),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: _buildCard('Closing Balance', '80'),
                    ),
                  ],
                ),
                sizedBoxHT10,
                _buildDataTable(allColumns, rowData),
              ]);

            case 'Sales Executive':
              rowData = provider.prepareExecutiveData(filteredTransfers);


              if (rowData.isEmpty) {
                return Center(child: Text('No data available'));
              }

              return Column(children: [
                sizedBoxHT15,
                Row(
                  children: [
                    Expanded(
                      child: _buildCard('Opening Balance', '200'),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: _buildCard('Closing Balance', '0'),
                    ),
                  ],
                ),
                sizedBoxHT10,
                _buildDataTable(inventoryInColumns, rowData),
              ]);

            default:
              return const Text('All content');
          }
        }
    );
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
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Consumer<DriverProvider>(
      builder: (context1,value1,child) {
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
                        child: _buildDateField('From Date', true),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: _buildDateField('To Date', false),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Consumer<MainProvider>(
                    builder: (context, filterProvider, child) {
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          // mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: ['All', 'Route', 'Warehouse', 'Sales Executive']
                              .map((filter) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: FilterChip(
                                label: Text(
                                  filter,
                                  style: TextStyle(
                                    fontSize: font12,
                                    fontWeight: FontWeight.w500,
                                    color: filterProvider.selectedFilter == filter
                                        ? whiteFFFF
                                        : grey5454,
                                  ),
                                ),
                                showCheckmark: false,
                                backgroundColor: whiteFFFF,
                                side: BorderSide.none,
                                selectedColor: blue8ED0,
                                selected: filterProvider.selectedFilter == filter,
                                onSelected: (isSelected) {
                                  filterProvider.setSelectedFilter(
                                      isSelected ? filter : 'All');
                                },
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 5),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                  // sizedBoxHT20,
                  Consumer<MainProvider>(
                    builder: (context, filterProvider, child) {
                      return Column(
                        children: [
                          if (filterProvider.selectedFilter == 'Route') ...[
                            // Row with dropdowns for 'Route'
                            Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: CustomAutocomplete(
                                        title: '',
                                        hintTextSize: 15,
                                        height: 45,
                                        borderRadius: 15,
                                        showTitle: false,
                                        hintText: 'Route',
                                        options: [
                                          'All',
                                          '101',
                                          '103',
                                          '104',
                                          '105',
                                          '106',
                                          '107',
                                          '108'
                                        ],
                                        onSelected: (String value) {
                                          filterProvider.updateSelectedRoute(value);
                                        })),
                                sizedBoxWT10,
                                Expanded(
                                  flex: 2,
                                  child: CustomDropDownButton(
                                    label: 'Filled 5 Gallon Bottle',
                                    textColor: black1111,
                                    fontSize: font14,
                                    fontWeight: FontWeight.w500,
                                    items: [
                                      'Five Gallon Bottle',
                                      'Hot&Cool Dispenser',
                                      'Bottle Rak',
                                      'Mini Water Dispenser',
                                      'Manual Pump',
                                      'Tissuel 1x5 150 Doubly ply',
                                      '220 ml x 1 Carton',
                                      '330 ml x 24 Pcs',
                                      '500 ml x 24 Pcs',
                                      '1.5Ltrx12Pcs',
                                    ],
                                    selectedItem: filterProvider.currentBottleR,
                                    onChanged: (String? newBottle) {
                                      if (newBottle != null) {
                                        filterProvider
                                            .updateSelectedBottleR(newBottle);
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            // Search button below the row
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
                                      color: whiteFFFF,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // sizedBoxHT20,
                            // Table below the search button
                            Container(
                              height: 0.8,
                              color: const Color(0xFFE6E6E6),
                            ),
                            // sizedBoxHT10,
                            _buildSection(filterProvider.selectedFilter,value1),
                          ],
                          if (filterProvider.selectedFilter != 'Route') ...[
                            SizedBox(
                              height: 45,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: CustomDropDownButton(
                                      height: 45,
                                      borderRadius: 8,
                                      label: 'Filled 5 Gallon Bottle',
                                      textColor: black1111,
                                      fontSize: font14,
                                      fontWeight: FontWeight.w500,
                                      items: const [
                                        'Five Gallon Bottle',
                                        'Hot&Cool Dispenser',
                                        'Bottle Rak',
                                        'Mini Water Dispenser',
                                        'Manual Pump',
                                        'Tissuel 1x5 150 Doubly ply',
                                        '220 ml x 1 Carton',
                                        '330 ml x 24 Pcs',
                                        '500 ml x 24 Pcs',
                                        '1.5Ltrx12Pcs',
                                      ],
                                      selectedItem: filterProvider.currentBottle,
                                      onChanged: (String? newSelection) {
                                        if (newSelection != null) {
                                          filterProvider
                                              .updateSelectedBottle(newSelection);
                                        }
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    height: 45,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.search_sharp,
                                            color: whiteFFFF),
                                        sizedBoxWT5,
                                        Text(
                                          "Search",
                                          style: TextStyle(
                                            fontSize: font16,
                                            fontWeight: FontWeight.w500,
                                            color: whiteFFFF,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // sizedBoxHT20,
                            // Table below the row
                            Container(
                              height: 0.8,
                              color: const Color(0xFFE6E6E6),
                            ),
                            // sizedBoxHT10,
                            _buildSection(filterProvider.selectedFilter,value1),
                          ],
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      }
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
