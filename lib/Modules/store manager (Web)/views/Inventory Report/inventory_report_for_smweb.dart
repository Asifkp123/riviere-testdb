import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';

class InventoryReportForSMWeb extends StatefulWidget {
  const InventoryReportForSMWeb({super.key});

  @override
  State<InventoryReportForSMWeb> createState() => _InventoryReportForSMWebState();
}

class _InventoryReportForSMWebState extends State<InventoryReportForSMWeb> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _loadMoreData();
    }
  }

  void _loadMoreData() {
    final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
    final filter = provider.selectedFilter;

    if (filter == 'Inventory In') {
      if (provider.hasMoreInventoryReports && !provider.isLoadingInventoryReports) {
        provider.getInventoryInOutReports(
          "Inventory In",
          isInitial: false,
          productId: provider.selectedProductInventoryIn,
          fromDate: provider.fromDateCurrentReportInventoryIn,
          toDate: provider.toDateCurrentReportInventoryIn,
        );
      }
    } else if (filter == 'Inventory Out') {
      if (provider.hasMoreInventoryReports && !provider.isLoadingInventoryReports) {
        provider.getInventoryInOutReports(
          "OUT",
          isInitial: false,
          productId: provider.selectedProductInventoryOut,
          fromDate: provider.fromDateCurrentReportInventoryOut,
          toDate: provider.toDateCurrentReportInventoryOut,
        );
      }
    } else if (filter == 'Route') {
      if (provider.hasMoreRouteDocs && !provider.isLoadingRouteReports) {
        provider.getRouteTransferReports(
          isRefresh: false,
          productId: provider.selectedRouteProduct,
          route: provider.selectedRouteForCurrentReport,
          fromDate: provider.fromDateCurrentReportRoute,
          toDate: provider.toDateCurrentReportRoute,
        );
      }
    } else if (filter == 'SalesExecutive') {
      if (provider.hasMoreExecutiveDocs && !provider.isLoadingExecutiveReports) {
        provider.getExecutiveTransferReports(
          isInitial: false,
          executive: provider.selectedExecutiveForCurrentReport,
          productId: provider.selectedSalesExecutiveProduct,
          fromDate: provider.fromDateExecutiveReport,
          toDate: provider.toDateExecutiveReport,
        );
      }
    } else if (filter == 'Warehouse') {
      if (provider.hasMoreWareHouseReports && !provider.isLoadingWareHouseReports) {
        provider.getWareHouseTransferReports(
          isInitial: false,
          productId: provider.selectedWarehouseProduct,
          fromDate: provider.fromDateCurrentReportWareHouse,
          toDate: provider.toDateCurrentReportWareHouse,
        );
      }
    }
  }

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Date',
    'Time',
    'Particulars',
    'Inventory In',
    'Inventory Out',
    // 'Balance'
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
  ];
  List<String> inventoryInColumns = [
    'Date',
    'Time',
    'Particulars',
    'Products',
    'Count',
    // 'Balance'
  ];
  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'Particulars',
    'Products',
    'Count',
    // 'Balance'
  ];
  List<String> routeColumns = [
    'Date',
    'Time',
    'Routes',
    'Products',
    'Loaded',
    'Unloaded',
    // 'Balance'
  ];

  List<String> executiveColumns = [
    'Date',
    'Time',
    'Executive',
    'Products',
    'Loaded',
    'Unloaded',
    // 'Balance'
  ];

  List<String> wareHouseColumns = [
    'Date',
    'Time',
    'Particulars',
    'Products',
    'Loaded',
    'Unloaded',
    // 'Balance'
  ];

  Widget _buildDataTable(List<String> columns, List<List<String>> rows, BuildContext context, {bool isAllSection = false}) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;
    List<List<String>> sortedRows = List.from(rows);

    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: tableWidth,
          ),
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
                columnSpacing: 2,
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
                          color: black1111,
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  ...columns.map((column) => DataColumn(
                    label: Text(
                      column,
                      style: const TextStyle(
                          color: black1111,
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    ),
                  )),
                ],
                rows: List.generate(
                  sortedRows.length,
                  (index) {
                    final currentRow = sortedRows[index];
                    final rowLength = currentRow.length;

                    String docIndex = '';
                    if (rowLength > 7) {
                      docIndex = currentRow[7];
                    } else if (rowLength > 6) {
                      docIndex = currentRow[6];
                    } else {
                      print('Debug: No DocIndex available for this row');
                    }

                    int serialNumber = int.tryParse(docIndex) ?? 1;

                    bool isFirstRowOfGroup = index == 0;
                    if (index > 0 && docIndex.isNotEmpty) {
                      final previousRow = sortedRows[index - 1];
                      String previousDocIndex = '';
                      if (previousRow.length > 7) {
                        previousDocIndex = previousRow[7];
                      } else if (previousRow.length > 6) {
                        previousDocIndex = previousRow[6];
                      }
                      isFirstRowOfGroup = docIndex != previousDocIndex;
                    }
                    return DataRow(
                      color: MaterialStateProperty.all(
                        serialNumber > 0
                            ? (serialNumber.isOdd ? Colors.white : whiteF5F5)
                            : (index.isEven ? Colors.white : whiteF5F5),
                      ),
                      cells: [
                        DataCell(Text(
                          isAllSection ? (index + 1).toString() : (isFirstRowOfGroup ? serialNumber.toString() : ''),
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        )),
                        ...List.generate(columns.length, (colIndex) {
                          String cellValue = '';

                          if (colIndex == 0) {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 0 ? currentRow[0] : '';
                          } else if (colIndex == 1) {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 1 ? currentRow[1] : '';
                          } else if (colIndex < rowLength) {
                            cellValue = currentRow[colIndex];
                          } else {
                            print('Debug: Column $colIndex - No data available (colIndex >= rowLength)');
                          }

                          return DataCell(Text(
                            cellValue,
                            style: const TextStyle(
                                color: Color(0xFF545454),
                                fontSize: 14,
                                fontWeight: FontWeight.w600),
                          ));
                        }),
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

  Widget _getTableForFilter(String filter, BuildContext context) {
    final value = Provider.of<StoreManagerWebProvider>(context, listen: false);
    switch (filter) {
      case 'Inventory In':
        return _buildDataTable(inventoryInColumns, value.inventoryInRows, context, isAllSection: false);
      case 'Inventory Out':
        return _buildDataTable(inventoryOutColumns, value.inventoryOutRows, context, isAllSection: false);
      case 'Route':
        return _buildDataTable(routeColumns, value.filteredRouteRows, context, isAllSection: false);
      case 'SalesExecutive':
        return _buildDataTable(executiveColumns, value.filteredExecutiveRows, context, isAllSection: false);
      case 'Warehouse':
        return _buildDataTable(wareHouseColumns, value.wareHouseRow, context, isAllSection: false);
      default:
        return _buildDataTable(allColumns, allRows, context, isAllSection: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Consumer<StoreManagerWebProvider>(
            builder: (context11, filterProvider, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Filter Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // 'All',
                          'Inventory In',
                          'Inventory Out',
                          'Route',
                          "SalesExecutive",
                          'Warehouse'
                        ].asMap().entries.map((entry) {
                          int index = entry.key;
                          String filter = entry.value;

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              onTap: () {
                                final value = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                    value.clearDateFiltersCurrentReportInventoryIn();
                                    value.clearDateFiltersCurrentReportInventoryOut();
                                    value.clearDropdownSelection();
                                    value.clearDate();


                                    // switch (index) {
                                    //   case 0: // All
                                    //     value.currentPage=1;
                                    //     value.allStoreTransferList.clear();
                                    //     value.allRows.clear();
                                    //     value.hasMore = true;
                                    //     value.loaderBool = false;
                                    //     value.lastDocument = null;
                                    //   value.fetchAllStoreTransferReport();
                                    //   value.calculateTotalPages();
                                    //     // value.getInventoryInOutReports("Inventory In");
                                    //     // value.getInventoryInOutReports("Inventory Out");
                                    //     // value.getRouteTransferReports();
                                    //     // value.getExecutiveTransferReports();
                                    //     // value.getWareHouseTransferReports();
                                    //     break;
                                    //   case 1: // Inventory In
                                    //     value.currentPage=1;
                                    //     value.getInventoryInOutReports("Inventory In");
                                    //     value.calculateTotalPagesInvetry('Inventory In');
                                    //     break;
                                    //   case 2: // Inventory Out
                                    //     value.currentPage=1;
                                    //     value.getInventoryInOutReports("OUT");
                                    //     value.calculateTotalPagesInvetry('OUT');
                                    //     break;
                                    //   case 3: // Route
                                    //     value.currentPage=1;
                                    //     value.getRouteTransferReports();
                                    //     value.calculateTotalPagesRouteReports();
                                    //     break;
                                    //   case 4: // SalesExecutive
                                    //     value.calculateTotalPagesExecutiveReports();
                                    //     value.getExecutiveTransferReports();
                                    //     break;
                                    //   case 5: // Warehouse
                                    //     value.calculateTotalPagesWareHouseReports();
                                    //     value.getWareHouseTransferReports();
                                    //     break;
                                    // }

                                    switch (index) {
                                      case 0: // Inventory In
                                        value.currentPage = 1;
                                        value.getInventoryInOutReports("Inventory In",page:1,isInitial:true,);
                                        value.calculateTotalPagesInventory('Inventory In');
                                        break;
                                      case 1: // Inventory Out
                                        value.currentPage = 1;
                                        value.getInventoryInOutReports("OUT",page:1,isInitial:true,);
                                        value.calculateTotalPagesInventory('OUT');
                                        break;
                                      case 2: // Route
                                        value.currentPage = 1;
                                        value.getRouteTransferReports(isRefresh:true,page:1,fromDate: value.fromDateCurrentReportRoute??DateTime.now(),toDate: value.toDateCurrentReportRoute??DateTime.now());
                                        value.calculateTotalPagesRouteReports(fromDate: value.fromDateCurrentReportRoute??DateTime.now(),toDate: value.toDateCurrentReportRoute??DateTime.now());
                                        break;
                                      case 3: // SalesExecutive
                                        value.calculateTotalPagesExecutiveReports(
                                          executive: value.selectedExecutiveForCurrentReport,
                                          fromDate: value.fromDateExecutiveReport,
                                          toDate: value.toDateExecutiveReport,
                                        );
                                        value.getExecutiveTransferReports(
                                          page: 1,
                                          isInitial: true,
                                        );
                                        break;
                                      case 4: // Warehouse
                                        value.calculateTotalPagesWareHouseReports();
                                        value.getWareHouseTransferReports();
                                        break;
                                    }

                                    filterProvider.setSelectedFilter(filter);
                                    print('RJEKERKF');
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.only(top: 8, bottom: 8, left: 16, right: 16),
                                    decoration: BoxDecoration(
                                      color: filterProvider.selectedFilter == filter
                                          ? const Color(0xFF3F9DE0)
                                          : Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 6,
                                          spreadRadius: -0.25,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/petBottles/inventoryIcon.png",
                                          scale: 3.5,
                                          color: filterProvider.selectedFilter == filter
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                        sizedBoxWT8,
                                        Text(
                                          filter,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: filterProvider.selectedFilter == filter
                                                ? Colors.white
                                                : Colors.black,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                        ),
                      ),
                    ),
                    sizedBoxHT10,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              if (filterProvider.selectedFilter == 'Route') ...[
                                SizedBox(
                                  width: 164,
                                  child: RouteSelectionWidget(width: 800),
                                ),
                                sizedBoxWT10,
                              ],

                              // Date fields - always show
                              // if (filterProvider.selectedFilter != 'All') ...[
                              //   SizedBox(
                              //     width: 164,
                              //     child: _buildDateFieldCurrentReport('From Date', true, context),
                              //   ),
                              //   sizedBoxWT10,
                              //   SizedBox(
                              //     width: 164,
                              //     child: _buildDateFieldCurrentReport('To Date', false, context),
                              //   ),
                              // ],
                                SizedBox(
                                  width: 164,
                                  child: _buildDateFieldCurrentReport('From Date', true, context),
                                ),
                                sizedBoxWT10,
                                SizedBox(
                                  width: 164,
                                  child: _buildDateFieldCurrentReport('To Date', false, context),
                                ),
                              sizedBoxWT30,

                              Expanded(
                                  child: productDropDown("Select Product")
                              ),
                              sizedBoxWT10,

                              // Executive dropdown - only show for SalesExecutive filter
                              if (Provider.of<StoreManagerWebProvider>(context).selectedFilter == 'SalesExecutive')
                                Expanded(
                                  child: _buildExecutiveDropdown("Select Executive", context),
                                ),
                              sizedBoxWT10,

                              InkWell(
                                onTap: () {
                                  final productProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                  final dateProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                  dateProvider.clearDateFiltersCurrentReportInventoryIn();
                                  dateProvider.clearDateFiltersCurrentReportInventoryOut();
                                  dateProvider.clearDateFiltersCurrentReportRoute();
                                  dateProvider.clearDateFiltersCurrentReportWareHouse();
                                  dateProvider.clearAllTransferDateFilters();
                                  dateProvider.clearDateFiltersExecutiveReport();
                                  productProvider.clearDropdownSelection();

                                  productProvider.selectType('');
                                  productProvider.routeController?.clear();
                                  productProvider.setSelectedFilter('Inventory In');
                                  productProvider.getInventoryInOutReports("Inventory In",page: 1,isInitial: true);
                                  dateProvider.calculateTotalPagesInventory('Inventory In',
                                    fromDate: dateProvider.fromDateCurrentReportInventoryIn,
                                    toDate: dateProvider.toDateCurrentReportInventoryIn,
                                  );
                                  // productProvider.getInventoryInOutReports("OUT",page: 1,isInitial: true);
                                  // productProvider.getRouteTransferReports(page: 1,isRefresh: true);
                                  // productProvider.getExecutiveTransferReports(page: 1,isInitial: true);
                                  // productProvider.getWareHouseTransferReports();
                                  productProvider. allStoreTransferList.clear();
                                  productProvider. allRows.clear();
                                  productProvider. calculateTotalPages();
                                  // productProvider.fetchAllStoreTransferReport();
                                  productProvider.applyAllFilters();


                                },
                                child: Container(
                                  width: 50,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blue3F9D,
                                  ),
                                  child: Icon(
                                    Icons.replay,
                                    size: 30,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT20,
                    // Padding(
                    //   padding: const EdgeInsets.all(16),
                    //   child: Row(
                    //     children: [
                    //       SizedBox(
                    //         width: 254,
                    //         child:
                    //             _buildBalanceCard('Opening Balance', '2,152'),
                    //       ),
                    //       sizedBoxWT10,
                    //       SizedBox(
                    //         width: 254,
                    //         child:
                    //             _buildBalanceCard('Closing Balance', '2,000'),
                    //       ),
                    //     ],
                    //   ),
                    // ),

                    // Data Table
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _getTableForFilter(
                            filterProvider.selectedFilter, context),
                      ),
                    ),
                    // Loading indicator when fetching more data
                    Consumer<StoreManagerWebProvider>(
                      builder: (context, provider, child) {
                        bool isLoading = false;
                        final filter = provider.selectedFilter;
                        if (filter == 'Inventory In' || filter == 'Inventory Out') {
                          isLoading = provider.isLoadingInventoryReports;
                        } else if (filter == 'Route') {
                          isLoading = provider.isLoadingRouteReports;
                        } else if (filter == 'SalesExecutive') {
                          isLoading = provider.isLoadingExecutiveReports;
                        } else if (filter == 'Warehouse') {
                          isLoading = provider.isLoadingWareHouseReports;
                        }

                        if (isLoading) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        return const SizedBox(height: 20);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );
  }




  Widget _buildDateFieldCurrentReport(String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final dateProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
        final productProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);

        DateTime initialDate;
        DateTime finalDate;
        DateTime firstDate = DateTime(2000);
        DateTime lastDate = DateTime.now();

        print(productProvider.selectedFilter+' KFJERFERKF ');
        // Handle initialDate based on the currently selected filter
        if (productProvider.selectedFilter == "SalesExecutive") {
          if (isFromDate) {
            initialDate = dateProvider.fromDateExecutiveReport ?? DateTime.now();
          } else {
            initialDate = dateProvider.toDateExecutiveReport ?? DateTime.now();
          }
        }
        else if (productProvider.selectedFilter == "Warehouse") {
          if (isFromDate) {
            initialDate = dateProvider.fromDateCurrentReportWareHouse ?? DateTime.now();
          } else {
            initialDate = dateProvider.toDateCurrentReportWareHouse ?? DateTime.now();
          }
        }
        else if (productProvider.selectedFilter == "Route") {
          if (isFromDate) {
            initialDate = dateProvider.fromDateCurrentReportRoute ?? DateTime.now();
          } else {
            initialDate = dateProvider.toDateCurrentReportRoute ?? DateTime.now();
          }
        }
        else if (productProvider.selectedFilter == "Inventory In") {
          if (isFromDate) {
            initialDate = dateProvider.fromDateCurrentReportInventoryIn ?? DateTime.now();
          } else {
            initialDate = dateProvider.toDateCurrentReportInventoryIn ?? DateTime.now();
          }
        }
        else if (productProvider.selectedFilter == "Inventory Out") {
          if (isFromDate) {
            initialDate = dateProvider.fromDateCurrentReportInventoryOut ?? DateTime.now();
          } else {
            initialDate = dateProvider.toDateCurrentReportInventoryOut ?? DateTime.now();
          }
        }
        else {
          initialDate = DateTime.now();
        }
        if (!isFromDate) {
          DateTime? fromDate;
          if (productProvider.selectedFilter == "SalesExecutive") {
            fromDate = dateProvider.fromDateExecutiveReport;
          } else if (productProvider.selectedFilter == "Warehouse") {
            fromDate = dateProvider.fromDateCurrentReportWareHouse;
          } else if (productProvider.selectedFilter == "Route") {
            fromDate = dateProvider.fromDateCurrentReportRoute;
          } else if (productProvider.selectedFilter == "Inventory In") {
            fromDate = dateProvider.fromDateCurrentReportInventoryIn;
          } else if (productProvider.selectedFilter == "Inventory Out") {
            fromDate = dateProvider.fromDateCurrentReportInventoryOut;
          }

          if (fromDate != null) {
            firstDate = fromDate;
          }
        }


        if (initialDate.isAfter(lastDate)) {
          initialDate = lastDate;
        }
        if (initialDate.isBefore(firstDate)) {
          initialDate = firstDate;
        }

        DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );

        if (selectedDate != null) {
          if (productProvider.selectedFilter == "SalesExecutive") {
            if (isFromDate) {
              dateProvider.setFromDateExecutiveReport(selectedDate);
            } else {
              dateProvider.setToDateExecutiveReport(selectedDate);
              if (dateProvider.fromDateExecutiveReport != null &&
                  dateProvider.toDateExecutiveReport != null) {
                dateProvider.calculateTotalPagesExecutiveReports(
                  executive: dateProvider.selectedExecutiveForCurrentReport,
                  fromDate: dateProvider.fromDateExecutiveReport,
                  toDate: selectedDate,
                );
                await dateProvider.getExecutiveTransferReports(
                  page: 1,
                  isInitial: true,
                  executive: dateProvider.selectedExecutiveForCurrentReport,
                  productId: dateProvider.selectedSalesExecutiveProduct,
                  fromDate: dateProvider.fromDateExecutiveReport,
                  toDate: dateProvider.toDateExecutiveReport,
                );
              }
            }
        } else if (productProvider.selectedFilter == "Warehouse") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReportWareHouse(selectedDate);
            } else {
              dateProvider.setToDateCurrentReportWareHouse(selectedDate);
              if (dateProvider.fromDateCurrentReportWareHouse != null &&
                  dateProvider.toDateCurrentReportWareHouse != null) {
                await dateProvider.getWareHouseTransferReports(
                  productId: dateProvider.selectedWarehouseProduct,
                  fromDate: dateProvider.fromDateCurrentReportWareHouse,
                  toDate: dateProvider.toDateCurrentReportWareHouse,
                );
              }
            }
          } else if (productProvider.selectedFilter == "Route") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReportRoute(selectedDate);
            } else {
              dateProvider.setToDateCurrentReportRoute(selectedDate);
              if (dateProvider.fromDateCurrentReportRoute != null &&
                  dateProvider.toDateCurrentReportRoute != null) {

                dateProvider.calculateTotalPagesRouteReports(
                  productId: dateProvider.selectedRouteProduct,
                  route: dateProvider.selectedRoute,
                  fromDate: dateProvider.fromDateCurrentReportRoute??DateTime.now(),
                  toDate: dateProvider.toDateCurrentReportRoute??DateTime.now(),);
                await dateProvider.getRouteTransferReports(
                  isRefresh: true,
                  page: 1,
                  route: dateProvider.selectedRoute,
                  productId: dateProvider.selectedRouteProduct,
                  fromDate: dateProvider.fromDateCurrentReportRoute??DateTime.now(),
                  toDate: selectedDate??DateTime.now(),
                );
              }
            }
          } else if (productProvider.selectedFilter == "Inventory In") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReport(selectedDate);
            } else {
              dateProvider.setToDateCurrentReportInventoryIn(selectedDate);
              if (dateProvider.fromDateCurrentReportInventoryIn != null &&
                  dateProvider.toDateCurrentReportInventoryIn != null) {
                dateProvider.calculateTotalPagesInventory('Inventory In',
                  fromDate: dateProvider.fromDateCurrentReportInventoryIn,
                  toDate: dateProvider.toDateCurrentReportInventoryIn,
                );
                await dateProvider.getInventoryInOutReports(
                  page: 1,
                  isInitial: true,
                  'Inventory In',
                  productId: dateProvider.selectedProductInventoryIn,
                  fromDate: dateProvider.fromDateCurrentReportInventoryIn,
                  toDate: dateProvider.toDateCurrentReportInventoryIn,
                );
              }
            }
          } else if (productProvider.selectedFilter == "Inventory Out") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReportInventoryOut(selectedDate);

            } else {
              dateProvider.setToDateCurrentReportInventoryOut(selectedDate);
              if (dateProvider.fromDateCurrentReportInventoryOut != null &&
                  dateProvider.toDateCurrentReportInventoryOut != null) {
                dateProvider.calculateTotalPagesInventory('OUT',
                  fromDate: dateProvider.fromDateCurrentReportInventoryOut,
                  toDate: dateProvider.toDateCurrentReportInventoryOut,
                );
                await dateProvider.getInventoryInOutReports(
                  page: 1,
                  isInitial: true,
                  'OUT',
                  productId: dateProvider.selectedProductInventoryOut,
                  fromDate: dateProvider.fromDateCurrentReportInventoryOut,
                  toDate: selectedDate,
                );
              }
            }
          } else if (productProvider.selectedFilter == "All") {
            if (isFromDate) {
              dateProvider.setAllTransferFromDate(selectedDate);
            } else {
              dateProvider.setAllTransferToDate(selectedDate);
            }
          }


          if (productProvider.selectedFilter == "SalesExecutive") {
            print("herer11");
            if (dateProvider.fromDateExecutiveReport != null && dateProvider.toDateExecutiveReport != null) {
              dateProvider.calculateTotalPagesExecutiveReports(
                executive: dateProvider.selectedExecutiveForCurrentReport,
                fromDate: dateProvider.fromDateExecutiveReport,
                toDate: dateProvider.toDateExecutiveReport,
              );
              await dateProvider.getExecutiveTransferReports(
                page: 1,
                isInitial: true,
                executive: dateProvider.selectedExecutiveForCurrentReport,
                productId: dateProvider.selectedSalesExecutiveProduct,
                fromDate: dateProvider.fromDateExecutiveReport,
                toDate: dateProvider.toDateExecutiveReport,
              );
              // dateProvider.applyExecutiveReportFilters();
            }
          } else if (productProvider.selectedFilter == "Route") {
            if (dateProvider.fromDateCurrentReportRoute != null && dateProvider.toDateCurrentReportRoute != null) {
              dateProvider.applyRouteReportFilters();
            }
          } else {
            dateProvider.applyAllFilters();
          }
        }
      },
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, dateProvider, child) {
          String displayText = label;
          final dateFormatter = DateFormat('dd/MM/yyyy');
          final productProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);

          // Display the appropriate date based on the selected filter
          if (productProvider.selectedFilter == "SalesExecutive") {
            if (isFromDate && dateProvider.fromDateExecutiveReport != null) {
              displayText = dateFormatter.format(dateProvider.fromDateExecutiveReport!);
            } else if (!isFromDate && dateProvider.toDateExecutiveReport != null) {
              displayText = dateFormatter.format(dateProvider.toDateExecutiveReport!);
            }
          } else if (productProvider.selectedFilter == "Warehouse") {
            if (isFromDate && dateProvider.fromDateCurrentReportWareHouse != null) {
              displayText = dateFormatter.format(dateProvider.fromDateCurrentReportWareHouse!);
            } else if (!isFromDate && dateProvider.toDateCurrentReportWareHouse != null) {
              displayText = dateFormatter.format(dateProvider.toDateCurrentReportWareHouse!);
            }
          } else if (productProvider.selectedFilter == "Route") {
            if (isFromDate && dateProvider.fromDateCurrentReportRoute != null) {
              displayText = dateFormatter.format(dateProvider.fromDateCurrentReportRoute!);
            } else if (!isFromDate && dateProvider.toDateCurrentReportRoute != null) {
              displayText = dateFormatter.format(dateProvider.toDateCurrentReportRoute!);
            }
          } else if (productProvider.selectedFilter == "Inventory In") {
            if (isFromDate && dateProvider.fromDateCurrentReportInventoryIn != null) {
              displayText = dateFormatter.format(dateProvider.fromDateCurrentReportInventoryIn!);
            } else if (!isFromDate && dateProvider.toDateCurrentReportInventoryIn != null) {
              displayText = dateFormatter.format(dateProvider.toDateCurrentReportInventoryIn!);
            }
          } else if (productProvider.selectedFilter == "Inventory Out") {
            if (isFromDate && dateProvider.fromDateCurrentReportInventoryOut != null) {
              displayText = dateFormatter.format(dateProvider.fromDateCurrentReportInventoryOut!);
            } else if (!isFromDate && dateProvider.toDateCurrentReportInventoryOut != null) {
              displayText = dateFormatter.format(dateProvider.toDateCurrentReportInventoryOut!);
            }
          } else if (productProvider.selectedFilter == "All") {
            if (isFromDate && dateProvider.transferAlReporFromDate != null) {
              displayText = dateFormatter.format(dateProvider.transferAlReporFromDate!);
            } else if (!isFromDate && dateProvider.transferAlReporToDate != null) {
              displayText = dateFormatter.format(dateProvider.transferAlReporToDate!);
            }
          }

          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined, size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
      ),
    );
  }






  // SaleseExecutive.....
  Widget _buildExecutiveDropdown(String hint, BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {

        final uniqueExecutives =
        provider.salesExecutiveNames.toSet().toList();

        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: uniqueExecutives.contains(
                  provider.selectedExecutiveForCurrentReport)
                  ? provider.selectedExecutiveForCurrentReport
                  : null,

              hint: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  hint,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
              ),

              items: uniqueExecutives.map((executive) {
                return DropdownMenuItem<String>(
                  value: executive,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(executive),
                  ),
                );
              }).toList(),

              onChanged: (value) {
                provider.setSelectedForCurrentExecutiveReport(value!);
                // provider.applyExecutiveReportFilters();
                provider.calculateTotalPagesExecutiveReports(
                  executive: provider.selectedExecutiveForCurrentReport,
                  fromDate: provider.fromDateExecutiveReport,
                  toDate: provider.toDateExecutiveReport,
                );
                provider.getExecutiveTransferReports(
                  page: 1,
                  isInitial: true,
                  executive: provider.selectedExecutiveForCurrentReport,
                  productId: provider.selectedSalesExecutiveProduct,
                  fromDate: provider.fromDateExecutiveReport,
                  toDate: provider.toDateExecutiveReport,
                );
              },

              isExpanded: true,

              icon: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
        );
      },
    );
  }




  // Widget productDropDown(String hint) {
  //   return Consumer<StoreManagerWebProvider>(
  //     builder: (context, productProvider, child) {
  //       // Determine selected value based on the selected filter
  //       String? selectedValue;
  //       switch (productProvider.selectedFilter) {
  //         case 'Inventory In':
  //           selectedValue = productProvider.selectedProductInventoryIn;
  //           break;
  //         case 'Inventory Out':
  //           selectedValue = productProvider.selectedProductInventoryOut;
  //           break;
  //         case 'Route':
  //           selectedValue = productProvider.selectedRouteProduct;
  //           break;
  //         case 'SalesExecutive':
  //           selectedValue = productProvider.selectedSalesExecutiveProduct;
  //           break;
  //         case 'Warehouse':
  //           selectedValue = productProvider.selectedWarehouseProduct;
  //           break;
  //         case 'All':
  //           selectedValue = productProvider.selectedProductAllTransfer;
  //           break;
  //         default:
  //           selectedValue = null;
  //       }
  //
  //       return Container(
  //         height: 50, // Consistent height
  //         decoration: BoxDecoration(
  //           border: Border.all(color: Colors.grey.shade300),
  //           borderRadius: BorderRadius.circular(8),
  //         ),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton<String>(
  //             value: selectedValue, // Selected value dynamically updates
  //             hint: Padding(
  //               padding: const EdgeInsets.only(left: 12), // Left padding
  //               child: Text(
  //                 hint,
  //                 style: TextStyle(
  //                   color: Colors.grey.shade600,
  //                   fontSize: 14,
  //                 ),
  //               ),
  //             ),
  //             items: productProvider.allProducts.map((product) {
  //               print('selected Product for filtter: ${product.productName}, ID: ${product.productId}');
  //               return DropdownMenuItem<String>(
  //                 value: product.productId,
  //                 child: Padding(
  //                   padding: const EdgeInsets.only(left: 12), // Left padding for text
  //                   child: Text(product.productName),
  //                 ),
  //               );
  //             }).toList(),
  //             onChanged: (value) async {
  //               switch (productProvider.selectedFilter) {
  //                 case 'Inventory In':
  //                   productProvider.setSelectedProductInventoryIn(value!);
  //                   productProvider.getInventoryInOutReports('Inventory In', productId: value);
  //                   break;
  //                 case 'Inventory Out':
  //                   productProvider.setSelectedProductInventoryOut(value!);
  //                   productProvider.getInventoryInOutReports('OUT', productId: value);
  //                   break;
  //                 case 'Route':
  //                   productProvider.setSelectedRouteProduct(value!);
  //                   if (productProvider.routeRows.isEmpty) {
  //
  //                     await productProvider.getRouteTransferReports(
  //                       productId: value,
  //                       fromDate: productProvider.fromDateCurrentReportRoute,
  //                       toDate: productProvider.toDateCurrentReportRoute,
  //                     );
  //                   } else {
  //
  //                     productProvider.applyRouteReportFilters();
  //                   }
  //                   break;
  //                 case 'SalesExecutive':
  //                   productProvider.setSelectedSalesExecutiveProduct(value!);
  //                   productProvider.applyExecutiveReportFilters();
  //                   break;
  //                 case 'Warehouse':
  //                   productProvider.setSelectedWarehouseProduct(value!);
  //                   productProvider.getWareHouseTransferReports(productId: value);
  //                   break;
  //                 case 'All':
  //                   // print('Dropdown selected value: $value');
  //                   // print('All products: ${productProvider.allProducts.map((p) => '${p.productId}: ${p.productName}').toList()}');
  //                   // print('Before filter - allRows length: ${productProvider.allRows.length}');
  //                   final selectedProduct = productProvider.allProducts.firstWhere(
  //                         (product) => product.productId == value,
  //                   );
  //                   //
  //                   // print('Selected product: ${selectedProduct.productName} (ID: ${selectedProduct.productId})');
  //                   // print(value.toString()+' KFMRKMFRKF  '+selectedProduct.productName);
  //                   productProvider.setSelectedAllTransfer(value!);
  //                   await  productProvider.fetchAllStoreTransferReportByProduct(value,selectedProduct.productName);
  //                   // print('After filter - allRows length: ${productProvider.allRows.length}');
  //                   productProvider.notifyListeners();
  //                   break;
  //               }
  //             },
  //             isExpanded: true,
  //             icon: const Padding(
  //               padding: EdgeInsets.only(right: 12),
  //               child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
  //             ),
  //             selectedItemBuilder: (BuildContext context) {
  //               return productProvider.allProducts.map((product) {
  //                 return Align(
  //                   alignment: Alignment.centerLeft, // Center-left alignment
  //                   child: Padding(
  //                     padding: const EdgeInsets.only(left: 12), // Left padding
  //                     child: Text(
  //                       product.productName,
  //                       style: TextStyle(
  //                         color: Colors.black,
  //                         fontSize: 14,
  //                       ),
  //                     ),
  //                   ),
  //                 );
  //               }).toList();
  //             },
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  Widget productDropDown(String hint) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, productProvider, child) {
        // Determine selected value based on the selected filter
        String? selectedValue;
        switch (productProvider.selectedFilter) {
          case 'Inventory In':
            selectedValue = productProvider.selectedProductInventoryIn;
            break;
          case 'Inventory Out':
            selectedValue = productProvider.selectedProductInventoryOut;
            break;
          case 'Route':
            selectedValue = productProvider.selectedRouteProduct;
            break;
          case 'SalesExecutive':
            selectedValue = productProvider.selectedSalesExecutiveProduct;
            break;
          case 'Warehouse':
            selectedValue = productProvider.selectedWarehouseProduct;
            break;
          case 'All':
            selectedValue = productProvider.selectedProductAllTransfer;
            break;
          default:
            selectedValue = null;
        }


        List<DropdownMenuItem<String>> dropdownItems = [
          DropdownMenuItem<String>(
            value: "All",
            child: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Text("All"),
            ),
          ),
          // Add all products
          ...productProvider.allProducts.map((product) {
            print('selected Product for filtter: ${product.productName}, ID: ${product.productId}');
            return DropdownMenuItem<String>(
              value: product.productId,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(product.productName),
              ),
            );
          }).toList(),
        ];

        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedValue,
              hint: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  hint,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
              ),
              items: dropdownItems,
              onChanged: (value) async {

                if (value == "All") {
                  productProvider.clearDropdownSelection();
                  if(productProvider.selectedFilter=='Inventory In'){
                    productProvider.calculateTotalPagesInventory('Inventory In',
                      fromDate: productProvider.fromDateCurrentReportInventoryIn,
                      toDate: productProvider.toDateCurrentReportInventoryIn,
                    );
                    productProvider.getInventoryInOutReports("Inventory In",page: 1,
                      fromDate: productProvider.fromDateCurrentReportInventoryIn,
                      toDate: productProvider.toDateCurrentReportInventoryIn,
                      isInitial: true,);
                  }else if(productProvider.selectedFilter=="Inventory Out"){
                    productProvider.calculateTotalPagesInventory('OUT',
                      fromDate: productProvider.fromDateCurrentReportInventoryOut,
                      toDate: productProvider.toDateCurrentReportInventoryOut,
                    );
                    productProvider.getInventoryInOutReports("OUT",page: 1,
                      fromDate: productProvider.fromDateCurrentReportInventoryOut,
                      toDate: productProvider.toDateCurrentReportInventoryOut,
                      isInitial: true,);
                  }else if(productProvider.selectedFilter=="SalesExecutive"){
                    productProvider.calculateTotalPagesExecutiveReports(
                      executive: productProvider.selectedExecutiveForCurrentReport,
                      fromDate: productProvider.fromDateExecutiveReport,
                      toDate: productProvider.toDateExecutiveReport,
                    );
                    productProvider.getExecutiveTransferReports(
                      page: 1,
                      isInitial: true,
                      executive: productProvider.selectedExecutiveForCurrentReport,
                      fromDate: productProvider.fromDateExecutiveReport,
                      toDate: productProvider.toDateExecutiveReport,
                    );
                  }else if(productProvider.selectedFilter=='Route'){
                    productProvider.calculateTotalPagesRouteReports(
                      route: productProvider.selectedRoute,
                      fromDate: productProvider.fromDateCurrentReportRoute??DateTime.now(),
                      toDate: productProvider.toDateCurrentReportRoute??DateTime.now(),);
                    productProvider.getRouteTransferReports(isRefresh:true,page: 1,
                      route: productProvider.selectedRoute,
                      fromDate: productProvider.fromDateCurrentReportRoute??DateTime.now(),
                      toDate: productProvider.toDateCurrentReportRoute??DateTime.now(),);
                  }else{
                    productProvider.getWareHouseTransferReports(
                      fromDate: productProvider.fromDateCurrentReportWareHouse,
                      toDate: productProvider.toDateCurrentReportWareHouse,
                    );
                  }
                  return;
                }

                // Handle individual product selection based on current filter
                switch (productProvider.selectedFilter) {
                  case 'Inventory In':
                    productProvider.setSelectedProductInventoryIn(value!);
                    productProvider.calculateTotalPagesInventory('Inventory In',
                      productId: value,
                      fromDate: productProvider.fromDateCurrentReportInventoryIn,
                      toDate: productProvider.toDateCurrentReportInventoryIn,
                    );
                    productProvider.getInventoryInOutReports('Inventory In',
                      productId: value,
                      page: 1,
                      isInitial: true,
                      fromDate: productProvider.fromDateCurrentReportInventoryIn,
                      toDate: productProvider.toDateCurrentReportInventoryIn,
                    );
                    break;
                  case 'Inventory Out':
                    productProvider.setSelectedProductInventoryOut(value!);
                    productProvider.calculateTotalPagesInventory('OUT',
                      productId: value,
                      fromDate: productProvider.fromDateCurrentReportInventoryOut,
                      toDate: productProvider.toDateCurrentReportInventoryOut,
                    );
                    productProvider.getInventoryInOutReports('OUT',
                      productId: value,
                      page: 1,
                      isInitial: true,
                      fromDate: productProvider.fromDateCurrentReportInventoryOut,
                      toDate: productProvider.toDateCurrentReportInventoryOut,);
                    break;
                  case 'Route':
                    productProvider.setSelectedRouteProduct(value!);
                    // if (productProvider.routeRows.isNotEmpty) {
                    productProvider.calculateTotalPagesRouteReports(
                      productId: value,
                      route: productProvider.selectedRoute,
                      fromDate: productProvider.fromDateCurrentReportRoute??DateTime.now(),
                      toDate: productProvider.toDateCurrentReportRoute??DateTime.now(),);
                       productProvider.getRouteTransferReports(
                        isRefresh:true,
                        page: 1,
                        productId: value,
                        route: productProvider.selectedRoute,
                        fromDate: productProvider.fromDateCurrentReportRoute??DateTime.now(),
                        toDate: productProvider.toDateCurrentReportRoute??DateTime.now(),
                      );
                    // } else {
                    //   productProvider.applyRouteReportFilters();
                    // }
                    break;
                  case 'SalesExecutive':
                    productProvider.setSelectedSalesExecutiveProduct(value!);
                    productProvider.calculateTotalPagesExecutiveReports(
                      productId: value,
                      executive: productProvider.selectedExecutiveForCurrentReport,
                      fromDate: productProvider.fromDateExecutiveReport,
                      toDate: productProvider.toDateExecutiveReport,
                    );
                    productProvider.getExecutiveTransferReports(
                      page: 1,
                      isInitial: true,
                      executive: productProvider.selectedExecutiveForCurrentReport,
                      productId: value,
                      fromDate: productProvider.fromDateExecutiveReport,
                      toDate: productProvider.toDateExecutiveReport,
                    );
                    // productProvider.applyExecutiveReportFilters();
                    break;
                  case 'Warehouse':
                    productProvider.setSelectedWarehouseProduct(value!);
                    productProvider.getWareHouseTransferReports(
                        productId: value,
                        fromDate: productProvider.
                        fromDateCurrentReportWareHouse,
                        toDate: productProvider.toDateCurrentReportWareHouse);
                    break;
                  case 'All':
                    final selectedProduct = productProvider.allProducts.firstWhere(
                          (product) => product.productId == value,
                    );
                    productProvider.setSelectedAllTransfer(value!);
                    await productProvider.fetchAllStoreTransferReportByProduct(value, selectedProduct.productName);
                    productProvider.notifyListeners();
                    break;
                }
              },
              isExpanded: true,
              icon: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ),
              selectedItemBuilder: (BuildContext context) {
                // Create selected item builder with "All" option
                List<Widget> selectedItems = [
                  // "All" option
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        "All",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  // All products
                  ...productProvider.allProducts.map((product) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Text(
                          product.productName,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ];
                return selectedItems;
              },
            ),
          ),
        );
      },
    );
  }



  Widget _buildBalanceCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: blueEDFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt600,
                  color: black1111,
                ),
              )),
          sizedBoxHT3,
          Text(value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: wt600,
                  color: black2129,
                ),
              )),
        ],
      ),
    );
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

    // Load routes only once when the widget initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
        String userRegion = provider.currentStaffDetails?.staffRegion ?? "";
        if (userRegion.isNotEmpty) {
          provider.loadRoutesForRegion(userRegion);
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
        border: Border.all(
          color: Colors.grey.withOpacity(0.23),
          width: 1,          
        ),
      ),
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutes.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutes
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
              final parentValue = Provider.of<StoreManagerWebProvider>(context, listen: false);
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
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Select Routes",
                  hintStyle: TextStyle(
                    color: grey5454,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: wt500,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedForStock.isEmpty
                      ? GestureDetector(
                    onTap: () => fieldFocusNode.requestFocus(),
                    child: const Icon(
                        Icons.keyboard_arrow_down,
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
              provider.calculateTotalPagesRouteReports(
                productId: provider.selectedRouteProduct,
                route: provider.selectedRoute,
                fromDate: provider.fromDateCurrentReportRoute??DateTime.now(),
                toDate: provider.toDateCurrentReportRoute??DateTime.now(),);
              provider.getRouteTransferReports(isRefresh:true,page: 1,
                productId: provider.selectedRouteProduct,
                route: selection,
                fromDate: provider.fromDateCurrentReportRoute??DateTime.now(),
                toDate: provider.toDateCurrentReportRoute??DateTime.now(),);
              // provider.applyRouteReportFilters();
              if(selection!=''){
                print(selection+' FMKERFR<FM ');
                provider.routeWiseFilterStoreTrasnferData(selection);
              }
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
          );
        },
      ),
    );
  }
}




