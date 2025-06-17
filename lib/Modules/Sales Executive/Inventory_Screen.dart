// import 'package:flutter/material.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/vehicleStatus_Screen.dart';
// import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

// import '../../Constants/fontSize.dart';
// import '../../Constants/fontWeights.dart';
// import '../../Constants/myColors.dart';
// import '../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
// import '../../Widgets/textWidget/dropDownButton_Widget.dart';
// import '../../Widgets/textWidget/texts_Widget.dart';
// //import '../Salesman/views/vehicleStatusScreen/vehicleStatusScreen.dart';

// class InventoryScreen extends StatelessWidget {
//   const InventoryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: Appbar_Widget(
//         title: 'Inventory',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//         height: height / 12.7,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Expanded(
//                   child: Container(
//                       padding: const EdgeInsets.only(left: 12, top: 2),
//                       height: height / 17.5,
//                       width: width / 2.2,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(14),
//                         color: whiteFFFF,
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.calendar_month_outlined,
//                             color: blue3F9D,
//                             size: 15,
//                           ),
//                           Text_Widget(
//                             text: ' From Date',
//                             fontSize: 14,
//                             fontweight: FontWeight.w500,
//                             color: grey8181,
//                           )
//                         ],
//                       )),
//                 ),
//                 SizedBox(
//                   width: 8,
//                 ),
//                 Expanded(
//                   child: Container(
//                       padding: const EdgeInsets.only(left: 12, top: 2),
//                       height: height / 17.5,
//                       width: width / 2.2,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(14),
//                         color: whiteFFFF,
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.calendar_month_outlined,
//                             color: blue3F9D,
//                             size: 15,
//                           ),
//                           Text_Widget(
//                             text: ' To Date',
//                             fontSize: 14,
//                             fontweight: FontWeight.w500,
//                             color: grey8181,
//                           )
//                         ],
//                       )),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(10),
//                     decoration: const BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(8)),
//                       color: whiteFFFF,
//                     ),
//                     child: Text_Widget(text: 'All', fontSize: font12),
//                   ),
//                   SizedBox(
//                     width: 8,
//                   ),
//                   Expanded(
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       decoration: const BoxDecoration(
//                         borderRadius: BorderRadius.all(Radius.circular(8)),
//                         color: whiteFFFF,
//                       ),
//                       child: Center(
//                           child: Text_Widget(text: 'Route', fontSize: font12)),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 8,
//                   ),
//                   Expanded(
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       decoration: const BoxDecoration(
//                         borderRadius: BorderRadius.all(Radius.circular(8)),
//                         color: whiteFFFF,
//                       ),
//                       child: Center(
//                           child:
//                               Text_Widget(text: 'Warehouse', fontSize: font12)),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Container(
//                     height: height / 20.4,
//                     width: width / 2.2,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(6),
//                       color: whiteFFFF,
//                     ),
//                     child: const DropDownButton_Widget(
//                       label: "Route", fontSize: 14,
//                       textColor: black0000,
//                       fontWeight: FontWeight.w500,
//                       items: ['Route 103', 'B', 'C'],
//                       // hint:'Rainbow Water LLC' ,
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   width: 8,
//                 ),
//                 Expanded(
//                   child: Container(
//                     height: height / 20.4,
//                     width: width / 2.2,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(6),
//                       color: whiteFFFF,
//                     ),
//                     child: const DropDownButton_Widget(
//                       label: "Filled 5 Gallon", fontSize: 14,
//                       textColor: black0000,
//                       fontWeight: FontWeight.w500,
//                       items: ['Filled 5 Gallon Bottle ', 'B', 'C'],
//                       // hint:'Rainbow Water LLC' ,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               child: IconTextButton_Widget(
//                   image: 'assets/icons/search_Icon.png',
//                   label: 'Search',
//                   borderRadius: 8,
//                   backgroundColor: blue3F9D,
//                   width: width / 1.1,
//                   onPressed: () {}),
//             ),
//             const Divider(
//               color: whiteE6E6,
//               thickness: 1,
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     width: width / 2.25,
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: const BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(8)),
//                       color: blueEDFF,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text_Widget(
//                           text: 'Opening Balance',
//                           fontSize: font10,
//                           fontweight: wt500,
//                         ),
//                         Text_Widget(
//                           text: '150',
//                           fontSize: font14,
//                           fontweight: wt500,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     width: width / 2.25,
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: const BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(8)),
//                       color: blueEDFF,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text_Widget(
//                           text: 'Closing Balance',
//                           fontSize: font10,
//                           fontweight: wt500,
//                         ),
//                         Text_Widget(
//                           text: '80',
//                           fontSize: font14,
//                           fontweight: wt500,
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             DataTable(
//               dividerThickness: 0,
//               columnSpacing: 53,
//               border: TableBorder.all(
//                 color: whiteF7F7,
//               ),
//               columns: [
//                 DataColumn(
//                   label: Text_Widget(
//                     text: 'Date',
//                     fontSize: font16,
//                     fontweight: wt500,
//                     color: whiteFFFF,
//                   ),
//                 ),
//                 DataColumn(
//                   label: Text_Widget(
//                     text: 'Time',
//                     fontSize: font16,
//                     fontweight: wt500,
//                     color: whiteFFFF,
//                   ),
//                 ),
//                 DataColumn(
//                   label: Text_Widget(
//                     text: 'Particular',
//                     fontSize: font16,
//                     fontweight: wt500,
//                     color: whiteFFFF,
//                   ),
//                 ),
//               ],
//               rows: [
//                 DataRow(cells: [
//                   DataCell(
//                     Text_Widget(
//                       text: '30/09/2024',
//                       fontSize: font14,
//                     ),
//                   ),
//                   DataCell(Text_Widget(
//                     text: '10:30 AM',
//                     fontSize: font14,
//                   )),
//                   DataCell(Text_Widget(
//                     text: 'Route 102',
//                     fontSize: font14,
//                   )),
//                 ]),
//                 DataRow(cells: [
//                   DataCell(Text_Widget(
//                     text: '30/09/2024',
//                     fontSize: font14,
//                   )),
//                   DataCell(Text_Widget(
//                     text: '12:30 PM',
//                     fontSize: font14,
//                   )),
//                   DataCell(Text_Widget(
//                     text: 'Route 104',
//                     fontSize: font14,
//                   )),
//                 ]),
//                 DataRow(cells: [
//                   DataCell(Text_Widget(
//                     text: '29/09/2024',
//                     fontSize: font14,
//                   )),
//                   DataCell(Text_Widget(
//                     text: '11:30 AM',
//                     fontSize: font14,
//                   )),
//                   DataCell(Text_Widget(
//                     text: 'Route 156',
//                     fontSize: font14,
//                   )),
//                 ]),
//               ],
//               headingRowColor: WidgetStateProperty.resolveWith(
//                 (states) => blue8ED0,
//               ),
//               dataRowColor: WidgetStateProperty.resolveWith(
//                 (states) => whiteFFFF,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../Store Operator/modals/class.dart';

// ignore: must_be_immutable
class InventoryScreen extends StatelessWidget {
  InventoryScreen({super.key});

  List<String> allColumns = [
    'Sl no',
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    // 'Balance',
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '8:30 AM', 'Warehouse AUH', '200', '0', '200'],
    ['30/09/2024', '5:30 PM', 'Warehouse AUH', '200', '0', '200'],
    ['30/09/2024', '8:30 AM', 'Route 108', '200', '0', '200'],
    ['30/09/2024', '10:30 AM', 'Route 106', '200', '0', '200'],
  ];

  List<String> routeColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    // 'Unloaded',
    'Balance'
  ];
  List<List<String>> routeRows = [
    ['30/09/2024', '08:00 AM', 'Route 121', '200', '200'],
    ['30/09/2024', '10:30 AM', 'Route 102', '200', '200'],
    ['30/09/2024', '10:30 AM', 'Route 104', '200',  '200'],
    ['30/09/2024', '10:30 AM', 'Route 106', '200',  '200'],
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
    ['30/09/2024', '08:00 AM', 'Warehouse AUH', '200', '0', '200'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '200', '0', '200'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '200', '0', '200'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '200', '0', '200'],
  ];

  // List<DataRow> buildDataRows(List<List<String>> rowData) {
  //   return rowData.map((row) {
  //     return DataRow(
  //       cells: row.map((cellData) {
  //         return DataCell(
  //           Text_Widget(
  //             text: cellData,
  //             fontSize: font14,
  //           ),
  //         );
  //       }).toList(),
  //     );
  //   }).toList();
  // }
  List<DataRow> buildDataRows(List<StockTransferClass> transfers) {
    return transfers.asMap().entries.map((entry) {
      final index = entry.key;
      final transfer = entry.value;

      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';

      int loadedFiveGallon = 0;
      int unloadedFiveGallon = 0;
      if (transfer.transferType == "LOADED") {
        loadedFiveGallon = transfer.fiveGallonBottle!;
      } else {
        unloadedFiveGallon = transfer.fiveGallonBottle!;
      }

      String addedType = "";
      if (transfer.addedByType == "Driver") {
        addedType = "Route ${transfer.routeNumber!}";
      } else {
        addedType = transfer.addedByType!;
      }

      return DataRow(cells: [
        DataCell(Text('${index + 1}')), // SL NO
        DataCell(Text(date)),
        DataCell(Text(time)),
        DataCell(Text(addedType)),
        DataCell(Text(loadedFiveGallon.toString())),
        DataCell(Text(unloadedFiveGallon.toString())),
      ]);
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

  Widget _buildSection(String filter) {
    switch (filter) {
      case 'All':
        return Column(
          children: [
            sizedBoxHT20,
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
            _buildDataTable(allColumns, allRows),
          ],
        );

      case 'Route':
        return Column(children: [
          sizedBoxHT20,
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
          _buildDataTable(routeColumns, routeRows),
        ]);
      case 'Warehouse':
        return Column(children: [
          sizedBoxHT20,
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
          _buildDataTable(wareHouseColumns, wareHouseRows),
        ]);
      default:
        return const Text('All content');
    }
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
      child: Consumer<SalesExecutiveProvider>(
        builder: (context34,salesExPro,child) {
          return salesExPro.filterTransfersReportList.isNotEmpty?
            DataTable(
            dividerThickness: 0,
            border: TableBorder.all(color: whiteF7F7),
            columns: buildDataColumns(columns),
            rows: buildDataRows(salesExPro.filterTransfersReportList),
            headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
            dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
          ): Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Text_Widget(
              text: "No Data found",
              fontSize: font14,
              fontweight: wt500,
              color: Colors.black,
            ),
          );
        }
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Stock Transfer Report'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: ['All', 'Route', 'Warehouse'].map((filter) {
                    // Check if the filter is "Route" or "Warehouse" to wrap it in Expanded
                    if (filter == 'Route' || filter == 'Warehouse') {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: filterProvider.selectedFilter == filter
                                  ? blue8ED0
                                  : whiteFFFF,
                              border: Border.all(
                                color: filterProvider.selectedFilter == filter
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
                                filterProvider.setSelectedFilter(
                                  filterProvider.selectedFilter == filter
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
                                    color: filterProvider.selectedFilter == filter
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
                            color: filterProvider.selectedFilter == filter
                                ? blue8ED0
                                : whiteFFFF,
                            border: Border.all(
                              color: filterProvider.selectedFilter == filter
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
                              filterProvider.setSelectedFilter(
                                filterProvider.selectedFilter == filter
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
                                  color: filterProvider.selectedFilter == filter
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
                    if (filterProvider.selectedFilter == 'Route')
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
                              label: "Rout", fontSize: 14,
                              textColor: black0000,
                              fontWeight: FontWeight.w500,
                              items: ['Route 103', 'Route 104', 'Route 105'],
                              // hint:'Rainbow Water LLC' ,
                            ),
                          ),
                          const SizedBox(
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
                    // sizedBoxHT10,
                    // Container(
                    //   padding: const EdgeInsets.symmetric(
                    //       horizontal: 10, vertical: 10),
                    //   decoration: BoxDecoration(
                    //     color: blue3F9D,
                    //     borderRadius: BorderRadius.circular(8),
                    //   ),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.center,
                    //     children: [
                    //       const Icon(Icons.search_sharp, color: whiteFFFF),
                    //       sizedBoxWT5,
                    //       Text(
                    //         "Search",
                    //         style: TextStyle(
                    //             fontSize: font16,
                    //             fontWeight: FontWeight.w500,
                    //             color: whiteFFFF),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // sizedBoxHT10,
                    _buildSection(filterProvider.selectedFilter),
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
