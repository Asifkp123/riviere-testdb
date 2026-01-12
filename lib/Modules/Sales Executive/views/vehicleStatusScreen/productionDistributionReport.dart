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
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Models/productModel.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../models/ProductDistributionReportModel.dart';
class ProductionDistributionReport extends StatelessWidget {
  String userId,regionId;
  ProductionDistributionReport({super.key,required this.userId,required this.regionId});

  List<String> allColumns = [
    'Date Time',
    'Sales Executive',
    'Provided',
    'Returned',
    // 'Balance'
  ];
  List<String> provideColumns = [
    'Date Time',
    'Sales Executive',
    'Provided',
    // 'Balance'
  ];  List<String> returnColumns = [
    'Date Time',
    'Sales Executive',
    'Returned',
    // 'Balance'
  ];

  List<List<String>> getDataRowsFromReports(List<DistributionReportModel> reports) {
    return reports.map((report) {
      final providedQty = report.providedProductList
          .where((item) => item.productName == 'FILLED FIVE GALLON BOTTLE')
          .fold(0, (sum, item) => sum + item.quantity);

      final returnedQty = report.returnedProductList
          .where((item) => item.productName == 'FILLED FIVE GALLON BOTTLE')
          .fold(0, (sum, item) => sum + item.quantity);

      return [
        report.dateTime,
        report.salesExecutiveName,
        providedQty.toString(),
        returnedQty.toString(),
      ];
    }).toList();
  }


  List<DataColumn> buildDataColumns(List<String> columnLabels) {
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

  List<DataRow> buildDataRows(List<DistributionReportModel> transfers,String statusType,AllProductDetailsModel selectedProduct) {
    var selectItem=selectedProduct;
    return transfers.asMap().entries.map((entry) {
      final index = entry.key;
      final transfer = entry.value;
      final providedQty = transfer.providedProductList
          .where((item) => item.productId == selectItem.productId)
          .fold(0, (sum, item) => sum + item.quantity);

      final returnedQty = transfer.returnedProductList
          .where((item) => item.productId == selectItem.productId)
          .fold(0, (sum, item) => sum + item.quantity);

      if(statusType=="All"){
        return DataRow(cells: [
          DataCell(Text('${index + 1}')), // SL NO
          DataCell(Text(transfer.dateTime)),
          DataCell(Text(transfer.salesExecutiveName)),
          DataCell(Text(providedQty.toString())),
          DataCell(Text(returnedQty.toString())),
          // DataCell(Text(returnedQty.toString())),
        ]);
      }else if(statusType=="Provide"){
        return DataRow(cells: [
          DataCell(Text('${index + 1}')), // SL NO
          DataCell(Text(transfer.dateTime)),
          DataCell(Text(transfer.salesExecutiveName)),
          DataCell(Text(providedQty.toString())),
          // DataCell(Text(returnedQty.toString())),
        ]);
      }else{
        return DataRow(cells: [
          DataCell(Text('${index + 1}')), // SL NO
          DataCell(Text(transfer.dateTime)),
          DataCell(Text(transfer.salesExecutiveName)),
          DataCell(Text(returnedQty.toString())),
          // DataCell(Text(returnedQty.toString())),
        ]);
      }

    }).toList();
  }


  Widget _buildDataTable(List<String> columns,) {

    return SafeArea(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Consumer<SalesExecutiveProvider>(
          builder: (context21,salesExPro,child) {
            return salesExPro.filterDistributionReportList.isNotEmpty?
              DataTable(
              dividerThickness: 0,
              border: TableBorder.all(color: whiteF7F7),
              columns: buildDataColumns(columns),
              rows: buildDataRows(salesExPro.filterDistributionReportList,salesExPro.selectedProductStatus,salesExPro.selectedProduct!),
              headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
              dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
            ) :Padding(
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
          _buildDataTable(allColumns,)

          ],
        );

      case 'Provide':
        return Column(children: [

          sizedBoxHT10,
          _buildDataTable(provideColumns,),
          //   _buildDataTable(provideColumns, provideRows, adjustColumnCount: true)
        ]);
      case 'Return':
        return Column(children: [

          sizedBoxHT10,
          _buildDataTable(returnColumns,),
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
          child: Consumer<SalesExecutiveProvider>(
              builder: (context2, salesExPro, child) {
              return salesExPro.underSalesExecutivesList.isNotEmpty?
                Column(
                children: [
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal:5),
                    child: Row(
                      children: [
                        Consumer<SalesExecutiveProvider>(
                            builder: (context44, salesExPro,child) {
                              return Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: (){
                                    selectDateDialogue(
                                      context: context,
                                      lastDate: DateTime.now(),
                                      firstDate: DateTime(2015),
                                      initialDate:DateTime.now() ,
                                      iconColor: blue3F9D,
                                      onDateSelected: (DateTime selectedDate) async {
                                        salesExPro.setSelectedFilter('All');
                                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                        salesExPro.setDistributionFromDate(selectedDate);
                                        salesExPro.fetchProductDistributionReport(userId,firstDate,endDate);
                                      },
                                    );
                                  },
                                  child: Container(
                                    height:height/17.5,
                                    // width: width/2.2,/
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    // margin: const EdgeInsets.symmetric(horizontal: 15),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color:whiteFFFF,
                                    ),

                                    child:Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(text:salesExPro.distributionFromDate.isNotEmpty?salesExPro.distributionFromDate:"From Date", fontSize: font13),
                                        const SizedBox(width: 7,),
                                        const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                                      ],
                                    ),

                                  ),
                                ),
                              );
                            }
                        ),
                        sizedBoxWT15,
                        Consumer<SalesExecutiveProvider>(
                            builder: (context44, salesExPro, child) {
                              return Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: (){
                                    selectDateDialogue(
                                      context: context,
                                      lastDate: DateTime.now(),
                                      firstDate: DateTime(2015),
                                      initialDate:DateTime.now() ,
                                      iconColor: blue3F9D,
                                      onDateSelected: (DateTime selectedDate) async {
                                        if(salesExPro.distributionFromDateTime!=null){
                                          if (!selectedDate.isBefore(salesExPro.distributionFromDateTime)) {
                                            salesExPro.setSelectedFilter('All');
                                            DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                            salesExPro.setDistributionToDate(selectedDate);
                                            salesExPro.fetchProductDistributionReport(userId,salesExPro.distributionFromDateTime,endDate);
                                            // salesExPro.fetchStockTransferReport(regionId,salesExPro.stockTransferFromDateTime,endDate);
                                          }else{
                                            showSnackbar(context,"Please select a To Date that is after the From Date");
                                          }
                                        }else{
                                          showSnackbar(context,"Please select from Date");
                                        }

                                      },
                                    );
                                  },
                                  child: Container(
                                    height:height/17.5,
                                    // width: width/2.2,/
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    // margin: const EdgeInsets.symmetric(horizontal: 15),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color:whiteFFFF,
                                    ),

                                    child:Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(text:salesExPro.distributionToDate.isNotEmpty?salesExPro.distributionToDate:"To Date", fontSize: font13),
                                        const SizedBox(width: 7,),
                                        const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                                      ],
                                    ),

                                  ),
                                ),
                              );
                            }
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Consumer<SalesExecutiveProvider>(builder: (context, filterProvider, child) {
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
                                  color: filterProvider.selectedProductStatus == filter
                                      ? blue8ED0
                                      : whiteFFFF,
                                  border: Border.all(
                                    color: filterProvider.selectedProductStatus == filter
                                        ? blue8ED0
                                        : Colors.transparent,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                      8.0), // Adjust the radius as needed
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                  horizontal: 16.0, // Adjust padding as needed
                                ),
                                child: InkWell(
                                  onTap: () {
                                    filterProvider.setSelectedSalesFilter(filter);
                                  },
                                  child:
                                  Center(
                                    child: Text(
                                      filter,
                                      style: TextStyle(
                                        fontSize: font12,
                                        fontWeight: FontWeight.w500,

                                        color: filterProvider.selectedProductStatus == filter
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
                                color: filterProvider.selectedProductStatus == filter
                                    ? blue8ED0
                                    : whiteFFFF,
                                border: Border.all(
                                  color: filterProvider.selectedProductStatus == filter
                                      ? blue8ED0
                                      : Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(
                                    8.0), // Adjust the radius as needed
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                                horizontal: 16.0, // Adjust padding as needed
                              ),
                              child: InkWell(
                                onTap: () {
                                  filterProvider.setSelectedSalesFilter(filter,);
                                },
                                child: Center(
                                  child: Text(
                                    filter,
                                    style: TextStyle(
                                      fontSize: font12,
                                      fontWeight: FontWeight.w500,
                                      color: filterProvider.selectedProductStatus == filter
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
                  Consumer<SalesExecutiveProvider>(builder: (context, filterProvider, child) {
                    return
                      Column(
                      children: [
                        if (filterProvider.selectedProductStatus == 'All')
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Consumer<SalesExecutiveProvider>(
                                  builder: (context2, salesExPro, child) {
                                    return Container(
                                      height: 45,
                                      // width: width / 2.5,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        color: whiteFFFF,
                                      ),
                                      child: PopupMenuButton<SalesExecutiveDetailModel>(
                                        position: PopupMenuPosition.under,
                                        color: Colors.white,
                                        onSelected: (value1) {
                                          salesExPro.setSelectedExecutive(value1);
                                          salesExPro.filterExecutivesWise(value1.staffId);
                                        },
                                        itemBuilder: (context) => salesExPro.underSalesExecutivesList.map((executive) {
                                          return PopupMenuItem<SalesExecutiveDetailModel>(
                                            value: executive,
                                            child: Text(executive.staffName), // Use actual property
                                          );
                                        }).toList(),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                width: width / 3.3,
                                                child: FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  child: Text(
                                                    salesExPro.selectedExecutive?.staffName?? 'Select Executive',
                                                    style:  TextStyle(
                                                      fontSize: 14,
                                                      color:salesExPro.selectedExecutive!=null? black0000:Colors.grey,
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const Icon(Icons.arrow_drop_down, color: black0000),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                child:  Consumer<SalesExecutiveProvider>(
                                  builder: (context34, salesExPro, child) {
                                    return  Container(
                                      height: 45,
                                      // width: width / 2.2,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        color: whiteFFFF,
                                      ),
                                      child: PopupMenuButton<AllProductDetailsModel>(
                                        position: PopupMenuPosition.over,
                                        color: Colors.white,
                                        onSelected: (AllProductDetailsModel product) {
                                          salesExPro.updateProductSelection(product,userId,regionId);
                                          // setState(() {
                                          //   selectedProduct = product;
                                          // });
                                        },
                                        itemBuilder: (BuildContext context8) {
                                          return [
                                            PopupMenuItem<AllProductDetailsModel>(
                                              textStyle: TextStyle(
                                                fontSize: font12,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: "Poppins",
                                                color: Colors.black,
                                              ),
                                              enabled: false, // prevents click on the container itself
                                              child: SizedBox(
                                                height: MediaQuery.of(context).size.height / 2, // half screen
                                                width: width - 32, // optional width adjustment
                                                child: Scrollbar(
                                                  child: ListView.builder(
                                                    itemCount: salesExPro.allProductDetailsList.length,
                                                    itemBuilder: (context, index) {
                                                      final product = salesExPro.allProductDetailsList[index];
                                                      return ListTile(
                                                        title: Text(product.productName,style:  TextStyle(
                                                          fontSize: font14,
                                                          fontWeight: FontWeight.w500,
                                                          fontFamily: "Poppins",
                                                          color: Colors.black,
                                                        ),),
                                                        onTap: () {
                                                          Navigator.pop(context);
                                                          salesExPro.updateProductSelection(product,userId,regionId);
                                                          // setState(() {
                                                          //   selectedProduct = product;
                                                          // });
                                                        },
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ];
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: SizedBox(
                                                width: width / 2.7,
                                                child: FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  child: Text(
                                                      salesExPro.selectedProduct == null
                                                          ? "Select Product"
                                                          :  salesExPro.selectedProduct!.productName,
                                                      style:  TextStyle(
                                                        fontSize: font14,
                                                        fontWeight: FontWeight.w500,
                                                        fontFamily: "Poppins",
                                                        color: salesExPro.selectedProduct == null?Colors.grey:Colors.black,
                                                      )
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const Icon(Icons.arrow_drop_down),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          )
                        else
                          Consumer<SalesExecutiveProvider>(
                            builder: (context34, salesExPro, child) {
                              return  Container(
                                margin: const EdgeInsets.only(top: 8),
                                height: 45,
                                // width: width / 2.2,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: whiteFFFF,
                                ),
                                child: PopupMenuButton<AllProductDetailsModel>(
                                  position: PopupMenuPosition.over,
                                  color: Colors.white,
                                  onSelected: (AllProductDetailsModel product) {
                                    salesExPro.updateProductSelection(product,userId,regionId);
                                    // setState(() {
                                    //   selectedProduct = product;
                                    // });
                                  },
                                  itemBuilder: (BuildContext context8) {
                                    return [
                                      PopupMenuItem<AllProductDetailsModel>(
                                        textStyle: TextStyle(
                                          fontSize: font12,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: "Poppins",
                                          color: Colors.black,
                                        ),
                                        enabled: false, // prevents click on the container itself
                                        child: SizedBox(
                                          height: MediaQuery.of(context).size.height / 2, // half screen
                                          width: width - 32, // optional width adjustment
                                          child: Scrollbar(
                                            child: ListView.builder(
                                              itemCount: salesExPro.allProductDetailsList.length,
                                              itemBuilder: (context, index) {
                                                final product = salesExPro.allProductDetailsList[index];
                                                return ListTile(
                                                  title: Text(product.productName,style:  TextStyle(
                                                    fontSize: font14,
                                                    fontWeight: FontWeight.w500,
                                                    fontFamily: "Poppins",
                                                    color: Colors.black,
                                                  ),),
                                                  onTap: () {
                                                    Navigator.pop(context);
                                                    salesExPro.updateProductSelection(product,userId,regionId);
                                                    // setState(() {
                                                    //   selectedProduct = product;
                                                    // });
                                                  },
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    ];
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: SizedBox(
                                          width: width / 2.5,
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                                salesExPro.selectedProduct == null
                                                    ? "Select Product"
                                                    :  salesExPro.selectedProduct!.productName,
                                                style:  TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: "Poppins",
                                                  color: salesExPro.selectedProduct == null?Colors.grey:Colors.black,
                                                )
                                            ),
                                          ),
                                        ),
                                      ),
                                      const Icon(Icons.arrow_drop_down),
                                    ],
                                  ),
                                ),
                              );
                            },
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
                        sizedBoxHT10,
                        _buildSection(filterProvider.selectedProductStatus),
                      ],
                    );
                  }),
                ],
              ):
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Center(
                  child: Text_Widget(
                    text: "No sales executives were found.",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                ),
              );
            }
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
