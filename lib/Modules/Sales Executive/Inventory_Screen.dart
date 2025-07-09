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
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Constants/my_functions.dart';
import '../Store Operator/modals/class.dart';
import 'models/ProductDistributionReportModel.dart';

// ignore: must_be_immutable
class InventoryScreen extends StatelessWidget {
  String userId;
  String regionId;
  InventoryScreen({super.key,required  this.regionId,required  this.userId,});

  List<String> allColumns = [
    'Sl no',
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Sale',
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


  List<DataRow> buildDataRows(List<StockTransferClass> transfers,String  filterSelection, AllProductDetailsModel? selectProduct,BuildContext context) {
print("selected product id  : ${selectProduct!.productId}");
    return transfers.asMap().entries.map((entry) {
      final index = entry.key;
      final transfer = entry.value;
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';

      int loadedProduct = 0;
      int unloadedProduct = 0;
      if (transfer.transferType == "LOADED") {
        if(selectProduct!.productName=="Filled Five Gallon Bottle"){
          loadedProduct = transfer.fiveGallonBottle!;
        }
        else if(selectProduct!.productName=="Empty Five Gallon Bottle"){
          loadedProduct = transfer.emptyFiveGallonBottle!;
        }
        else{
          print("entered to others product id  : ${selectProduct!.productId}");
          final dynamic productData = transfer.otherProducts;

          List<dynamic>? productList;
          if (productData != null && productData is Map<String, dynamic>) {
            final dynamic productsFromMap = productData['OTHER_PRODUCTS'];
            if (productsFromMap is List) {
              productList = productsFromMap;
            }
          }

          if (productList == null && productData is List) {
            productList = productData;
          }

          if (productList != null) {

            final selectedProduct = productList.firstWhere(
                  (product) =>
              product is Map &&
                  product['productId'] == selectProduct!.productId,
              orElse: () => null,
            );
            loadedProduct = selectedProduct?['quantity'] ?? 0;
            print("quantity : $loadedProduct");
          }


        }
      }
      else {

        if(selectProduct!.productName=="Filled Five Gallon Bottle"){
          unloadedProduct = transfer.fiveGallonBottle!;
        }else if(selectProduct!.productName=="Empty Five Gallon Bottle"){
          unloadedProduct = transfer.emptyFiveGallonBottle!;
        }
        else{

          final dynamic productData = transfer.otherProducts;
          List<dynamic>? productList;
          if (productData != null && productData is Map<String, dynamic>) {
            final dynamic productsFromMap = productData['OTHER_PRODUCTS'];
            if (productsFromMap is List) {
              productList = productsFromMap;
            }
          }

          if (productList == null && productData is List) {
            productList = productData;
          }

          if (productList != null) {
            final selectedProduct = productList.firstWhere(
                  (product) =>
              product is Map &&
                  product['productId'] ==selectProduct!.productId,
              orElse: () => null,
            );
            unloadedProduct = selectedProduct?['quantity'] ?? 0;
          }

        }
      }

      String addedType = "";
      if (transfer.addedByType == "Driver") {
        addedType = "Route ${transfer.routeNumber!}";
      } else {
        addedType = transfer.addedByType!;
      }
print("loaded product : $loadedProduct");
print("unloadedProduct product : $unloadedProduct");

      return DataRow(cells: [
        DataCell(Text('${index + 1}')), // SL NO
        DataCell(Text(date)),
        DataCell(Text(time)),
        DataCell(Text(addedType)),
        DataCell(Text(loadedProduct.toString())),
        DataCell(Text(unloadedProduct.toString())),
        DataCell(Text(0.toString())),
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

  Widget _buildSection(String filter,BuildContext context) {
    switch (filter) {
      case 'All':
        return Column(
          children: [
            // sizedBoxHT20,
            // Row(
            //   children: [
            //     Expanded(
            //       child: _buildCard('Opening Balance', '200'),
            //     ),
            //     sizedBoxWT20,
            //     Expanded(
            //       child: _buildCard('Closing Balance', '0'),
            //     ),
            //   ],
            // ),
            sizedBoxHT10,
            _buildDataTable(allColumns,filter,context),
          ],
        );

      case 'Route':
        return Column(children: [
          // sizedBoxHT20,
          // Row(
          //   children: [
          //     Expanded(
          //       child: _buildCard('Opening Balance', '200'),
          //     ),
          //     sizedBoxWT20,
          //     Expanded(
          //       child: _buildCard('Closing Balance', '0'),
          //     ),
          //   ],
          // ),
          sizedBoxHT10,
          _buildDataTable(allColumns,filter,context),
        ]);
      case 'Warehouse':
        return Column(children: [
          // sizedBoxHT20,
          // Row(
          //   children: [
          //     Expanded(
          //       child: _buildCard('Opening Balance', '200'),
          //     ),
          //     sizedBoxWT20,
          //     Expanded(
          //       child: _buildCard('Closing Balance', '0'),
          //     ),
          //   ],
          // ),
          sizedBoxHT10,
          _buildDataTable(allColumns,filter,context),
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

  Widget _buildDataTable(List<String> columns,String productType,BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Consumer<SalesExecutiveProvider>(
        builder: (context34,salesExPro,child) {
          final rows = buildDataRows(
            salesExPro.filterTransfersReportList,
              productType, salesExPro.selectedProduct,context
          );

          return salesExPro.filterTransfersReportList.isNotEmpty?
            DataTable(
            dividerThickness: 0,
            border: TableBorder.all(color: whiteF7F7),
            columns: buildDataColumns(columns),
            // rows: buildDataRows(salesExPro.filterTransfersReportList,productType, salesExPro.selectedProduct,context),
            rows:rows,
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
                                    salesExPro.setStockTransferFromDate(selectedDate);
                                    salesExPro.fetchStockTransferReport(regionId,userId,firstDate,endDate);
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
                                    Text_Widget(text:salesExPro.stockTransferFromDate.isNotEmpty?salesExPro.stockTransferFromDate:"From Date", fontSize: font13),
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
                                    if(salesExPro.stockTransferFromDateTime!=null){
                                      if (!selectedDate.isBefore(salesExPro.stockTransferFromDateTime)) {
                                        salesExPro.setSelectedFilter('All');
                                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                        salesExPro.setStockTransferToDate(selectedDate);
                                        salesExPro.fetchStockTransferReport(regionId,userId,salesExPro.stockTransferFromDateTime,endDate);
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
                                    Text_Widget(text:salesExPro.stockTransferToDate.isNotEmpty?salesExPro.stockTransferToDate:"To Date", fontSize: font13),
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
              Consumer<SalesExecutiveProvider>(builder: (context8, filterProvider, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: ['All', 'Route', 'Warehouse'].map((filter) {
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
                            padding: const EdgeInsets.symmetric(
                              vertical: 8.0,
                              horizontal: 16.0, // Adjust padding as needed
                            ),
                            child: InkWell(
                              onTap: () {
                                filterProvider.setSelectedFilter(filter);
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
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 16.0, // Adjust padding as needed
                          ),
                          child: InkWell(
                            onTap: () {
                              filterProvider.setSelectedFilter(filter);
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
              Consumer<SalesExecutiveProvider>(builder: (context5, filterProvider, child) {
                return Column(
                  children: [
                    if (filterProvider.selectedFilter == 'Route')
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Consumer<SalesExecutiveProvider>(
                              builder: (context34, salesExPro, child) {
                              return Container(
                                height: 45,
                                width: width / 2.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: whiteFFFF,
                                ),
                                child:  PopupMenuButton<dynamic>(
                                  position: PopupMenuPosition.over,
                                  color: Colors.white,
                                  onSelected: (dynamic route) {
                                    salesExPro.routeSelection(route);
                                    // salesExPro.updateProductSelection(product);
                                    // setState(() {
                                    //   selectedProduct = product;
                                    // });
                                  },
                                  itemBuilder: (BuildContext context8) {
                                    return [
                                      PopupMenuItem<dynamic>(
                                        textStyle: TextStyle(
                                          fontSize: font12,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: "Poppins",
                                          color: Colors.black,
                                        ),
                                        enabled: false, // prevents click on the container itself
                                        child: SizedBox(
                                          height: MediaQuery.of(context).size.height / 2, // half screen
                                          // width: width - 32, // optional width adjustment
                                            width: width / 3.5, // optional width adjustment

                                          child: Scrollbar(
                                            child: ListView.builder(
                                              itemCount: salesExPro.salesExecutiveRouteList.length,
                                              itemBuilder: (context, index) {
                                                final routeNumber = salesExPro.salesExecutiveRouteList[index];
                                                return ListTile(
                                                  title: Text(routeNumber,style:  TextStyle(
                                                    fontSize: font14,
                                                    fontWeight: FontWeight.w500,
                                                    fontFamily: "Poppins",
                                                    color: Colors.black,
                                                  ),),
                                                  onTap: () {
                                                    Navigator.pop(context);
                                                    salesExPro.routeSelection(routeNumber);
                                                    // salesExPro.updateProductSelection(product);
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
                                          width: width / 3.3,
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                                salesExPro.selectedRouteInStockTransfer.isEmpty
                                                    ? "Select Route"
                                                    : salesExPro.selectedRouteInStockTransfer,
                                                style:  TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: "Poppins",
                                                  color:salesExPro.selectedRouteInStockTransfer.isEmpty?Colors.grey:Colors.black,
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
                            }
                          ),
                          const SizedBox(
                            width: 8,
                          ),

                          Consumer<SalesExecutiveProvider>(
                            builder: (context34, salesExPro, child) {
                              return  Expanded(
                                child: Container(
                                  height: 45,
                                  width: width / 2.2,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    color: whiteFFFF,
                                  ),
                                  child: PopupMenuButton<AllProductDetailsModel>(
                                    position: PopupMenuPosition.over,
                                    color: Colors.white,
                                    onSelected: (AllProductDetailsModel product) {
                                      salesExPro.updateProductSelection(product);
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
                                                      salesExPro.updateProductSelection(product);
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
                                ),
                              );
                            },
                          ),
                        ],
                      )
                    else
                      Consumer<SalesExecutiveProvider>(
                        builder: (context34, salesExPro, child) {
                          return Container(
                            height: 45,
                            width: width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: whiteFFFF,
                            ),
                            child: PopupMenuButton<AllProductDetailsModel>(
                              position: PopupMenuPosition.over,
                              color: Colors.white,
                              onSelected: (AllProductDetailsModel product) {
                                salesExPro.updateProductSelection(product);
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
                                                salesExPro.updateProductSelection(product);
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
                    // sizedBoxHT10,
                    _buildSection(filterProvider.selectedFilter,context),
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


class DateRangeField extends StatelessWidget {
  final DateTimeRange? selectedRange;
  final TextEditingController controller;
  final ValueChanged<DateTimeRange> onRangeSelected;

  const DateRangeField({
    super.key,
    required this.selectedRange,
    required this.controller,
    required this.onRangeSelected,
  });

  @override
  Widget build(BuildContext context) {
    final rangeText = selectedRange == null
        ? ''
        : "${selectedRange!.start.day}/${selectedRange!.start.month} - ${selectedRange!.end.day}/${selectedRange!.end.month}";

    return TextFormField(
      controller: controller,
      readOnly: true,
      decoration: InputDecoration(
        labelText: 'Select Date',
        labelStyle: const TextStyle(color:blue4E9E),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color:blue4E9E),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.deepOrange, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        prefixIcon: const Icon(Icons.calendar_today, color: blue4E9E),
      ),
      onTap: () async {
        final pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: blue4E9E, // Header background
                  onPrimary: Colors.white, // Header text
                  onSurface: Colors.black, // Body text
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: blue4E9E, // Button text
                  ),
                ),
              ),
              child: child!,
            );
          },
        );

        if (pickedDate != null) {
          controller.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
        }
      },
    );
  }
}












