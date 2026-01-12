import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Constants/my_functions.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Driver/Provider/Driver_provider.dart';
import '../Store Operator/modals/class.dart';

// InventoryScreen.dart - Complete Frontend Code
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import 'controller/salesExecutiveProvider.dart';
import 'models/ProductDistributionReportModel.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';


class InventoryScreenNew extends StatelessWidget {
  final String userId;
  final String regionId;

  InventoryScreenNew({Key? key, required this.regionId, required this.userId}) : super(key: key);

  final List<String> allColumns = [
    'Sl no',
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    // 'Balance',
  ];

  List<DataRow> buildDataRows(
      List<StockTransferClass> transfers,
      String filterSelection,
      AllProductDetailsModel? selectProduct,
      BuildContext context,
      ) {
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
      if (selectProduct != null) {
        if (transfer.transferType == "LOADED") {
          if (selectProduct.productName == "Filled Five Gallon Bottle") {
            loadedProduct = transfer.fiveGallonBottle ?? 0;
          } else if (selectProduct.productName == "Empty Five Gallon Bottle") {
            loadedProduct = transfer.emptyFiveGallonBottle ?? 0;
          } else {
            final dynamic productData = transfer.otherProducts;
            List<dynamic>? productList;
            if (productData != null && productData is Map<String, dynamic>) {
              final dynamic productsFromMap = productData['OTHER_PRODUCTS'];
              if (productsFromMap is List) {
                productList = productsFromMap;
              }
            }
            if (productList != null) {
              final selectedProduct = productList.firstWhere(
                    (product) => product is Map && product['productId'] == selectProduct.productId,
                orElse: () => null,
              );
              loadedProduct = selectedProduct?['quantity'] ?? 0;
            }
          }
        } else {
          if (selectProduct.productName == "Filled Five Gallon Bottle") {
            unloadedProduct = transfer.fiveGallonBottle ?? 0;
          }
          else if (selectProduct.productName == "Empty Five Gallon Bottle") {
            unloadedProduct = transfer.emptyFiveGallonBottle ?? 0;
          }
          else {
            final dynamic productData = transfer.otherProducts;
            List<dynamic>? productList;
            if (productData != null && productData is Map<String, dynamic>) {
              final dynamic productsFromMap = productData['OTHER_PRODUCTS'];
              if (productsFromMap is List) {
                productList = productsFromMap;
              }
            }
            if (productList != null) {
              final selectedProduct = productList.firstWhere(
                    (product) => product is Map && product['productId'] == selectProduct.productId,
                orElse: () => null,
              );
              unloadedProduct = selectedProduct?['quantity'] ?? 0;
            }
          }
        }
      }

      String addedType = "";
      if (transfer.transferTo == "Route" || transfer.addedByType == 'Driver') {
        if(transfer.transferToRouteNumber != null && transfer.transferToRouteNumber!.isNotEmpty) {
          addedType = "Route ${transfer.transferToRouteNumber}";
        } else {
          addedType = "Route ${transfer.routeNumber}";
        }
      }
      else {
        addedType = transfer.addedByType ?? '';
      }
      return DataRow(cells: [
        DataCell(Text('${index + 1}')),
        DataCell(Text(date)),
        DataCell(Text(time)),
        DataCell(Text(addedType)),
        DataCell(Text(loadedProduct.toString())),
        DataCell(Text(unloadedProduct.toString())),
        // DataCell(Text(loadedProduct-unloadedProduct > 0
        //     ? (loadedProduct - unloadedProduct).toString()
        //     : '10')),
        // DataCell(Text(
        //      (loadedProduct - unloadedProduct).abs().toString()
        //     )),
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

  Widget _buildSection(String filter, BuildContext context) {
    switch (filter) {
      case 'All':
      case 'Route':
      case 'Warehouse':
        return Column(
          children: [
            sizedBoxHT10,
            // Consumer<SalesExecutiveProvider>(
            //   builder: (context, salesExPro, child) {
            //     return Row(
            //       children: [
            //         Expanded(
            //           child: _buildCard('Opening Balance', salesExPro.calculateOpeningBalance().toString()),
            //         ),
            //         sizedBoxWT20,
            //         Expanded(
            //           child: _buildCard('Closing Balance', salesExPro.calculateClosingBalance().toString()),
            //         ),
            //       ],
            //     );
            //   },
            // ),
            sizedBoxHT10,
            _buildDataTable(allColumns, filter, context),
          ],
        );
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

  Widget _buildDataTable(List<String> columns, String productType, BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Consumer<SalesExecutiveProvider>(
        builder: (context58, salesExPro, child) {
          if (salesExPro.isLoading) {
            return const Center(child: Padding(
              padding: EdgeInsets.only(top: 50),
              child: CircularProgressIndicator(color:blue7BD7,),
            ));
          }
          final rows = buildDataRows(
            salesExPro.filterTransfersReportList,
            productType,
            salesExPro.selectedProduct,
            context,
          );
          return salesExPro.filterTransfersReportList.isNotEmpty
              ? DataTable(
            dividerThickness: 0,
            border: TableBorder.all(color: whiteF7F7),
            columns: buildDataColumns(columns),
            rows: rows,
            headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
            dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
          )
              : Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Text_Widget(
              text: "No Data found",
              fontSize: font14,
              fontweight: wt500,
              color: black0000,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Stock Transfer Report',
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              children: [
                sizedBoxHT10,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: [
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, salesExPro, child) {
                          return Expanded(
                            flex: 1,
                            child: InkWell(
                              onTap: () {
                                selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate: DateTime.now(),
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    salesExPro.setSelectedFilter('All');
                                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                    salesExPro.setStockTransferFromDate(selectedDate);
                                    if (salesExPro.stockTransferToDateTime != null) {
                                      salesExPro.fetchStockTransferReport(
                                        regionId,
                                        userId,
                                        firstDate,
                                        salesExPro.stockTransferToDateTime!,
                                        salesExPro.selectedProduct,
                                      );
                                    }
                                  },
                                );
                              },
                              child: Container(
                                height: height / 17.5,
                                padding: const EdgeInsets.symmetric(horizontal: 15),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: salesExPro.stockTransferFromDate.isNotEmpty
                                          ? salesExPro.stockTransferFromDate
                                          : "From Date",
                                      fontSize: font13,
                                    ),
                                    const SizedBox(width: 7),
                                    const Icon(Icons.calendar_month_outlined, color: violet3F9D),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxWT15,
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, salesExPro, child) {
                          return Expanded(
                            flex: 1,
                            child: InkWell(
                              onTap: () {
                                selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate: DateTime.now(),
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    if (salesExPro.stockTransferFromDateTime != null) {
                                      if (!selectedDate.isBefore(salesExPro.stockTransferFromDateTime!)) {
                                        salesExPro.setSelectedFilter('All');
                                        DateTime endDate = DateTime(
                                          selectedDate.year,
                                          selectedDate.month,
                                          selectedDate.day,
                                          23,
                                          59,
                                          59,
                                          999,
                                        );
                                        salesExPro.setStockTransferToDate(selectedDate);
                                        salesExPro.fetchStockTransferReport(
                                          regionId,
                                          userId,
                                          salesExPro.stockTransferFromDateTime!,
                                          endDate,
                                          salesExPro.selectedProduct,
                                        );
                                      } else {
                                        showSnackbar(context, "Please select a To Date that is after the From Date");
                                      }
                                    } else {
                                      showSnackbar(context, "Please select from Date");
                                    }
                                  },
                                );
                              },
                              child: Container(
                                height: height / 17.5,
                                padding: const EdgeInsets.symmetric(horizontal: 15),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: salesExPro.stockTransferToDate.isNotEmpty
                                          ? salesExPro.stockTransferToDate
                                          : "To Date",
                                      fontSize: font13,
                                    ),
                                    const SizedBox(width: 7),
                                    const Icon(Icons.calendar_month_outlined, color: violet3F9D),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Consumer<SalesExecutiveProvider>(
                  builder: (context, filterProvider, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: ['All', 'Route', 'Warehouse'].map((filter) {
                        if (filter == 'Route' || filter == 'Warehouse') {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: filterProvider.selectedFilter == filter ? blue8ED0 : whiteFFFF,
                                  border: Border.all(
                                    color: filterProvider.selectedFilter == filter ? blue8ED0 : Colors.transparent,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                                child: InkWell(
                                  onTap: () {
                                    filterProvider.setSelectedFilter(filter);
                                    filterProvider.fetchStockTransferReport(
                                        regionId,userId,
                                        filterProvider.stockTransferFromDateTime!,
                                        filterProvider.stockTransferToDateTime!,
                                        filterProvider.selectedProduct
                                        );
                                  },
                                  child: Center(
                                    child: Text(
                                      filter,
                                      style: TextStyle(
                                        fontSize: font12,
                                        fontWeight: FontWeight.w500,
                                        color: filterProvider.selectedFilter == filter ? whiteFFFF : grey5454,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        } else {
                          return Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Container(
                              decoration: BoxDecoration(
                                color: filterProvider.selectedFilter == filter ? blue8ED0 : whiteFFFF,
                                border: Border.all(
                                  color: filterProvider.selectedFilter == filter ? blue8ED0 : Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                              child: InkWell(
                                onTap: () {
                                  filterProvider.setSelectedFilter(filter);
                                  filterProvider.fetchStockTransferReport(
                                      regionId,userId,
                                      filterProvider.stockTransferFromDateTime!,
                                      filterProvider.stockTransferToDateTime!,
                                      filterProvider.selectedProduct
                                  );
        
                                },
                                child: Center(
                                  child: Text(
                                    filter,
                                    style: TextStyle(
                                      fontSize: font12,
                                      fontWeight: FontWeight.w500,
                                      color: filterProvider.selectedFilter == filter ? whiteFFFF : grey5454,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                      }).toList(),
                    );
                  },
                ),
                sizedBoxHT10,
                Consumer<SalesExecutiveProvider>(
                  builder: (context25, filterProvider, child) {
                    return Column(
                      children: [
                        if (filterProvider.selectedFilter == 'Route')
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                          Consumer<SalesExecutiveProvider>(
                          builder: (context55, salesExPro, child) {
                      return Container(
                        height: 45,
                        width: width / 2.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: Colors.white,
                        ),
                        child: PopupMenuButton<String>(
                          position: PopupMenuPosition.over,
                          color: Colors.white,
                          onSelected: (String route) {
                            salesExPro.routeSelection(route);
                          },
                          itemBuilder: (BuildContext context) {
                            return salesExPro.salesExecutiveRouteList.map((routeNumber) {
                              return PopupMenuItem<String>(
                                value: routeNumber,
                                child: Text(
                                  routeNumber,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Poppins",
                                    color: Colors.black,
                                  ),
                                ),
                              );
                            }).toList();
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
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins",
                                        color: salesExPro.selectedRouteInStockTransfer.isEmpty
                                            ? Colors.grey
                                            : Colors.black,
                                      ),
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
                              const SizedBox(width: 8),
                              Consumer<SalesExecutiveProvider>(
                                builder: (context5, salesExPro, child) {
                                  return Expanded(
                                    child: Container(
                                      height: 45,
                                      width: width / 2.2,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        color: whiteFFFF,
                                      ),
                                      child: PopupMenuButton<AllProductDetailsModel>(
                                        constraints: const BoxConstraints(
                                          maxHeight: 300, // Maximum height for the entire menu
                                          minWidth: 200,  // Minimum width for the menu
                                        ),
                                        position: PopupMenuPosition.under,
                                        color: Colors.white,
                                        onSelected: (AllProductDetailsModel product) {
                                          print("Selected product 12333 : ${product.productName}");
                                          salesExPro.selectedRouteInStockTransfer = "Select Route";
                                          salesExPro.updateProductSelection(product, userId, regionId);
                                          salesExPro.notifyListeners();
                                        },
                                        itemBuilder: (BuildContext context) {
                                          return salesExPro.allProductDetailsList.map((AllProductDetailsModel product) {
                                            return PopupMenuItem<AllProductDetailsModel>(
                                              height: 48, // Changed from 200 to 48 (reasonable height)
                                              value: product,
                                              child: Container(
                                                width: double.infinity,
                                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                                child: Text(
                                                  product.productName,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                    fontFamily: "Poppins",
                                                    color: Colors.black,
                                                  ),
                                                  overflow: TextOverflow.ellipsis, // Handle long text
                                                  maxLines: 1,
                                                ),
                                              ),
                                            );
                                          }).toList();
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: SizedBox(
                                                width: width / 2.5,
                                                child: Text(
                                                  salesExPro.selectedProduct == null
                                                      ? "Select Product"
                                                      : salesExPro.selectedProduct!.productName,
                                                  style: TextStyle(
                                                    fontSize: font14,
                                                    fontWeight: FontWeight.w500,
                                                    fontFamily: "Poppins",
                                                    color: salesExPro.selectedProduct == null ? Colors.grey : Colors.black,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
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
                            builder: (context5, salesExPro, child) {
                              return Container(
                                height: 45,
                                width: width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: whiteFFFF,
                                ),
                                child: PopupMenuButton<AllProductDetailsModel>(
                                  position: PopupMenuPosition.under, // Changed to 'under' for better alignment
                                  color: Colors.white,
                                  onSelected: (AllProductDetailsModel product) {
                                    print("else work Selected product: ${product.productName}");
                                    salesExPro.updateProductSelection(product, userId, regionId);
                                  },
                                  itemBuilder: (BuildContext context) {
                                    return salesExPro.allProductDetailsList.map((AllProductDetailsModel product) {
                                      return PopupMenuItem<AllProductDetailsModel>(
                                        value: product, // Assign the product as the value
                                        child: Text(
                                          product.productName,
                                          style: const TextStyle(
                                            fontSize: 14, // Use constant or define font14
                                            fontWeight: FontWeight.w500,
                                            fontFamily: "Poppins",
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    }).toList();
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Text(
                                          salesExPro.selectedProduct == null
                                              ? "Select Product"
                                              : salesExPro.selectedProduct!.productName,
                                          style: TextStyle(
                                            fontSize: font14,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: "Poppins",
                                            color: salesExPro.selectedProduct == null ? Colors.grey : Colors.black,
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
                        _buildSection(filterProvider.selectedFilter, context),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}