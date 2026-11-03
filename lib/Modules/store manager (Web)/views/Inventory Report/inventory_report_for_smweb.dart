import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/report_section_widgets.dart';


class InventoryReportForSMWeb extends StatefulWidget {
  final bool isFromGm;
  const InventoryReportForSMWeb({super.key, this.isFromGm = false});

  @override
  State<InventoryReportForSMWeb> createState() => _InventoryReportForSMWebState();
}

class _InventoryReportForSMWebState extends State<InventoryReportForSMWeb> {
  final ScrollController _scrollController = ScrollController();
  int rowsPerPage = 50;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
      if (widget.isFromGm && provider.regionNames.isEmpty) {
        await provider.getRegion();
      }
      if (widget.isFromGm) {
        await provider.fetchSalesExecutives(regionId: provider.selectedRegionId);
      } else {
        await provider.fetchSalesExecutives();
      }
      _changeRowsPerPage(rowsPerPage);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [20, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
        });
        _changeRowsPerPage(newValue);
      }
    });
  }

  void _changeRowsPerPage(int newRows) {
    final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
    provider.setReportRowsPerPage(newRows);
    final filter = provider.selectedFilter;
    if (filter == 'Inventory In') {
      provider.currentPage = 1;
      provider.calculateTotalPagesInventory(
        'Inventory In',
        limit: newRows,
        productId: provider.selectedProductInventoryIn,
        fromDate: provider.fromDateCurrentReportInventoryIn,
        toDate: provider.toDateCurrentReportInventoryIn,
      );
      provider.getInventoryInOutReports(
        "Inventory In",
        page: 1,
        limit: newRows,
        productId: provider.selectedProductInventoryIn,
        fromDate: provider.fromDateCurrentReportInventoryIn,
        toDate: provider.toDateCurrentReportInventoryIn,
        isInitial: true,
      );
    } else if (filter == 'Inventory Out') {
      provider.currentPage = 1;
      provider.calculateTotalPagesInventory(
        'OUT',
        limit: newRows,
        productId: provider.selectedProductInventoryOut,
        fromDate: provider.fromDateCurrentReportInventoryOut,
        toDate: provider.toDateCurrentReportInventoryOut,
      );
      provider.getInventoryInOutReports(
        "OUT",
        page: 1,
        limit: newRows,
        productId: provider.selectedProductInventoryOut,
        fromDate: provider.fromDateCurrentReportInventoryOut,
        toDate: provider.toDateCurrentReportInventoryOut,
        isInitial: true,
      );
    } else if (filter == 'Route') {
      provider.currentPageRoute = 1;
      provider.calculateTotalPagesRouteReports(
        limit: newRows,
        productId: provider.selectedRouteProduct,
        route: provider.selectedRoute,
        fromDate: provider.fromDateCurrentReportRoute ?? DateTime.now(),
        toDate: provider.toDateCurrentReportRoute ?? DateTime.now(),
      );
      provider.getRouteTransferReports(
        isRefresh: true,
        page: 1,
        limit: newRows,
        productId: provider.selectedRouteProduct,
        route: provider.selectedRoute,
        fromDate: provider.fromDateCurrentReportRoute ?? DateTime.now(),
        toDate: provider.toDateCurrentReportRoute ?? DateTime.now(),
      );
    } else if (filter == 'SalesExecutive') {
      provider.currentPageExecutive = 1;
      provider.calculateTotalPagesExecutiveReports(
        limit: newRows,
        productId: provider.selectedSalesExecutiveProduct,
        executive: provider.selectedExecutiveForCurrentReport,
        fromDate: provider.fromDateExecutiveReport,
        toDate: provider.toDateExecutiveReport,
      );
      provider.getExecutiveTransferReports(
        page: 1,
        limit: newRows,
        isInitial: true,
        executive: provider.selectedExecutiveForCurrentReport,
        productId: provider.selectedSalesExecutiveProduct,
        fromDate: provider.fromDateExecutiveReport,
        toDate: provider.toDateExecutiveReport,
      );
    } else if (filter == 'Warehouse') {
      provider.currentPageWareHouse = 1;
      provider.calculateTotalPagesWareHouseReports(limit: newRows);
      provider.getWareHouseTransferReports(
        limit: newRows,
        productId: provider.selectedWarehouseProduct,
        fromDate: provider.fromDateCurrentReportWareHouse,
        toDate: provider.toDateCurrentReportWareHouse,
        isInitial: true,
      );
    }
  }

  void _showAllCouponRangesDialog(BuildContext context, String couponName, List<String> ranges) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.confirmation_number_outlined, color: Color(0xFF6B21A8), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      couponName,
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: black1111),
                    ),
                    Text(
                      '${ranges.length} Serial / Book Ranges',
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: Container(
            width: 450,
            constraints: const BoxConstraints(maxHeight: 400),
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ranges.map((r) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E8FF),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: const Color(0xFFD8B4FE)),
                  ),
                  child: Text(
                    r,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF6B21A8),
                    ),
                  ),
                )).toList(),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close', style: GoogleFonts.poppins(color: blue3F9D, fontWeight: FontWeight.w600)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPaginationRow(StoreManagerWebProvider provider) {
    final filter = provider.selectedFilter;
    int currentPg = 1;
    int totalPgs = 1;
    ValueChanged<int> onPageChanged = (page) {};

    if (filter == 'Inventory In' || filter == 'Inventory Out') {
      totalPgs = provider.totalPageStoremanager > 0 ? provider.totalPageStoremanager : 1;
      currentPg = provider.currentPage.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToPageForInventoryReports(page);
      };
    } else if (filter == 'Route') {
      totalPgs = provider.totalPageRoute > 0 ? provider.totalPageRoute : 1;
      currentPg = provider.currentPageRoute.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToRoutePage(page);
      };
    } else if (filter == 'SalesExecutive') {
      totalPgs = provider.totalPageExecutive > 0 ? provider.totalPageExecutive : 1;
      currentPg = provider.currentPageExecutive.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToExecutivePage(page);
      };
    } else if (filter == 'Warehouse') {
      totalPgs = provider.totalPageWareHouse > 0 ? provider.totalPageWareHouse : 1;
      currentPg = provider.currentPageWareHouse.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToWareHousePage(page);
      };
    }

    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPgs,
      rowsPerPage: rowsPerPage,
      onPageChanged: onPageChanged,
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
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
  List<List<String>> allRows = [];
  List<String> get inventoryInColumns => widget.isFromGm
      ? [
          'Date',
          'Time',
          'Region',
          'Particulars',
          'Item Code',
          'Products', 
          'Count',
        ]
      : [
          'Date',
          'Time',
          'Particulars',
          'Item Code',
          'Products', 
          'Count',
        ];

  List<String> get inventoryOutColumns => widget.isFromGm
      ? [
          'Date',
          'Time',
          'Region',
          'Particulars',
          'Item Code',
          'Products', 
          'Count',
        ]
      : [
          'Date',
          'Time',
          'Particulars',
          'Item Code',
          'Products', 
          'Count',
        ];

  List<String> get routeColumns => widget.isFromGm
      ? [
          'Date',
          'Time',
          'Requested Staff Type',
          'Requested Staff Name',
          'Approved Date & Time',
          'Region',
          'Routes',
          'Item Code',
          'Products',
          'Loaded',
          'Unloaded',
          // 'Balance'
        ]
      : [
          'Date',
          'Time',
          'Routes',
          'Item Code',
          'Products',
          'Loaded',
          'Unloaded',
          // 'Balance'
        ];

  List<String> get executiveColumns => widget.isFromGm
      ? [
          'Date',
          'Time',
          'Requested Staff Type',
          'Requested Staff Name',
          'Approved Date & Time',
          'Region',
          'Executive',
          'Item Code',
          'Products',
          'Loaded',
          'Unloaded',
          // 'Balance'
        ]
      : [
          'Date',
          'Time',
          'Executive',
          'Item Code',
          'Products',
          'Loaded',
          'Unloaded',
          // 'Balance'
        ];

  List<String> get wareHouseColumns => widget.isFromGm
      ? [
          'Date',
          'Time',
          'Approved Date & Time',
          'Region',
          'Particulars',
          'Item Code',
          'Products',
          'Loaded',
          'Unloaded',
          // 'Balance'
        ]
      : [
          'Date',
          'Time',
          'Approved Date & Time',
          'Particulars',
          'Item Code',
          'Products',
          'Loaded',
          'Unloaded',
          // 'Balance'
        ];

  Widget _buildDataTable(List<String> columns, List<List<String>> rows, BuildContext context, {bool isAllSection = false, String filter = ''}) {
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
                horizontalMargin: 16,
                columnSpacing: 24,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
                dataRowMinHeight: 48,
                dataRowMaxHeight: double.infinity,
                horizontalMargin: 16,
                columnSpacing: 24,
                border: TableBorder.all(
                  color: Colors.white,
                  width: 1.5,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                columns: [
                  const DataColumn(
                    label: Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: Text(
                        'SL',
                        style: TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  ...columns.map((column) => DataColumn(
                    label: Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(
                        column,
                        style: const TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  )),
                ],
                rows: List.generate(
                  sortedRows.length,
                  (index) {
                    final currentRow = sortedRows[index];
                    final rowLength = currentRow.length;

                    String docIndex = currentRow.isNotEmpty ? currentRow.last : '';

                    int serialNumber = int.tryParse(docIndex) ?? 1;

                    bool isFirstRowOfGroup = index == 0;
                    if (index > 0 && docIndex.isNotEmpty) {
                      final previousRow = sortedRows[index - 1];
                      String previousDocIndex = previousRow.isNotEmpty ? previousRow.last : '';
                      isFirstRowOfGroup = docIndex != previousDocIndex;
                    }
                    return DataRow(
                      color: MaterialStateProperty.all(
                        serialNumber > 0
                            ? (serialNumber.isOdd ? Colors.white : whiteF5F5)
                            : (index.isEven ? Colors.white : whiteF5F5),
                      ),
                      cells: [
                        DataCell(Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Text(
                            isAllSection ? (index + 1).toString() : (isFirstRowOfGroup ? serialNumber.toString() : ''),
                            style: const TextStyle(
                                color: Color(0xFF545454),
                                fontSize: 14,
                                fontWeight: FontWeight.w600),
                          ),
                        )),
                        ...List.generate(columns.length, (colIndex) {
                          final column = columns[colIndex];
                          String cellValue = '';

                          if (column == 'Date') {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 0 ? currentRow[0] : '';
                          } else if (column == 'Time') {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 1 ? currentRow[1] : '';
                          } else if (column == 'Requested Staff Type') {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 2 ? (currentRow[2].trim().isNotEmpty ? currentRow[2] : '-') : '';
                          } else if (column == 'Requested Staff Name') {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 3 ? (currentRow[3].trim().isNotEmpty ? currentRow[3] : '-') : '';
                          } else if (column == 'Approved Staff Name') {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 4 ? (currentRow[4].trim().isNotEmpty ? currentRow[4] : '-') : '';
                          } else if (column == 'Approved Date & Time') {
                            if (filter == 'Warehouse' || rowLength == 11) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 2 ? currentRow[2] : '';
                            } else {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 5 ? currentRow[5] : '';
                            }
                          } else if (column == 'Region') {
                            if (filter == 'Inventory In' || filter == 'Inventory Out' || rowLength <= 9) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 2 ? (currentRow[2].trim().isNotEmpty ? currentRow[2] : '-') : '';
                            } else if (filter == 'Warehouse' || rowLength == 11) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 3 ? (currentRow[3].trim().isNotEmpty ? currentRow[3] : '-') : '';
                            } else {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 6 ? (currentRow[6].trim().isNotEmpty ? currentRow[6] : '-') : '';
                            }
                          } else if (column == 'Particulars') {
                            if (filter == 'Inventory In' || filter == 'Inventory Out' || rowLength <= 9) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 3 ? currentRow[3] : '';
                            } else if (filter == 'Warehouse' || rowLength == 11) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 4 ? currentRow[4] : '';
                            } else if (colIndex < rowLength) {
                              cellValue = currentRow[colIndex];
                            }
                          } else if (column == 'Count') {
                            cellValue = rowLength > 6 ? currentRow[6] : '';
                          } else if (filter == 'Warehouse' || rowLength == 11) {
                            switch (column) {
                              case 'Item Code':
                                cellValue = rowLength > 5 ? currentRow[5] : '';
                                break;
                              case 'Products':
                                cellValue = rowLength > 6 ? currentRow[6] : '';
                                break;
                              case 'Loaded':
                                cellValue = rowLength > 7 ? currentRow[7] : '';
                                break;
                              case 'Unloaded':
                                cellValue = rowLength > 8 ? currentRow[8] : '';
                                break;
                              default:
                                if (colIndex < rowLength) cellValue = currentRow[colIndex];
                                break;
                            }
                          } else if (filter == 'Inventory In' || filter == 'Inventory Out' || rowLength <= 9) {
                            switch (column) {
                              case 'Item Code':
                                cellValue = rowLength > 4 ? currentRow[4] : '';
                                break;
                              case 'Products':
                                cellValue = rowLength > 5 ? currentRow[5] : '';
                                break;
                              default:
                                if (colIndex < rowLength) cellValue = currentRow[colIndex];
                                break;
                            }
                          } else if (rowLength >= 12) {
                            switch (column) {
                              case 'Routes':
                              case 'Executive':
                                cellValue = rowLength > 7 ? currentRow[7] : '';
                                break;
                              case 'Item Code':
                                cellValue = rowLength > 8 ? currentRow[8] : '';
                                break;
                              case 'Products':
                                cellValue = rowLength > 9 ? currentRow[9] : '';
                                break;
                              case 'Loaded':
                                cellValue = rowLength > 10 ? currentRow[10] : '';
                                break;
                              case 'Unloaded':
                                cellValue = rowLength > 11 ? currentRow[11] : '';
                                break;
                              default:
                                if (colIndex < rowLength) cellValue = currentRow[colIndex];
                                break;
                            }
                          } else if (rowLength >= 11) {
                            switch (column) {
                              case 'Routes':
                              case 'Executive':
                                cellValue = rowLength > 6 ? currentRow[6] : '';
                                break;
                              case 'Item Code':
                                cellValue = rowLength > 7 ? currentRow[7] : '';
                                break;
                              case 'Products':
                                cellValue = rowLength > 8 ? currentRow[8] : '';
                                break;
                              case 'Loaded':
                                cellValue = rowLength > 9 ? currentRow[9] : '';
                                break;
                              case 'Unloaded':
                                cellValue = rowLength > 10 ? currentRow[10] : '';
                                break;
                              default:
                                if (colIndex < rowLength) cellValue = currentRow[colIndex];
                                break;
                            }
                          } else if (colIndex < rowLength) {
                            cellValue = currentRow[colIndex];
                          } else {
                            print('Debug: Column $colIndex - No data available (colIndex >= rowLength)');
                          }

                          Widget cellWidget;
                          if (cellValue.contains('|||')) {
                            final parts = cellValue.split('|||');
                            final name = parts[0];
                            final ranges = parts.length > 1
                                ? parts[1].split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList()
                                : <String>[];

                            final visibleRanges = ranges.length > 3 ? ranges.take(2).toList() : ranges;
                            final remainingCount = ranges.length - visibleRanges.length;

                            cellWidget = Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    name,
                                    style: const TextStyle(
                                        color: Color(0xFF545454),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  if (ranges.isNotEmpty) ...[
                                    const SizedBox(height: 3),
                                    Wrap(
                                      spacing: 4,
                                      runSpacing: 4,
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      children: [
                                        ...visibleRanges.map((r) => Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF3E8FF),
                                            borderRadius: BorderRadius.circular(4),
                                            border: Border.all(color: const Color(0xFFD8B4FE)),
                                          ),
                                          child: Text(
                                            r,
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFF6B21A8),
                                            ),
                                          ),
                                        )),
                                        if (remainingCount > 0)
                                          Tooltip(
                                            message: ranges.sublist(2).join('\n'),
                                            preferBelow: false,
                                            child: InkWell(
                                              onTap: () => _showAllCouponRangesDialog(context, name, ranges),
                                              borderRadius: BorderRadius.circular(4),
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFEDE9FE),
                                                  borderRadius: BorderRadius.circular(4),
                                                  border: Border.all(color: const Color(0xFF8B5CF6)),
                                                ),
                                                child: Text(
                                                  '+$remainingCount more',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w700,
                                                    color: const Color(0xFF5B21B6),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ],
                              ),
                            );
                          } else {
                            cellWidget = Text(
                              cellValue,
                              style: const TextStyle(
                                  color: Color(0xFF545454),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            );
                          }

                          return DataCell(Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: cellWidget,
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

  Widget _getTableForFilter(String filter, BuildContext context, [StoreManagerWebProvider? provider]) {
    final value = provider ?? Provider.of<StoreManagerWebProvider>(context);

    bool isLoading = false;
    switch (filter) {
      case 'Inventory In':
      case 'Inventory Out':
        isLoading = value.isLoadingInventoryReports;
        break;
      case 'Route':
        isLoading = value.isLoadingRouteReports;
        break;
      case 'SalesExecutive':
        isLoading = value.isLoadingExecutiveReports;
        break;
      case 'Warehouse':
        isLoading = value.isLoadingWareHouseReports;
        break;
    }

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: blue3F9D,
        ),
      );
    }

    List<List<String>> getFilteredRows(List<List<String>> rows) {
      return rows;
    }

    switch (filter) {
      case 'Inventory In':
        return _buildDataTable(inventoryInColumns, getFilteredRows(value.inventoryInRows), context, isAllSection: false, filter: filter);
      case 'Inventory Out':
        return _buildDataTable(inventoryOutColumns, getFilteredRows(value.inventoryOutRows), context, isAllSection: false, filter: filter);
      case 'Route':
        return _buildDataTable(routeColumns, getFilteredRows(value.filteredRouteRows), context, isAllSection: false, filter: filter);
      case 'SalesExecutive':
        return _buildDataTable(executiveColumns, getFilteredRows(value.filteredExecutiveRows), context, isAllSection: false, filter: filter);
      case 'Warehouse':
        return _buildDataTable(wareHouseColumns, getFilteredRows(value.wareHouseRow), context, isAllSection: false, filter: filter);
      default:
        return _buildDataTable(allColumns, getFilteredRows(allRows), context, isAllSection: false, filter: filter);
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
                                        value.getInventoryInOutReports("Inventory In", page: 1, limit: rowsPerPage, isInitial: true);
                                        value.calculateTotalPagesInventory('Inventory In', limit: rowsPerPage);
                                        break;
                                      case 1: // Inventory Out
                                        value.currentPage = 1;
                                        value.getInventoryInOutReports("OUT", page: 1, limit: rowsPerPage, isInitial: true);
                                        value.calculateTotalPagesInventory('OUT', limit: rowsPerPage);
                                        break;
                                      case 2: // Route
                                        value.currentPage = 1;
                                        value.getRouteTransferReports(isRefresh: true, page: 1, limit: rowsPerPage, fromDate: value.fromDateCurrentReportRoute ?? DateTime.now(), toDate: value.toDateCurrentReportRoute ?? DateTime.now());
                                        value.calculateTotalPagesRouteReports(limit: rowsPerPage, fromDate: value.fromDateCurrentReportRoute ?? DateTime.now(), toDate: value.toDateCurrentReportRoute ?? DateTime.now());
                                        break;
                                      case 3: // SalesExecutive
                                        if (value.salesExecutiveNames.isEmpty) {
                                          value.fetchSalesExecutives(regionId: widget.isFromGm ? value.selectedRegionId : null);
                                        }
                                        value.calculateTotalPagesExecutiveReports(
                                          limit: rowsPerPage,
                                          executive: value.selectedExecutiveForCurrentReport,
                                          fromDate: value.fromDateExecutiveReport,
                                          toDate: value.toDateExecutiveReport,
                                        );
                                        value.getExecutiveTransferReports(
                                          page: 1,
                                          limit: rowsPerPage,
                                          isInitial: true,
                                        );
                                        break;
                                      case 4: // Warehouse
                                        value.calculateTotalPagesWareHouseReports(limit: rowsPerPage);
                                        value.getWareHouseTransferReports(
                                          limit: rowsPerPage,
                                          productId: value.selectedWarehouseProduct,
                                          fromDate: value.fromDateCurrentReportWareHouse,
                                          toDate: value.toDateCurrentReportWareHouse,
                                          isInitial: true,
                                        );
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
                              if (widget.isFromGm) ...[
                                SizedBox(
                                  width: 164,
                                  child: Container(
                                    height: 50,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey.shade300),
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: Consumer<StoreManagerWebProvider>(
                                        builder: (context, provider, child) {
                                          return DropdownButton<String>(
                                            dropdownColor: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                            isExpanded: true,
                                            value: provider.selectedRegion.isEmpty ? null : provider.selectedRegion,
                                            hint: Padding(
                                              padding: const EdgeInsets.only(left: 12),
                                              child: Text(
                                                "Select Region",
                                                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                              ),
                                            ),
                                            items: [
                                              const DropdownMenuItem<String>(
                                                value: "All",
                                                child: Padding(
                                                  padding: EdgeInsets.only(left: 12),
                                                  child: Text("All Regions"),
                                                ),
                                              ),
                                              ...provider.regionNames.map((region) {
                                                return DropdownMenuItem<String>(
                                                  value: region,
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(left: 12),
                                                    child: Text(region),
                                                  ),
                                                );
                                              }).toList(),
                                            ],
                                            onChanged: (value) async {
                                              if (value != null) {
                                                provider.selectTypee(value == "All" ? "" : value);
                                                provider.clearDropdownSelection();
                                                await provider.fetchSalesExecutives(regionId: provider.selectedRegionId);
                                                _changeRowsPerPage(rowsPerPage);
                                              }
                                            },
                                          );
                                        }
                                      ),
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                              ],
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
                                  width: 200,
                                  child: _buildDateRangeFieldCurrentReport('Select Period', context),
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
                                onTap: () async {
                                  final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                  final filter = provider.selectedFilter;

                                  if (filter == 'Inventory In') {
                                    provider.currentPage = 1;
                                    provider.calculateTotalPagesInventory('Inventory In',
                                      limit: rowsPerPage,
                                      productId: provider.selectedProductInventoryIn,
                                      fromDate: provider.fromDateCurrentReportInventoryIn,
                                      toDate: provider.toDateCurrentReportInventoryIn,
                                    );
                                    await provider.getInventoryInOutReports("Inventory In",
                                      page: 1,
                                      limit: rowsPerPage,
                                      productId: provider.selectedProductInventoryIn,
                                      fromDate: provider.fromDateCurrentReportInventoryIn,
                                      toDate: provider.toDateCurrentReportInventoryIn,
                                      isInitial: true,
                                    );
                                  } else if (filter == 'Inventory Out') {
                                    provider.currentPage = 1;
                                    provider.calculateTotalPagesInventory('OUT',
                                      limit: rowsPerPage,
                                      productId: provider.selectedProductInventoryOut,
                                      fromDate: provider.fromDateCurrentReportInventoryOut,
                                      toDate: provider.toDateCurrentReportInventoryOut,
                                    );
                                    await provider.getInventoryInOutReports("OUT",
                                      page: 1,
                                      limit: rowsPerPage,
                                      productId: provider.selectedProductInventoryOut,
                                      fromDate: provider.fromDateCurrentReportInventoryOut,
                                      toDate: provider.toDateCurrentReportInventoryOut,
                                      isInitial: true,
                                    );
                                  } else if (filter == 'Route') {
                                    provider.currentPageRoute = 1;
                                    provider.calculateTotalPagesRouteReports(
                                      limit: rowsPerPage,
                                      productId: provider.selectedRouteProduct,
                                      route: provider.selectedRoute,
                                      fromDate: provider.fromDateCurrentReportRoute ?? DateTime.now(),
                                      toDate: provider.toDateCurrentReportRoute ?? DateTime.now(),
                                    );
                                    await provider.getRouteTransferReports(
                                      isRefresh: true,
                                      page: 1,
                                      limit: rowsPerPage,
                                      productId: provider.selectedRouteProduct,
                                      route: provider.selectedRoute,
                                      fromDate: provider.fromDateCurrentReportRoute ?? DateTime.now(),
                                      toDate: provider.toDateCurrentReportRoute ?? DateTime.now(),
                                    );
                                    if (provider.selectedRoute != '') {
                                      provider.routeWiseFilterStoreTrasnferData(provider.selectedRoute);
                                    }
                                  } else if (filter == 'SalesExecutive') {
                                    provider.currentPageExecutive = 1;
                                    provider.calculateTotalPagesExecutiveReports(
                                      limit: rowsPerPage,
                                      productId: provider.selectedSalesExecutiveProduct,
                                      executive: provider.selectedExecutiveForCurrentReport,
                                      fromDate: provider.fromDateExecutiveReport,
                                      toDate: provider.toDateExecutiveReport,
                                    );
                                    await provider.getExecutiveTransferReports(
                                      page: 1,
                                      limit: rowsPerPage,
                                      isInitial: true,
                                      executive: provider.selectedExecutiveForCurrentReport,
                                      productId: provider.selectedSalesExecutiveProduct,
                                      fromDate: provider.fromDateExecutiveReport,
                                      toDate: provider.toDateExecutiveReport,
                                    );
                                  } else if (filter == 'Warehouse') {
                                    provider.currentPageWareHouse = 1;
                                    provider.calculateTotalPagesWareHouseReports(limit: rowsPerPage);
                                    await provider.getWareHouseTransferReports(
                                      limit: rowsPerPage,
                                      productId: provider.selectedWarehouseProduct,
                                      fromDate: provider.fromDateCurrentReportWareHouse,
                                      toDate: provider.toDateCurrentReportWareHouse,
                                      isInitial: true,
                                    );
                                  }
                                },
                                child: Container(
                                  height: 50,
                                  padding: const EdgeInsets.symmetric(horizontal: 24),
                                  decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.search, color: whiteFFFF, size: 20),
                                      sizedBoxWT8,
                                      Text(
                                        "Search",
                                        style: TextStyle(
                                          color: whiteFFFF,
                                          fontWeight: wt600,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
                                  _changeRowsPerPage(rowsPerPage);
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
                              sizedBoxWT10,
                              Consumer<StoreManagerWebProvider>(
                                builder: (context, storeManagerPro, _) {
                                  return ExcelDownloadButton(
                                    isLoading: storeManagerPro
                                        .isDownloadingTransferReportExcel,
                                    onTap: () {
                                      storeManagerPro.downloadTransferReportExcel(
                                        isFromGm: widget.isFromGm,
                                        context: context,
                                      );
                                    },
                                  );
                                },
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
                            filterProvider.selectedFilter, context, filterProvider),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Pagination Footer
                    _buildPaginationRow(filterProvider),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
          ),
        ),
      );
  }




  Widget _buildDateRangeFieldCurrentReport(String label, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final dateProvider =
            Provider.of<StoreManagerWebProvider>(context, listen: false);
        final productProvider =
            Provider.of<StoreManagerWebProvider>(context, listen: false);

        DateTime? currentFrom;
        DateTime? currentTo;

        if (productProvider.selectedFilter == "SalesExecutive") {
          currentFrom = dateProvider.fromDateExecutiveReport;
          currentTo = dateProvider.toDateExecutiveReport;
        } else if (productProvider.selectedFilter == "Warehouse") {
          currentFrom = dateProvider.fromDateCurrentReportWareHouse;
          currentTo = dateProvider.toDateCurrentReportWareHouse;
        } else if (productProvider.selectedFilter == "Route") {
          currentFrom = dateProvider.fromDateCurrentReportRoute;
          currentTo = dateProvider.toDateCurrentReportRoute;
        } else if (productProvider.selectedFilter == "Inventory In") {
          currentFrom = dateProvider.fromDateCurrentReportInventoryIn;
          currentTo = dateProvider.toDateCurrentReportInventoryIn;
        } else if (productProvider.selectedFilter == "Inventory Out") {
          currentFrom = dateProvider.fromDateCurrentReportInventoryOut;
          currentTo = dateProvider.toDateCurrentReportInventoryOut;
        } else if (productProvider.selectedFilter == "All") {
          currentFrom = dateProvider.transferAlReporFromDate;
          currentTo = dateProvider.transferAlReporToDate;
        }

        PickerDateRange? pickedRange;

        await showDialog(
          barrierDismissible: false,
          context: context,
          builder: (dialogContext) {
            bool isManual = false;

            final startController = TextEditingController(
              text: currentFrom != null
                  ? "${currentFrom.day.toString().padLeft(2, '0')}/${currentFrom.month.toString().padLeft(2, '0')}/${currentFrom.year}"
                  : "",
            );
            final endController = TextEditingController(
              text: currentTo != null
                  ? "${currentTo.day.toString().padLeft(2, '0')}/${currentTo.month.toString().padLeft(2, '0')}/${currentTo.year}"
                  : "",
            );

            String? startError;
            String? endError;

            return StatefulBuilder(
              builder: (context, setDialogState) {
                void autoFormat(TextEditingController controller, String value) {
                  String digits = value.replaceAll('/', '');
                  if (digits.length > 8) digits = digits.substring(0, 8);

                  String formatted = '';
                  for (int i = 0; i < digits.length; i++) {
                    if (i == 2 || i == 4) formatted += '/';
                    formatted += digits[i];
                  }

                  if (formatted != controller.text) {
                    controller.value = TextEditingValue(
                      text: formatted,
                      selection:
                          TextSelection.collapsed(offset: formatted.length),
                    );
                  }
                }

                DateTime? parseDate(String text) {
                  try {
                    final parts = text.trim().split('/');
                    if (parts.length != 3) return null;
                    final day = int.parse(parts[0]);
                    final month = int.parse(parts[1]);
                    final year = int.parse(parts[2]);
                    if (month < 1 || month > 12) return null;
                    if (day < 1 || day > 31) return null;
                    if (year < 2000 || year > 2100) return null;
                    return DateTime(year, month, day);
                  } catch (_) {
                    return null;
                  }
                }

                return AlertDialog(
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isManual ? "Enter Dates" : "Select Period",
                        style: const TextStyle(fontSize: 16),
                      ),
                      IconButton(
                        icon: Icon(
                          isManual ? Icons.calendar_month : Icons.edit,
                          color: blue3F9D,
                        ),
                        onPressed: () {
                          setDialogState(() {
                            isManual = !isManual;
                            startError = null;
                            endError = null;
                          });
                        },
                      ), 
                    ],
                  ),
                  content: SizedBox(
                    height: 300,
                    width: 320,
                    child: isManual
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 20),
                              TextField(
                                controller: startController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: "From Date (DD/MM/YYYY)",
                                  hintText: "01/01/2025",
                                  errorText: startError,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onChanged: (value) {
                                  autoFormat(startController, value);
                                  setDialogState(() => startError = null);
                                },
                              ),
                              const SizedBox(height: 20),
                              TextField(
                                controller: endController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: "To Date (DD/MM/YYYY)",
                                  hintText: "30/01/2025",
                                  errorText: endError,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onChanged: (value) {
                                  autoFormat(endController, value);
                                  setDialogState(() => endError = null);
                                },
                              ),
                            ],
                          )
                        : SfDateRangePicker(
                            backgroundColor: Colors.white,
                            startRangeSelectionColor: blue3F9D,
                            endRangeSelectionColor: blue3F9D,
                            rangeSelectionColor: blue3F9D.withOpacity(0.15),
                            todayHighlightColor: blue3F9D,
                            selectionColor: blue3F9D,
                            headerStyle: const DateRangePickerHeaderStyle(
                              backgroundColor: Colors.white,
                              textStyle: TextStyle(
                                color: black1111,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            monthViewSettings: const DateRangePickerMonthViewSettings(
                              viewHeaderStyle: DateRangePickerViewHeaderStyle(
                                backgroundColor: Colors.white,
                              ),
                            ),
                            selectionMode: DateRangePickerSelectionMode.range,
                            initialSelectedRange: currentFrom != null && currentTo != null
                                ? PickerDateRange(currentFrom, currentTo)
                                : null,
                            minDate: DateTime(2020),
                            maxDate: DateTime.now(),
                            onSelectionChanged:
                                (DateRangePickerSelectionChangedArgs args) {
                              setDialogState(() {
                                pickedRange = args.value;
                              });
                            },
                          ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: grey5454, fontWeight: FontWeight.w600),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue3F9D,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () async {
                        DateTime? selectedStart;
                        DateTime? selectedEnd;

                        if (isManual) {
                          final start = parseDate(startController.text);
                          final end = parseDate(endController.text);

                          bool hasError = false;

                          if (start == null) {
                            setDialogState(
                                () => startError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (end == null) {
                            setDialogState(
                                () => endError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (!hasError && end!.isBefore(start!)) {
                            setDialogState(() =>
                                endError = "End date must be after start date");
                            hasError = true;
                          }
                          if (!hasError && start!.isAfter(DateTime.now())) {
                            setDialogState(() =>
                                startError = "Start date cannot be future date");
                            hasError = true;
                          }

                          if (hasError) return;

                          selectedStart = start;
                          selectedEnd = end;
                        } else {
                          if (pickedRange != null &&
                              pickedRange!.startDate != null) {
                            selectedStart = pickedRange!.startDate!;
                            selectedEnd = pickedRange!.endDate ?? selectedStart;
                          }
                        }

                        if (selectedStart != null && selectedEnd != null) {
                          Navigator.pop(dialogContext);

                          final filter = productProvider.selectedFilter;
                          if (filter == "SalesExecutive") {
                            dateProvider.setFromDateExecutiveReport(selectedStart);
                            dateProvider.setToDateExecutiveReport(selectedEnd);
                          } else if (filter == "Warehouse") {
                            dateProvider.setFromDateCurrentReportWareHouse(selectedStart);
                            dateProvider.setToDateCurrentReportWareHouse(selectedEnd);
                          } else if (filter == "Route") {
                            dateProvider.setFromDateCurrentReportRoute(selectedStart);
                            dateProvider.setToDateCurrentReportRoute(selectedEnd);
                          } else if (filter == "Inventory In") {
                            dateProvider.setFromDateCurrentReport(selectedStart);
                            dateProvider.setToDateCurrentReportInventoryIn(selectedEnd);
                          } else if (filter == "Inventory Out") {
                            dateProvider.setFromDateCurrentReportInventoryOut(selectedStart);
                            dateProvider.setToDateCurrentReportInventoryOut(selectedEnd);
                          } else if (filter == "All") {
                            dateProvider.setAllTransferFromDate(selectedStart);
                            dateProvider.setAllTransferToDate(selectedEnd);
                          }
                        }
                      },
                      child: const Text("OK", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, dateProvider, child) {
          final productProvider =
              Provider.of<StoreManagerWebProvider>(context, listen: false);

          DateTime? currentFrom;
          DateTime? currentTo;

          if (productProvider.selectedFilter == "SalesExecutive") {
            currentFrom = dateProvider.fromDateExecutiveReport;
            currentTo = dateProvider.toDateExecutiveReport;
          } else if (productProvider.selectedFilter == "Warehouse") {
            currentFrom = dateProvider.fromDateCurrentReportWareHouse;
            currentTo = dateProvider.toDateCurrentReportWareHouse;
          } else if (productProvider.selectedFilter == "Route") {
            currentFrom = dateProvider.fromDateCurrentReportRoute;
            currentTo = dateProvider.toDateCurrentReportRoute;
          } else if (productProvider.selectedFilter == "Inventory In") {
            currentFrom = dateProvider.fromDateCurrentReportInventoryIn;
            currentTo = dateProvider.toDateCurrentReportInventoryIn;
          } else if (productProvider.selectedFilter == "Inventory Out") {
            currentFrom = dateProvider.fromDateCurrentReportInventoryOut;
            currentTo = dateProvider.toDateCurrentReportInventoryOut;
          } else if (productProvider.selectedFilter == "All") {
            currentFrom = dateProvider.transferAlReporFromDate;
            currentTo = dateProvider.transferAlReporToDate;
          }

          final dateFormatter = DateFormat('dd/MM/yy');
          String displayText = label;
          if (currentFrom != null) {
            String start = dateFormatter.format(currentFrom);
            String end = currentTo != null
                ? dateFormatter.format(currentTo)
                : start;
            displayText = '$start - $end';
          }

          return Container(
            height: 50,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 12, 40, 12),
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: currentFrom != null
                          ? Colors.black
                          : Colors.grey.shade600,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined,
                      size: 20, color: Colors.black),
                ),
                if (currentFrom != null)
                  Positioned(
                    right: 12,
                    top: 12,
                    child: GestureDetector(
                      onTap: () async {
                        final filter = productProvider.selectedFilter;
                        if (filter == "SalesExecutive") {
                          dateProvider.clearDateFiltersExecutiveReport();
                          dateProvider.calculateTotalPagesExecutiveReports(
                            limit: rowsPerPage,
                            executive: dateProvider.selectedExecutiveForCurrentReport,
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getExecutiveTransferReports(
                            page: 1,
                            limit: rowsPerPage,
                            isInitial: true,
                            executive: dateProvider.selectedExecutiveForCurrentReport,
                            productId: dateProvider.selectedSalesExecutiveProduct,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Warehouse") {
                          dateProvider.clearDateFiltersCurrentReportWareHouse();
                          dateProvider.calculateTotalPagesWareHouseReports(limit: rowsPerPage);
                          await dateProvider.getWareHouseTransferReports(
                            limit: rowsPerPage,
                            productId: dateProvider.selectedWarehouseProduct,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Route") {
                          dateProvider.clearDateFiltersCurrentReportRoute();
                          dateProvider.calculateTotalPagesRouteReports(
                            limit: rowsPerPage,
                            productId: dateProvider.selectedRouteProduct,
                            route: dateProvider.selectedRoute,
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getRouteTransferReports(
                            isRefresh: true,
                            page: 1,
                            limit: rowsPerPage,
                            route: dateProvider.selectedRoute,
                            productId: dateProvider.selectedRouteProduct,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Inventory In") {
                          dateProvider.clearDateFiltersCurrentReportInventoryIn();
                          dateProvider.calculateTotalPagesInventory('Inventory In',
                            limit: rowsPerPage,
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getInventoryInOutReports(
                            page: 1,
                            limit: rowsPerPage,
                            isInitial: true,
                            'Inventory In',
                            productId: dateProvider.selectedProductInventoryIn,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Inventory Out") {
                          dateProvider.clearDateFiltersCurrentReportInventoryOut();
                          dateProvider.calculateTotalPagesInventory('OUT',
                            limit: rowsPerPage,
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getInventoryInOutReports(
                            page: 1,
                            limit: rowsPerPage,
                            isInitial: true,
                            'OUT',
                            productId: dateProvider.selectedProductInventoryOut,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "All") {
                          dateProvider.clearAllTransferDateFilters();
                        }

                        if (filter == "SalesExecutive") {
                          // ...
                        } else if (filter == "Route") {
                          dateProvider.applyRouteReportFilters();
                        } else {
                          dateProvider.applyAllFilters();
                        }
                      },
                      child:
                          const Icon(Icons.clear, size: 20, color: Colors.grey),
                    ),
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
        final uniqueExecutives = provider.salesExecutiveNames.toSet().toList();
        final selectedExec = provider.selectedExecutiveForCurrentReport ?? '';

        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: Autocomplete<String>(
            key: ValueKey('exec_${provider.selectedRegionId}_$selectedExec'),
            initialValue: TextEditingValue(text: selectedExec),
            optionsBuilder: (TextEditingValue textEditingValue) {
              return uniqueExecutives.where((String exec) => exec
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()));
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              return TextField(
                controller: fieldTextEditingController,
                focusNode: fieldFocusNode,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                  suffixIcon: fieldTextEditingController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            fieldTextEditingController.clear();
                            _handleExecutiveSelection('', provider);
                          },
                        )
                      : const Icon(Icons.search, size: 18),
                ),
                style: const TextStyle(fontSize: 14),
              );
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4.0,
                  color: Colors.white,
                  surfaceTintColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxHeight: 250,
                      maxWidth: 300,
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.all(8.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return InkWell(
                          onTap: () => onSelected(option),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            child: Text(
                              option,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
            onSelected: (String selection) {
              _handleExecutiveSelection(selection, provider);
            },
          ),
        );
      },
    );
  }

  void _handleExecutiveSelection(String val, StoreManagerWebProvider provider) {
    provider.setSelectedForCurrentExecutiveReport(val);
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
            selectedValue = productProvider.selectedProductInventoryIn ?? 'All';
            break;
          case 'Inventory Out':
            selectedValue = productProvider.selectedProductInventoryOut ?? 'All';
            break;
          case 'Route':
            selectedValue = productProvider.selectedRouteProduct ?? 'All';
            break;
          case 'SalesExecutive':
            selectedValue = productProvider.selectedSalesExecutiveProduct ?? 'All';
            break;
          case 'Warehouse':
            selectedValue = productProvider.selectedWarehouseProduct ?? 'All';
            break;
          case 'All':
            selectedValue = productProvider.selectedProductAllTransfer ?? 'All';
            break;
          default:
            selectedValue = 'All';
        }

        // Filter products based on selected region if a region is selected
        List<ProductClass> filteredProducts = productProvider.allProducts;
        if (productProvider.selectedRegion.isNotEmpty && productProvider.selectedRegion != 'All') {
          filteredProducts = productProvider.allProducts.where((p) {
            // For coupons
            if (p.productCategoryName == 'Coupons' || p.productCategoryId == 'Coupons') {
              final couponRegion = p.productAddedByName; // coupon region name
              final couponRegionId = p.productAddedBy; // coupon region id
              if (couponRegion.isEmpty && couponRegionId.isEmpty) {
                return true; // global coupon available across all regions
              }
              return couponRegion.toLowerCase() == productProvider.selectedRegion.toLowerCase() ||
                  (productProvider.selectedRegionId.isNotEmpty && couponRegionId == productProvider.selectedRegionId) ||
                  p.regionalPrices.containsKey(productProvider.selectedRegion);
            }
            // For regular products, check if regional prices contains selected region or if product has no region restrictions
            if (p.regionalPrices.isNotEmpty) {
              return p.regionalPrices.containsKey(productProvider.selectedRegion);
            }
            return true;
          }).toList();
        }

        // Get matching product name for selectedValue
        String selectedName = 'All';
        if (selectedValue != 'All') {
          final matched = filteredProducts.firstWhere(
            (p) => p.productId == selectedValue,
            orElse: () => productProvider.allProducts.firstWhere(
              (p) => p.productId == selectedValue,
              orElse: () => ProductClass('', '', '', '', '', '', '', '', '', DateTime.now(), {}),
            ),
          );
          if (matched.productName.isNotEmpty) {
            selectedName = matched.productName;
          } else {
            for (var c in productProvider.couponTransferList) {
              if (c.couponId == selectedValue) {
                selectedName = c.name;
                break;
              }
            }
            if (selectedName == 'All') {
              for (var rc in productProvider.regionCoupons) {
                if (rc.couponId == selectedValue) {
                  selectedName = rc.name;
                  break;
                }
              }
            }
          }
        }

        // Options: 'All' + all product names + coupon names
        final List<String> allOptions = [
          'All',
          ...filteredProducts.map((p) => p.productName),
          ...productProvider.couponTransferList.map((c) => c.name),
          ...productProvider.regionCoupons.map((c) => c.name),
        ].where((name) => name.trim().isNotEmpty).toSet().toList();

        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: Autocomplete<String>(
            key: ValueKey('${productProvider.selectedFilter}_${productProvider.selectedRegion}_$selectedName'),
            initialValue: TextEditingValue(text: selectedName == 'All' ? '' : selectedName),
            optionsBuilder: (TextEditingValue textEditingValue) {
              return allOptions.where((String option) => option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()));
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              return TextField(
                controller: fieldTextEditingController,
                focusNode: fieldFocusNode,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                  suffixIcon: fieldTextEditingController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            fieldTextEditingController.clear();
                            _handleProductSelection('All', productProvider);
                          },
                        )
                      : const Icon(Icons.search, size: 18),
                ),
                style: const TextStyle(fontSize: 14),
              );
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4.0,
                  color: Colors.white,
                  surfaceTintColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxHeight: 250,
                      maxWidth: 300,
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.all(8.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return InkWell(
                          onTap: () => onSelected(option),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            child: Text(
                              option,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
            onSelected: (String selection) {
              // Find matching productId or couponId
              String productId = 'All';
              if (selection != 'All') {
                final matched = filteredProducts.firstWhere(
                  (p) => p.productName == selection,
                  orElse: () => productProvider.allProducts.firstWhere(
                    (p) => p.productName == selection,
                    orElse: () => ProductClass('', '', '', '', '', '', '', '', '', DateTime.now(), {}),
                  ),
                );
                if (matched.productId.isNotEmpty) {
                  productId = matched.productId;
                } else {
                  for (var c in productProvider.couponTransferList) {
                    if (c.name == selection) {
                      productId = c.couponId;
                      break;
                    }
                  }
                  if (productId == 'All') {
                    for (var rc in productProvider.regionCoupons) {
                      if (rc.name == selection) {
                        productId = rc.couponId;
                        break;
                      }
                    }
                  }
                  if (productId == 'All') {
                    productId = selection;
                  }
                }
              }
              _handleProductSelection(productId, productProvider);
            },
          ),
        );
      },
    );
  }

  void _handleProductSelection(String productId, StoreManagerWebProvider productProvider) {
    if (productId == "All") {
      productProvider.clearDropdownSelection();
      return;
    }

    // Handle individual product selection based on current filter
    switch (productProvider.selectedFilter) {
      case 'Inventory In':
        productProvider.setSelectedProductInventoryIn(productId);
        break;
      case 'Inventory Out':
        productProvider.setSelectedProductInventoryOut(productId);
        break;
      case 'Route':
        productProvider.setSelectedRouteProduct(productId);
        break;
      case 'SalesExecutive':
        productProvider.setSelectedSalesExecutiveProduct(productId);
        break;
      case 'Warehouse':
        productProvider.setSelectedWarehouseProduct(productId);
        break;
      case 'All':
        productProvider.setSelectedAllTransfer(productId);
        break;
    }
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

    // Load routes only once when the widget initializes if a region is already selected
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
        String userRegion = provider.selectedRegion.isNotEmpty
            ? provider.selectedRegion
            : (provider.currentStaffDetails?.staffRegion ?? "");
        String userRegionId = provider.selectedRegionId.isNotEmpty
            ? provider.selectedRegionId
            : (provider.currentStaffDetails?.staffRegionId ?? "");
        if (userRegion.isNotEmpty && userRegion != 'All') {
          provider.loadRoutesForRegion(userRegion, regionId: userRegionId);
        } else {
          provider.assignedRoutes = [];
        }
        _routesLoaded = true;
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
          color: Colors.grey.withValues(alpha: 0.23),
          width: 1,          
        ),
      ),
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          final String currentRoute = provider.selectedRoute.isNotEmpty
              ? provider.selectedRoute
              : (provider.selectedRouteForCurrentReport ?? '');

          return Autocomplete<String>(
            key: ValueKey('route_select_${provider.selectedRegion}_${provider.assignedRoutes.length}_$currentRoute'),
            initialValue: TextEditingValue(text: currentRoute),
            optionsBuilder: (TextEditingValue textEditingValue) {
              String userRegion = provider.selectedRegion.isNotEmpty
                  ? provider.selectedRegion
                  : (provider.currentStaffDetails?.staffRegion ?? "");
              if (userRegion.isEmpty || userRegion == 'All') {
                return ['Please select a region first'];
              }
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
                  suffixIcon: (fieldTextEditingController.text.isNotEmpty || currentRoute.isNotEmpty)
                      ? GestureDetector(
                    onTap: () {
                      provider.selectType('');
                      provider.setSelectedRoute('');
                      fieldTextEditingController.clear();
                    },
                    child: const Icon(Icons.clear,
                        size: 19, color: grey5454),
                  )
                      : GestureDetector(
                    onTap: () => fieldFocusNode.requestFocus(),
                    child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: grey5454),
                  ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              if (selection != 'No assigned routes' &&
                  selection != 'No routes found for your region' &&
                  selection != 'Please select a region first' &&
                  selection != 'Error loading routes') {
                provider.selectType(selection);
                provider.setSelectedRoute(selection);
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




