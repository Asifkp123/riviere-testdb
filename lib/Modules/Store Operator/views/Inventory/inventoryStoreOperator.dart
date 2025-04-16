import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../../store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';
import '../../modals/class.dart';

// class InventoryStoreOperator extends StatelessWidget {
//   InventoryStoreOperator({super.key});
//   TextEditingController routeController = TextEditingController();
//   bool isInitialized = false;
//
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     return Consumer<DbProviderForStoreOperator>(
//         builder: (context1, value1, child) {
//           final provider = Provider.of<DashboardScreenProviderForStoreManager>(context, listen: false);
//       List<String> allColumns = [
//         'Date',
//         'Time',
//         if (value1.selectedOptionForReport == 'Sales Executive')
//           "Sales Executive",
//         'Loaded',
//         'Unloaded',
//       ];
//       return Scaffold(
//         backgroundColor: whiteF4F4,
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 sizedBoxHT10,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: buildDateField('From Date', true, context),
//                     ),
//                     sizedBoxWT10,
//                     Expanded(
//                       child: buildDateField('To Date', false, context),
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT10,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//
//                     // Products DropDown ..............
//
//                     Expanded(
//                       flex: 3,
//                       child: Consumer<DbProviderForStoreOperator>(
//                         builder: (context, productProvider, _) {
//                           return Container(
//                             height: 46,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: DropdownButtonHideUnderline(
//                               child: Theme(
//                                 data: Theme.of(context).copyWith(
//                                   canvasColor: Colors.white,
//                                 ),
//                                 child: DropdownButton<String>(
//                                   isExpanded: true,
//                                   value: productProvider.productController.text.isEmpty
//                                       ? (productProvider.productNamesListForReport.isNotEmpty
//                                       ? productProvider.productNamesListForReport.first
//                                       : null)
//                                       : productProvider.productController.text,
//                                   hint: Padding(
//                                     padding: const EdgeInsets.only(left: 20),
//                                     child: Text("Select Product"),
//                                   ),
//                                   icon: Icon(
//                                     Icons.keyboard_arrow_down,
//                                     color: Colors.grey,
//                                   ),
//                                   style: const TextStyle(fontSize: 14, color: Colors.black),
//                                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                                   borderRadius: BorderRadius.circular(8),
//                                   dropdownColor: Colors.white,
//                                   items: productProvider.productNamesListForReport
//                                       .map<DropdownMenuItem<String>>((String value) {
//                                     return DropdownMenuItem<String>(
//                                       value: value,
//                                       child: Container(
//                                         width: double.infinity,
//                                         padding: EdgeInsets.symmetric(vertical: 6),
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(8),
//                                         ),
//                                         child: Text(
//                                           value,
//                                           style: TextStyle(fontSize: 14, color: Colors.black),
//                                         ),
//                                       ),
//                                     );
//                                   }).toList(),
//                                   onChanged: (String? newValue) {
//                                     if (newValue != null) {
//                                       productProvider.setSelectedProduct(newValue);
//                                     }
//                                   },
//                                 ),
//
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//
//                     // Route or Executive ......
//                     sizedBoxWT10,
//                     Expanded(
//                         flex: 2,
//                         child: Container(
//                           height: 46,
//                           decoration: BoxDecoration(
//                             color: whiteFFFF,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: DropdownButtonHideUnderline(
//                             child: Theme(
//                               data: Theme.of(context).copyWith(
//                                 canvasColor: Colors.white,
//                               ),
//                               child: DropdownButton<String>(
//                                 isExpanded: true,
//                                 value: value1.selectedOptionForReport.isEmpty
//                                     ? null
//                                     : value1.selectedOptionForReport,
//                                 hint: Padding(
//                                   padding: const EdgeInsets.only(left: 20),
//                                   child: Text(
//                                     "Select Item",
//                                     style: TextStyle(
//                                       color: grey5454,
//                                       fontSize: 14,
//                                       fontFamily: 'Poppins',
//                                       fontWeight: wt500,
//                                       height: 0,
//                                     ),
//                                   ),
//                                 ),
//                                 icon: Icon(
//                                   Icons.keyboard_arrow_down,
//                                   color: Colors.grey,
//                                 ),
//                                 style: TextStyle(
//                                     fontSize: 14, color: Colors.black),
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 20),
//                                 dropdownColor: Colors.white,
//                                 borderRadius: BorderRadius.circular(
//                                     8), // Main dropdown border radius
//                                 menuMaxHeight: 300,
//                                 items: value1.assignedRoutesForReport
//                                     .map<DropdownMenuItem<String>>(
//                                         (String value) {
//                                   return DropdownMenuItem<String>(
//                                     value: value,
//                                     child: Container(
//                                       width: double.infinity,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(8),
//                                         // Optional: Add background color for better visibility
//                                         // color: Colors.grey[50],
//                                       ),
//                                       padding:
//                                           EdgeInsets.symmetric(vertical: 6),
//                                       child: Text(
//                                         value,
//                                         style: TextStyle(
//                                             fontSize: 14, color: Colors.black),
//                                       ),
//                                     ),
//                                   );
//                                 }).toList(),
//                                 onChanged: (String? newValue) {
//                                   if (newValue != null) {
//                                     value1.selectTypeReport(newValue);
//                                     // Clear route selection when switching between Route and SalesExecutive
//                                     if (value1.selected != null &&
//                                         value1.selected.isNotEmpty) {
//                                       value1.selectType('');
//                                       routeController.clear();
//                                     }
//                                     FocusScope.of(context).unfocus();
//                                   }
//                                 },
//                               ),
//                             ),
//                           ),
//                         )),
//                   ],
//                 ),
//                 sizedBoxHT10,
//                 Row(
//                     children: [
//                       Expanded(
//                         child: value1.selectedOptionForReport == 'Sales Executive'
//                             ? SalesExecutiveDropdown()
//                             : Container(
//                                 decoration: BoxDecoration(
//                                   color: whiteFFFF,
//                                   borderRadius: BorderRadius.circular(14),
//                                 ),
//                                 child: Consumer<DbProviderForStoreOperator>(
//                                   builder: (context, provider, child) {
//                                     if (provider.assignedRoutes.isEmpty) {
//                                       WidgetsBinding.instance
//                                           .addPostFrameCallback((_) {
//                                         provider.getAssignedRoutesForReport();
//                                       });
//                                     }
//
//                                     // Set default value from assignedRoutes if available
//                                     WidgetsBinding.instance
//                                         .addPostFrameCallback((_) {
//                                       if (routeController.text.isEmpty &&
//                                           provider.assignedRoutes.isNotEmpty) {
//                                         routeController.text =
//                                             provider.assignedRoutes.first;
//                                         provider.selectType(
//                                             provider.assignedRoutes.first);
//                                       }
//                                     });
//
//                                     String dropdownValue =
//                                         provider.selectedRoute ??
//                                             (provider.assignedRoutes.isNotEmpty
//                                                 ? provider.assignedRoutes.first
//                                                 : '');
//
//                                     return Padding(
//                                       padding: const EdgeInsets.only(left: 23),
//                                       child: Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             horizontal: 4),
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(8),
//                                           border: Border.all(
//                                               color: Colors.transparent),
//                                         ),
//                                         child: DropdownButtonHideUnderline(
//                                           child: DropdownButton<String>(
//                                             value: dropdownValue.isEmpty
//                                                 ? null
//                                                 : dropdownValue,
//                                             hint: Text(
//                                               "Select Routes",
//                                               style: TextStyle(
//                                                 color: grey5454,
//                                                 fontSize: 14,
//                                                 fontFamily: 'Poppins',
//                                                 fontWeight: wt500,
//                                                 height: 0,
//                                               ),
//                                             ),
//                                             icon: provider.selected == null ||
//                                                     provider.selected.isEmpty
//                                                 ? const Icon(
//                                                     Icons.keyboard_arrow_down,
//                                                     color: grey5454)
//                                                 : GestureDetector(
//                                                     onTap: () {
//                                                       provider.selectType('');
//                                                       routeController.clear();
//                                                     },
//                                                     child: const Icon(Icons.clear,
//                                                         size: 19,
//                                                         color: grey5454),
//                                                   ),
//                                             isExpanded: true,
//                                             style: TextStyle(
//                                                 fontWeight: wt400,
//                                                 fontSize: 14,
//                                                 color: grey5454),
//                                             dropdownColor: Colors.white,
//                                             items: provider.assignedRoutes.isEmpty
//                                                 ? [
//                                                     const DropdownMenuItem<
//                                                         String>(
//                                                       value: 'No assigned routes',
//                                                       child: Text(
//                                                           'No assigned routes'),
//                                                     )
//                                                   ]
//                                                 : provider.assignedRoutes.map<
//                                                         DropdownMenuItem<String>>(
//                                                     (String value) {
//                                                     return DropdownMenuItem<
//                                                         String>(
//                                                       value: value,
//                                                       child: Text(
//                                                         value,
//                                                         style: TextStyle(
//                                                             fontWeight: wt500,
//                                                             color: grey5454),
//                                                       ),
//                                                     );
//                                                   }).toList(),
//                                             onChanged: (String? newValue) {
//                                               if (newValue != null) {
//                                                 provider.selectType(newValue);
//                                                 routeController.text = newValue;
//                                               }
//                                               FocusScope.of(context).unfocus();
//                                             },
//                                           ),
//                                         ),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                       ),

//                       sizedBoxWT10,
//                       InkWell(
//                         onTap: () {
//                           print(
//                               "Manual search - From: ${value1.fromDate} To: ${value1.toDate}");
//                           value1.getTransferReport();
//                         },
//                         child: Container(
//                           height: 50,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: blue3F9D,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(Icons.search_sharp, color: whiteFFFF),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT10,
//                 Consumer<DbProviderForStoreOperator>(
//                     builder: (context, filterProvider, child) {
//                   return Column(
//                     children: [
//                       if (value1.isLoadinggg)
//                         Center(
//                             child: Image.asset(
//                           "assets/loading.gif",
//                           scale: 5,
//                         ))
//                       else if (value1.hasError)
//                         Center(child: Text("Error: ${value1.errorMessage}"))
//                       else if (value1.tableData.isEmpty)
//                         Center(child: Text("No data available"))
//                       else
//                           _buildDashboardContent(provider, context),
//                     ],
//                   );
//                 }),
//               ],
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }
//
//
// Widget _buildDashboardContent(DashboardScreenProviderForStoreManager provider, BuildContext context) {
//   return Column(
//     children: [
//
//       _buildDataTable(provider),
//     ],
//   );
// }
// Widget _buildDataTable(DashboardScreenProviderForStoreManager provider) {
//   if (provider.isLoading) {
//     return const Center(child: CircularProgressIndicator());
//   }
//
//   if (provider.tableRows.isEmpty) {
//     return const Center(child: Text('No data available'));
//   }
//
//
//   return Padding(
//     padding: const EdgeInsets.all(0),
//     child: SingleChildScrollView(
//       scrollDirection: Axis.vertical,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           dividerThickness: 0.10,
//           border: TableBorder(
//             horizontalInside: BorderSide(
//               color: Colors.grey[300]!.withOpacity(0.2),
//               width: 1,
//             ),
//             verticalInside: BorderSide(
//               color: Colors.grey[300]!.withOpacity(0.7),
//               width: 1,
//             ),
//             top: BorderSide(color: Colors.grey[300]!.withOpacity(0.7), width: 1),
//             bottom: BorderSide(color: Colors.grey[300]!.withOpacity(0.7), width: 1),
//             left: BorderSide(color: Colors.grey[300]!.withOpacity(0.7), width: 1),
//             right: BorderSide(color: Colors.grey[300]!.withOpacity(0.7), width: 1),
//           ),
//
//           columns: provider.tableColumns.map((label) {
//             return DataColumn(
//               label: Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.white,
//                 ),
//               ),
//             );
//           }).toList(),
//           rows: provider.tableRows.map((row) {
//             return DataRow(
//               cells: row.map((cellData) {
//                 return DataCell(
//                   Text(
//                     cellData,
//                     style: const TextStyle(fontSize: 14),
//                   ),
//                 );
//               }).toList(),
//             );
//           }).toList(),
//           headingRowColor: MaterialStateProperty.resolveWith((states) => const Color(0xFF008ED0)),
//           dataRowColor: MaterialStateProperty.resolveWith((states) => Colors.white),
//         ),
//       ),
//     ),
//   );
// }
// Widget buildDateField(String label, bool isFromDate, BuildContext context) {
//   return Consumer<DbProviderForStoreOperator>(
//       builder: (context, value1, child) {
//         return GestureDetector(
//           onTap: () async {
//             final DateTime? picked = await showDatePicker(
//               context: context,
//               initialDate: isFromDate ? value1.fromDate ?? DateTime.now() : value1.toDate ?? DateTime.now(),
//               firstDate: DateTime(2020),
//               lastDate: DateTime(2025),
//             );
//
//             if (picked != null) {
//               if (isFromDate) {
//                 value1.fromDate = picked;
//               } else {
//                 value1.toDate = picked;
//               }
//               value1.notifyListeners();
//
//               // Fetch report if both dates are selected
//               if (value1.fromDate != null && value1.toDate != null) {
//                 print("Date range selected - From: ${value1.fromDate} To: ${value1.toDate}");
//                 // Call method to fetch data
//                 value1.getTransferReport();
//               }
//             }
//           },
//           child: Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               color: Colors.white,
//             ),
//             child: LeftCalendarTextFieldWidget(
//               label: label,
//               iconColor: blue3F9D,
//               isFromDate: isFromDate,
//             ),
//           ),
//         );
//       }
//   );
// }

class InventoryStoreOperator extends StatelessWidget {
  InventoryStoreOperator({super.key});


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

  List<DataRow> buildDataRows(List<List<String>> rows) {
    return List.generate(rows.length, (index) {
      // Only apply gray color to the last row (total row)
      Color rowColor = index == rows.length - 1 ? Colors.grey[200]! : whiteFFFF;

      return DataRow(
        color: WidgetStateProperty.resolveWith((states) => rowColor),
        cells: List.generate(
          rows[index].length,
              (cellIndex) => DataCell(Text(rows[index][cellIndex])),
        ),
      );
    });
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

  Widget _buildSection(String filter, DbProviderForStoreOperator provider) {
    return Consumer<DbProviderForStoreOperator>(
        builder: (context, providerState, child) {
          final stockTransfersFuture = provider.getTransferReport();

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

                List<List<String>> rowData;

                if (provider.selectedOptionForReport == 'Sales Executive') {
                  rowData = provider.prepareExecutiveData(snapshot.data!);
                } else {
                  rowData = provider.prepareRouteData(snapshot.data!);
                }

                if (rowData.isEmpty) {
                  return Center(child: Text('No data available'));
                }

                // Calculate totals
                int loadedTotal = 0;
                int unloadedTotal = 0;

                for (var row in rowData) {
                  loadedTotal += int.parse(row[3]);
                  unloadedTotal += int.parse(row[4]);
                }

                // Add total row
                List<List<String>> rowsWithTotal = List.from(rowData);
                rowsWithTotal.add([
                  'Total',
                  '',
                  '',
                  loadedTotal.toString(),
                  unloadedTotal.toString(),
                ]);
                List<String> allColumns = [
                  'Date',
                  'Time',
                  provider.selectedOptionForReport == 'Routes'?
                  'Route':"Executive",
                    'Loaded',
                  'Unloaded',
                ];

                return Column(
                  children: [
                    sizedBoxHT15,
                    sizedBoxHT10,
                    _buildDataTable(allColumns, rowsWithTotal),
                  ],
                );
              }
          );
        }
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
    final width = MediaQuery.of(context).size.width;
    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value1, child) {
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
                      child: _buildDatePickerForReport(
                        context,
                        value1.fromDateForReport,
                        (date) => value1.setFromDateForReport(date),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: _buildDatePickerForReport(
                        context,
                        value1.toDateForReport,
                        (date) => value1.setToDateForReport(date),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Consumer<MainProvider>(
                  builder: (context, filterProvider, child) {
                    return Column(children: [
                      SizedBox(
                        height: 45,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Product Dropdown..........

                            Expanded(
                              flex: 3,
                              child: Consumer<DbProviderForStoreOperator>(
                                builder: (context, productProvider, _) {
                                  String? currentValue = productProvider
                                          .productNamesListForReport
                                          .contains(productProvider
                                              .productController.text)
                                      ? productProvider.productController.text
                                      : null;

                                  return Container(
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        value: currentValue,
                                        hint: Text(
                                          "Select Product",
                                          style: TextStyle(
                                            color: black1111,
                                          ),
                                        ),
                                        icon: Icon(Icons.keyboard_arrow_down,
                                            color: Colors.black),
                                        style: const TextStyle(
                                            fontSize: 14, color: Colors.black),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        borderRadius: BorderRadius.circular(8),
                                        items: productProvider
                                            .productNamesListForReport
                                            .map<DropdownMenuItem<String>>(
                                                (String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(
                                              value,
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          if (newValue != null) {
                                            productProvider
                                                .setSelectedProductFilter(
                                                    newValue);
                                            productProvider
                                                .setSelectedProduct(newValue);
                                          }
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            sizedBoxWT10,
                            Expanded(
                              flex: 2,
                              child: Container(
                                height: 46,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: Theme(
                                    data: Theme.of(context).copyWith(
                                      canvasColor: Colors.white,
                                    ),
                                    child: DropdownButton<String>(
                                      isExpanded: true,
                                      value:
                                          value1.selectedOptionForReport.isEmpty
                                              ? null
                                              : value1.selectedOptionForReport,
                                      hint: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 20),
                                        child: Text(
                                          "Select Item",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Poppins',
                                            fontWeight: wt400,
                                            height: 0,
                                          ),
                                        ),
                                      ),
                                      icon: Icon(
                                        Icons.keyboard_arrow_down,
                                        color: Colors.grey,
                                      ),
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.black),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      dropdownColor: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      menuMaxHeight: 300,
                                      items: value1.assignedRoutesForReportt
                                          .map<DropdownMenuItem<String>>(
                                              (String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            padding: EdgeInsets.symmetric(
                                                vertical: 6),
                                            child: Text(
                                              value,
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (String? newValue) {
                                        if (newValue != null && newValue != value1.selectedOptionForReport) {
                                          // Only update if actually selecting a new value, not just opening the dropdown
                                          value1.selectTypeReport(newValue);

                                          if (value1.selected != null && value1.selected.isNotEmpty) {
                                            value1.selectType('');
                                            value1.routeController.clear();
                                          }

                                          // Focus management here might be causing the issue too
                                          FocusScope.of(context).unfocus();
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Expanded(
                              child: value1.selectedOptionForReport == 'Sales Executive'
                                  ? SalesExecutiveDropdown()
                                  : RouteSelectionWidget(
                                width: width,
                              )
                          ),
                          sizedBoxWT10,
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              color: Color(0x2C3F9D).withOpacity(1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1.5,
                              ),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(22.5),
                                onTap: () {
                                  final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
                                  final mainProvider = Provider.of<MainProvider>(context, listen: false);


                                  provider.productController.clear();
                                  provider.setSelectedProductFilter('');
                                  provider.setSelectedProduct('');


                                  provider.selectType('');
                                  provider.routeController.clear();
                                  provider.setSelectedRouteForReport('');

                                  provider.selectTypeReport('Routes');

                                  provider.selectedExecutiveForStock = '';


                                  provider.notifyListeners();
                                },
                                child: Center(
                                  child: Icon(
                                    Icons.refresh,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      // sizedBoxHT20,

                      // sizedBoxHT10,
                      _buildSection(filterProvider.selectedFilter, value1),
                    ]);
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class RouteSelectionWidget extends StatefulWidget {
  final double width;

  const RouteSelectionWidget({Key? key, required this.width}) : super(key: key);

  @override
  State<RouteSelectionWidget> createState() => _RouteSelectionWidgetState();
}

class _RouteSelectionWidgetState extends State<RouteSelectionWidget> {
  bool _routesLoaded = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        final provider =
            Provider.of<DbProviderForStoreOperator>(context, listen: false);
        String userRegion = provider.currentStaffDetails?.staffRegion ?? "";
        if (userRegion.isNotEmpty) {
          provider.loadRoutesForRegionForReport(userRegion);
          _routesLoaded = true;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Consumer<DbProviderForStoreOperator>(
        builder: (context, provider, child) {
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutesForReport.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutesForReport
                  .where((String route) => route
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              // Get the parent Consumer's value
              final parentValue = Provider.of<DbProviderForStoreOperator>(
                  context,
                  listen: false);
              parentValue.routeController = fieldTextEditingController;

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onTap: () {
                  if (fieldTextEditingController.text.isEmpty) {
                    fieldFocusNode.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Select Routes",
                  hintStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontFamily: 'Poppins',
                    fontWeight: wt400,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedForStock.isEmpty
                      ? GestureDetector(
                          onTap: () => fieldFocusNode.requestFocus(),
                          child: const Icon(Icons.keyboard_arrow_down,
                              color: grey5454),
                        )
                      : GestureDetector(
                          onTap: () {
                            provider.selectType('');
                            fieldTextEditingController.clear();
                          },
                          child: const Icon(Icons.clear,
                              size: 19, color: grey5454),
                        ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              provider.selectType(selection);
              provider.setSelectedRouteForReport(selection);
              FocusScope.of(context).unfocus();
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    width: widget.width - 20,
                    height: 200,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: widget.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option,
                                    style: TextStyle(
                                        fontWeight: wt500, color: grey5454)),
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
          );
        },
      ),
    );
  }
}

Widget _buildDatePickerForReport(
  BuildContext context,
  DateTime selectedDate,
  Function(DateTime) onDateSelected,
) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.0),
    ),
    child:
        Consumer<DbProviderForStoreOperator>(builder: (context1, value, child) {
      return InkWell(
        borderRadius: BorderRadius.circular(12.0),
        onTap: () =>
            value.selectDateForReport(context, selectedDate, onDateSelected),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              Icon(
                Icons.calendar_month,
                color: Color(0xff2C3F9D),
                size: 24.0,
              ),
              const SizedBox(width: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 4.0),
                  Text(
                    DateFormat('dd MMM yyyy').format(selectedDate),
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }),
  );
}


class SalesExecutiveDropdown extends StatefulWidget {
  const SalesExecutiveDropdown({Key? key}) : super(key: key);
  @override
  State<SalesExecutiveDropdown> createState() => _SalesExecutiveDropdownState();
}

class _SalesExecutiveDropdownState extends State<SalesExecutiveDropdown> {
  final TextEditingController controller = TextEditingController();
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeData();
    });
  }

  void _initializeData() async {
    if (_isInitialized) return;

    final dbProvider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

    // Initialize the controller with any existing selected value
    if (dbProvider.selectedExecutiveForStock.isNotEmpty) {
      controller.text = dbProvider.selectedExecutiveForStock;
    }

    setState(() {
      _isInitialized = true;
    });

    await dbProvider.fetchSalesExecutives();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Consumer<DbProviderForStoreOperator>(
        builder: (context, provider, child) {
          String currentRegion = provider.currentStaffDetails?.staffRegion ?? '';
          List<StaffDetailsClass> salesExecutives =
              provider.regionSalesExecutives[currentRegion] ?? [];
          List<String> executiveNames =
          salesExecutives.map((exec) => exec.staffName).toList();

          // Debug print to see what values are available
          print("Available executives: $executiveNames");
          print("Currently selected: ${provider.selectedExecutiveForStock}");

          if (executiveNames.isEmpty) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  hint: Text(
                    provider.isLoading ? "Loading Sales Executives..." : "No Sales Executives Found",
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  icon: const SizedBox.shrink(),
                  isExpanded: true,
                  onChanged: null,
                  items: const [],
                ),
              ),
            );
          }

          String? selectedValue = provider.selectedExecutiveForStock;

          if (selectedValue.isEmpty && executiveNames.isNotEmpty && !provider.isChangingExecutive) {
            selectedValue = null;
          }

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: executiveNames.contains(selectedValue) ? selectedValue : null,
                hint: const Text(
                  "Select Sales Executive",
                  style: TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                icon: const Icon(Icons.keyboard_arrow_down, size: 19, color: Color(0xFF545454)),
                isExpanded: true,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
                dropdownColor: Colors.white,
                items: executiveNames.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF545454),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    print("Selected executive changed to: $newValue");


                    provider.isChangingExecutive = true;


                    provider.selectExecutive(newValue);


                    controller.text = newValue;

                    Future.delayed(Duration(milliseconds: 100), () {
                      provider.isChangingExecutive = false;
                    });
                  }
                  FocusScope.of(context).unfocus();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}