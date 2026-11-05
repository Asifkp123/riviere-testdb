import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';

class BMInventoryReportScreen extends StatefulWidget {
  final String? regionId;
  final String? regionName;
  const BMInventoryReportScreen({super.key, this.regionId, this.regionName});

  @override
  State<BMInventoryReportScreen> createState() => _BMInventoryReportScreenState();
}

class _BMInventoryReportScreenState extends State<BMInventoryReportScreen> {
  final ScrollController _scrollController = ScrollController();
  int rowsPerPage = 50;

  List<String> _assignedRegionNames = [];
  List<String> _assignedRegionIds = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';
  bool _isLoadingRegions = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<BranchManagerProvider>(context, listen: false);
      provider.perPageLimit = rowsPerPage;
      provider.pageSizeRoute = rowsPerPage;
      provider.pageSizeExecutive = rowsPerPage;
      provider.itemsPerPage = rowsPerPage;
      provider.currentPage = 1;
      provider.currentPageRoute = 1;
      provider.currentPageExecutive = 1;
      provider.currentPageWareHouse = 1;

      await _loadAssignedRegions();
    });
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId ?? prefs.getString('regionId') ?? '';
      if (singleRegion.isNotEmpty) {
        names = [singleRegion];
        ids = [singleId];
      }
    }

    if (names.isEmpty || names.length <= 1) {
      try {
        final phone = prefs.getString('phoneNumber') ?? '';
        if (phone.isNotEmpty) {
          final snap = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
              .where('STAFF_JOB_ROLE', isEqualTo: 'Branch Manager')
              .limit(1)
              .get();
          if (snap.docs.isNotEmpty) {
            final data = snap.docs.first.data();
            List<String> fetchedNames = [];
            if (data['STAFF_REGION'] is List) {
              fetchedNames = (data['STAFF_REGION'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION'] != null &&
                data['STAFF_REGION'].toString().isNotEmpty) {
              fetchedNames = data['STAFF_REGION']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            List<String> fetchedIds = [];
            if (data['STAFF_REGION_ID'] is List) {
              fetchedIds = (data['STAFF_REGION_ID'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION_ID'] != null &&
                data['STAFF_REGION_ID'].toString().isNotEmpty) {
              fetchedIds = data['STAFF_REGION_ID']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            if (fetchedNames.isNotEmpty) {
              names = fetchedNames;
              ids = fetchedIds;
              await prefs.setStringList('bmRegionNames', names);
              await prefs.setStringList('bmRegionIds', ids);
            }
          }
        }
      } catch (e) {
        print("Error fetching regions in BMInventoryReportScreen: $e");
      }
    }

    String initialId = widget.regionId ?? prefs.getString('regionId') ?? '';
    String initialName = widget.regionName ?? prefs.getString('region') ?? '';

    if (initialId.isEmpty && ids.isNotEmpty) {
      initialId = ids.first;
      initialName = names.isNotEmpty ? names.first : '';
    } else if (initialName.isEmpty && names.isNotEmpty) {
      int idx = ids.indexOf(initialId);
      if (idx != -1 && idx < names.length) {
        initialName = names[idx];
      } else {
        initialName = names.first;
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegionNames = names;
        _assignedRegionIds = ids;
        _selectedRegionId = initialId;
        _selectedRegionName = initialName;
        _isLoadingRegions = false;
      });

      final provider = Provider.of<BranchManagerProvider>(context, listen: false);
      if (initialId.isNotEmpty) {
        provider.getRoutes(initialId);
        provider.fetchSalesExecutives(regionId: initialId);
      }
      provider.getAllProductsForCurrentReport(
        regionId: initialId.isNotEmpty ? initialId : null,
        regionName: initialName.isNotEmpty ? initialName : null,
      );
      _fetchCurrentReport();
    }
  }

  void _fetchCurrentReport() {
    final provider = Provider.of<BranchManagerProvider>(context, listen: false);
    final filter = provider.selectedFilter;

    if (filter == 'Inventory In') {
      provider.currentPage = 1;
      provider.calculateTotalPagesInventory('Inventory In',
        limit: rowsPerPage,
        productId: provider.selectedProductInventoryIn,
        fromDate: provider.fromDateCurrentReportInventoryIn,
        toDate: provider.toDateCurrentReportInventoryIn,
      );
      provider.getInventoryInOutReports(
        "Inventory In",
        page: 1,
        limit: rowsPerPage,
        productId: provider.selectedProductInventoryIn,
        fromDate: provider.fromDateCurrentReportInventoryIn,
        toDate: provider.toDateCurrentReportInventoryIn,
        isInitial: true,
        regionId: _selectedRegionId,
      );
    } else if (filter == 'Inventory Out') {
      provider.currentPage = 1;
      provider.calculateTotalPagesInventory('OUT',
        limit: rowsPerPage,
        productId: provider.selectedProductInventoryOut,
        fromDate: provider.fromDateCurrentReportInventoryOut,
        toDate: provider.toDateCurrentReportInventoryOut,
      );
      provider.getInventoryInOutReports(
        "OUT",
        page: 1,
        limit: rowsPerPage,
        productId: provider.selectedProductInventoryOut,
        fromDate: provider.fromDateCurrentReportInventoryOut,
        toDate: provider.toDateCurrentReportInventoryOut,
        isInitial: true,
        regionId: _selectedRegionId,
      );
    } else if (filter == 'Route') {
      provider.currentPageRoute = 1;
      provider.calculateTotalPagesRouteReports(
        limit: rowsPerPage,
        productId: provider.selectedRouteProduct,
        route: provider.selectedRoute,
        fromDate: provider.fromDateCurrentReportRoute ?? DateTime.now(),
        toDate: provider.toDateCurrentReportRoute ?? DateTime.now(),
        regionId: _selectedRegionId,
      );
      provider.getRouteTransferReports(
        isRefresh: true,
        page: 1,
        limit: rowsPerPage,
        productId: provider.selectedRouteProduct,
        route: provider.selectedRoute,
        fromDate: provider.fromDateCurrentReportRoute ?? DateTime.now(),
        toDate: provider.toDateCurrentReportRoute ?? DateTime.now(),
        regionId: _selectedRegionId,
      );
    } else if (filter == 'SalesExecutive') {
      provider.currentPageExecutive = 1;
      provider.calculateTotalPagesExecutiveReports(
        limit: rowsPerPage,
        productId: provider.selectedSalesExecutiveProduct,
        executive: provider.selectedExecutiveForCurrentReport,
        fromDate: provider.fromDateExecutiveReport,
        toDate: provider.toDateExecutiveReport,
        regionId: _selectedRegionId,
      );
      provider.getExecutiveTransferReports(
        page: 1,
        limit: rowsPerPage,
        isInitial: true,
        executive: provider.selectedExecutiveForCurrentReport,
        productId: provider.selectedSalesExecutiveProduct,
        fromDate: provider.fromDateExecutiveReport,
        toDate: provider.toDateExecutiveReport,
        regionId: _selectedRegionId,
      );
    } else if (filter == 'Warehouse') {
      provider.currentPageWareHouse = 1;
      provider.calculateTotalPagesWareHouseReports(
        limit: rowsPerPage,
        regionId: _selectedRegionId,
        regionName: _selectedRegionName,
      );
      provider.getWareHouseTransferReports(
        page: 1,
        limit: rowsPerPage,
        productId: provider.selectedWarehouseProduct,
        fromDate: provider.fromDateCurrentReportWareHouse,
        toDate: provider.toDateCurrentReportWareHouse,
        isInitial: true,
        regionId: _selectedRegionId,
        regionName: _selectedRegionName,
      );
    }
  }

  void _onRegionSelected(String id, String name) {
    setState(() {
      _selectedRegionId = id;
      _selectedRegionName = name;
    });
    final provider = Provider.of<BranchManagerProvider>(context, listen: false);
    if (id.isNotEmpty) {
      provider.getRoutes(id);
      provider.fetchSalesExecutives(regionId: id);
    }
    provider.clearDropdownSelection();
    provider.getAllProductsForCurrentReport(
      regionId: id.isNotEmpty ? id : null,
      regionName: name.isNotEmpty ? name : null,
    );
    provider.selectType('');
    _fetchCurrentReport();
  }

  Widget _buildRegionDropdown() {
    if (_isLoadingRegions) {
      return Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: const Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (_assignedRegionIds.isEmpty) {
      return const SizedBox();
    }

    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: Colors.white,
          value: _assignedRegionIds.contains(_selectedRegionId)
              ? _selectedRegionId
              : (_assignedRegionIds.isNotEmpty ? _assignedRegionIds.first : null),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.black87),
          elevation: 2,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          onChanged: (String? newId) {
            if (newId != null && newId != _selectedRegionId) {
              int index = _assignedRegionIds.indexOf(newId);
              String newName = (index != -1 && index < _assignedRegionNames.length)
                  ? _assignedRegionNames[index]
                  : '';
              _onRegionSelected(newId, newName);
            }
          },
          items: List.generate(_assignedRegionIds.length, (index) {
            final id = _assignedRegionIds[index];
            final name = index < _assignedRegionNames.length
                ? _assignedRegionNames[index]
                : id;
            return DropdownMenuItem<String>(
              value: id,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on_outlined, size: 16, color: blue3F9D),
                  const SizedBox(width: 6),
                  Text(
                    name,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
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
    final provider = Provider.of<BranchManagerProvider>(context, listen: false);
    provider.setReportRowsPerPage(newRows);
    _fetchCurrentReport();
  }

  List<String> allColumns = [
    'Date',
    'Time',
    'Particulars',
    'Inventory In',
    'Inventory Out',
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
    'Region',
    'Particulars',
    'Item Code',
    'Products',
    'Count',
  ];
  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'Region',
    'Particulars',
    'Item Code',
    'Products',
    'Count',
  ];
  List<String> routeColumns = [
    'Date',
    'Time',
    'Requested Staff Type',
    'Requested Staff Name',
    'Approved Date & Time',
    'Routes',
    'Item Code',
    'Products',
    'Loaded',
    'Unloaded',
  ];

  List<String> executiveColumns = [
    'Date',
    'Time',
    'Requested Staff Type',
    'Requested Staff Name',
    'Approved Date & Time',
    'Executive',
    'Item Code',
    'Products',
    'Loaded',
    'Unloaded',
  ];

  List<String> wareHouseColumns = [
    'Date',
    'Time',
    'Approved Date & Time',
    'To Region',
    'Item Code',
    'Products',
    'Loaded',
    'Unloaded',
  ];

  Widget _buildPaginationRow(BranchManagerProvider provider) {
    final filter = provider.selectedFilter;
    int currentPg = 1;
    int totalPgs = 1;
    ValueChanged<int> onPageChanged = (page) {};

    if (filter == 'Inventory In' || filter == 'Inventory Out') {
      totalPgs = provider.totalPageStoremanager > 0 ? provider.totalPageStoremanager : 1;
      currentPg = provider.currentPage.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToPageForInventoryReports(page, limit: rowsPerPage);
      };
    } else if (filter == 'Route') {
      totalPgs = provider.totalPageRoute > 0 ? provider.totalPageRoute : 1;
      currentPg = provider.currentPageRoute.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToRoutePage(page, limit: rowsPerPage);
      };
    } else if (filter == 'SalesExecutive') {
      totalPgs = provider.totalPageExecutive > 0 ? provider.totalPageExecutive : 1;
      currentPg = provider.currentPageExecutive.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToExecutivePage(page, limit: rowsPerPage);
      };
    } else if (filter == 'Warehouse') {
      totalPgs = provider.totalPageWareHouse > 0 ? provider.totalPageWareHouse : 1;
      currentPg = provider.currentPageWareHouse.clamp(1, totalPgs);
      onPageChanged = (page) {
        provider.jumpToWareHousePage(page, limit: rowsPerPage);
      };
    }

    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPgs,
      rowsPerPage: rowsPerPage,
      onPageChanged: onPageChanged,
      onRowsPerPageTap: (details) => _showRowsPerPageMenu(context, details),
    );
  }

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
                horizontalMargin: 16,
                columnSpacing: 24,
                dividerThickness: 0.5,
                headingRowColor: WidgetStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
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
                    int serialNumber = int.tryParse(docIndex) ?? (index + 1);

                    bool isFirstRowOfGroup = index == 0;
                    if (index > 0 && docIndex.isNotEmpty) {
                      final previousRow = sortedRows[index - 1];
                      String previousDocIndex = previousRow.isNotEmpty ? previousRow.last : '';
                      isFirstRowOfGroup = docIndex != previousDocIndex;
                    }

                    return DataRow(
                      color: WidgetStateProperty.all(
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
                            if (rowLength >= 12) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 5 ? currentRow[5] : '';
                            } else if (rowLength >= 10) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 2 ? currentRow[2] : '';
                            }
                          } else if (column == 'Region') {
                            if (rowLength >= 12) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 6 ? (currentRow[6].trim().isNotEmpty ? currentRow[6] : '-') : '';
                            } else {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 2 ? (currentRow[2].trim().isNotEmpty ? currentRow[2] : '-') : '';
                            }
                          } else if (column == 'To Region') {
                            cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 3 ? (currentRow[3].trim().isNotEmpty ? currentRow[3] : '-') : '';
                          } else if (column == 'Particulars') {
                            if (rowLength >= 8) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 3 ? currentRow[3] : '';
                            } else if (rowLength >= 6) {
                              cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 2 ? currentRow[2] : '';
                            }
                          } else if (column == 'Count') {
                            if (rowLength >= 8) {
                              cellValue = rowLength > 6 ? currentRow[6] : '';
                            } else if (rowLength >= 6) {
                              cellValue = rowLength > 5 ? currentRow[5] : '';
                            }
                          } else if (rowLength >= 12) {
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
                          } else if (rowLength >= 10) {
                            // Warehouse
                            switch (column) {
                              case 'Item Code':
                                cellValue = rowLength > 4 ? currentRow[4] : '';
                                break;
                              case 'Products':
                                cellValue = rowLength > 5 ? currentRow[5] : '';
                                break;
                              case 'Loaded':
                                cellValue = rowLength > 6 ? currentRow[6] : '';
                                break;
                              case 'Unloaded':
                                cellValue = rowLength > 7 ? currentRow[7] : '';
                                break;
                              default:
                                if (colIndex < rowLength) cellValue = currentRow[colIndex];
                                break;
                            }
                          } else if (rowLength >= 8) {
                            // Inventory In / Out with Region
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
                          } else if (rowLength >= 6) {
                            switch (column) {
                              case 'Item Code':
                                cellValue = rowLength > 3 ? currentRow[3] : '';
                                break;
                              case 'Products':
                                cellValue = rowLength > 4 ? currentRow[4] : '';
                                break;
                              default:
                                if (colIndex < rowLength) cellValue = currentRow[colIndex];
                                break;
                            }
                          } else if (colIndex < rowLength) {
                            cellValue = currentRow[colIndex];
                          }

                          return DataCell(Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              cellValue,
                              style: const TextStyle(
                                  color: Color(0xFF545454),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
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
    final value = Provider.of<BranchManagerProvider>(context);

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
      return SizedBox(
        height: MediaQuery.of(context).size.height * 0.45,
        child: const Center(
          child: CircularProgressIndicator(
            color: blue3F9D,
          ),
        ),
      );
    }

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
          child: Consumer<BranchManagerProvider>(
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
                          'Inventory In',
                          'Inventory Out',
                          'Route',
                          'SalesExecutive',
                          'Warehouse',
                        ].asMap().entries.map((entry) {
                          int index = entry.key;
                          String filter = entry.value;

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              onTap: () {
                                final value = Provider.of<BranchManagerProvider>(context, listen: false);
                                value.clearDateFiltersCurrentReportInventoryIn();
                                value.clearDateFiltersCurrentReportInventoryOut();
                                value.clearDateFiltersCurrentReportRoute();
                                value.clearDateFiltersCurrentReportWareHouse();
                                value.clearDateFiltersExecutiveReport();
                                value.clearDropdownSelection();
                                value.clearDateBm();

                                filterProvider.setSelectedFilter(filter);
                                _fetchCurrentReport();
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildRegionDropdown(),
                            sizedBoxWT10,
                            if (filterProvider.selectedFilter == 'Route') ...[
                              SizedBox(
                                width: 164,
                                child: RouteSelectionWidget(
                                  width: 800,
                                  regionId: _selectedRegionId,
                                ),
                              ),
                              sizedBoxWT10,
                            ],
                            SizedBox(
                              width: 200,
                              child: _buildDateRangeFieldCurrentReport('Select Period', context),
                            ),
                            sizedBoxWT10,
                            Expanded(
                              child: productDropDown("Select Product"),
                            ),
                            if (Provider.of<BranchManagerProvider>(context).selectedFilter == 'SalesExecutive') ...[
                              sizedBoxWT10,
                              Expanded(
                                child: _buildExecutiveDropdown("Select Executive", context),
                              ),
                            ],
                            sizedBoxWT10,
                            InkWell(
                              onTap: () async {
                                _fetchCurrentReport();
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
                                    const Icon(Icons.search, color: whiteFFFF, size: 20),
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
                                final productProvider = Provider.of<BranchManagerProvider>(context, listen: false);
                                final dateProvider = Provider.of<BranchManagerProvider>(context, listen: false);
                                dateProvider.clearDateFiltersCurrentReportInventoryIn();
                                dateProvider.clearDateFiltersCurrentReportInventoryOut();
                                dateProvider.clearDateFiltersCurrentReportRoute();
                                dateProvider.clearDateFiltersCurrentReportWareHouse();
                                dateProvider.clearAllTransferDateFilters();
                                dateProvider.clearDateFiltersExecutiveReport();
                                productProvider.clearDropdownSelection();

                                productProvider.selectType('');
                                productProvider.routeController.clear();
                                productProvider.setSelectedFilter('Inventory In');
                                productProvider.currentPage = 1;
                                productProvider.calculateTotalPagesInventory('Inventory In', limit: rowsPerPage);
                                productProvider.getInventoryInOutReports(
                                  "Inventory In",
                                  page: 1,
                                  limit: rowsPerPage,
                                  isInitial: true,
                                  regionId: _selectedRegionId,
                                );
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blue3F9D,
                                ),
                                child: const Icon(
                                  Icons.replay,
                                  size: 28,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                            sizedBoxWT10,
                            Consumer<BranchManagerProvider>(
                              builder: (context, bmPro, _) {
                                return ExcelDownloadButton(
                                  isLoading: bmPro.isDownloadingInventoryExcel,
                                  progress: bmPro.inventoryExcelProgress,
                                  onTap: () {
                                    bmPro.downloadInventoryReportExcel(context, _selectedRegionId);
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
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _getTableForFilter(
                        filterProvider.selectedFilter,
                        context,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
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
        final dateProvider = Provider.of<BranchManagerProvider>(context, listen: false);
        final productProvider = Provider.of<BranchManagerProvider>(context, listen: false);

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
                      selection: TextSelection.collapsed(offset: formatted.length),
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
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                            onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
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
                            setDialogState(() => startError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (end == null) {
                            setDialogState(() => endError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (!hasError && end!.isBefore(start!)) {
                            setDialogState(() => endError = "End date must be after start date");
                            hasError = true;
                          }
                          if (!hasError && start!.isAfter(DateTime.now())) {
                            setDialogState(() => startError = "Start date cannot be future date");
                            hasError = true;
                          }

                          if (hasError) return;

                          selectedStart = start;
                          selectedEnd = end;
                        } else {
                          if (pickedRange != null && pickedRange!.startDate != null) {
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
      child: Consumer<BranchManagerProvider>(
        builder: (context, dateProvider, child) {
          final productProvider = Provider.of<BranchManagerProvider>(context, listen: false);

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
            String end = currentTo != null ? dateFormatter.format(currentTo) : start;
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
                      color: currentFrom != null ? Colors.black : Colors.grey.shade600,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined, size: 20, color: Colors.black),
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
                            executive: dateProvider.selectedExecutiveForCurrentReport,
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getExecutiveTransferReports(
                            page: 1,
                            isInitial: true,
                            executive: dateProvider.selectedExecutiveForCurrentReport,
                            productId: dateProvider.selectedSalesExecutiveProduct,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Warehouse") {
                          dateProvider.clearDateFiltersCurrentReportWareHouse();
                          dateProvider.calculateTotalPagesWareHouseReports();
                          await dateProvider.getWareHouseTransferReports(
                            productId: dateProvider.selectedWarehouseProduct,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Route") {
                          dateProvider.clearDateFiltersCurrentReportRoute();
                          dateProvider.calculateTotalPagesRouteReports(
                            productId: dateProvider.selectedRouteProduct,
                            route: dateProvider.selectedRoute,
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getRouteTransferReports(
                            isRefresh: true,
                            page: 1,
                            route: dateProvider.selectedRoute,
                            productId: dateProvider.selectedRouteProduct,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Inventory In") {
                          dateProvider.clearDateFiltersCurrentReportInventoryIn();
                          dateProvider.calculateTotalPagesInventory('Inventory In',
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getInventoryInOutReports(
                            page: 1,
                            isInitial: true,
                            'Inventory In',
                            productId: dateProvider.selectedProductInventoryIn,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "Inventory Out") {
                          dateProvider.clearDateFiltersCurrentReportInventoryOut();
                          dateProvider.calculateTotalPagesInventory('OUT',
                            fromDate: null,
                            toDate: null,
                          );
                          await dateProvider.getInventoryInOutReports(
                            page: 1,
                            isInitial: true,
                            'OUT',
                            productId: dateProvider.selectedProductInventoryOut,
                            fromDate: null,
                            toDate: null,
                          );
                        } else if (filter == "All") {
                          dateProvider.clearAllTransferDateFilters();
                        }

                        if (filter == "Route") {
                          dateProvider.applyRouteReportFilters();
                        } else {
                          dateProvider.applyAllFilters();
                        }
                      },
                      child: const Icon(Icons.clear, size: 20, color: Colors.grey),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildExecutiveDropdown(String hint, BuildContext context) {
    return Consumer<BranchManagerProvider>(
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
            key: ValueKey('bm_exec_$selectedExec'),
            initialValue: TextEditingValue(text: selectedExec),
            optionsBuilder: (TextEditingValue textEditingValue) {
              return uniqueExecutives.where((String exec) =>
                  exec.toLowerCase().contains(textEditingValue.text.toLowerCase()));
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
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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

  void _handleExecutiveSelection(String val, BranchManagerProvider provider) {
    provider.setSelectedForCurrentExecutiveReport(val);
  }

  Widget productDropDown(String hint) {
    return Consumer<BranchManagerProvider>(
      builder: (context, productProvider, child) {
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
        }

        List<ProductClass> filteredProducts = productProvider.allProducts.where((p) {
          if (_selectedRegionName.isEmpty && _selectedRegionId.isEmpty) return true;
          String name = p.productName.toLowerCase();
          if (name.contains('five gallon') || name.contains('5 gallon')) return true;
          if (p.regionalPrices.isEmpty) return true;

          bool hasRegion = p.regionalPrices.keys.any((k) =>
              (_selectedRegionName.isNotEmpty && k.trim().toLowerCase() == _selectedRegionName.trim().toLowerCase()) ||
              (_selectedRegionId.isNotEmpty && k.trim().toLowerCase() == _selectedRegionId.trim().toLowerCase()));
          if (!hasRegion) return false;

          var matchedPriceEntry = p.regionalPrices.entries.firstWhere(
            (e) => (_selectedRegionName.isNotEmpty && e.key.trim().toLowerCase() == _selectedRegionName.trim().toLowerCase()) ||
                   (_selectedRegionId.isNotEmpty && e.key.trim().toLowerCase() == _selectedRegionId.trim().toLowerCase()),
          );
          var priceObj = matchedPriceEntry.value;

          bool hasValidPrice = priceObj.price > 0 || priceObj.offerPrice > 0 || priceObj.offPrice > 0;
          bool hasPriceInOtherRegions = p.regionalPrices.values.any((pr) => pr.price > 0);
          if (!hasValidPrice && hasPriceInOtherRegions) return false;
          return true;
        }).toList();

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
          }
        }

        final List<String> allOptions = [
          'All',
          ...filteredProducts.map((p) => p.productName).toSet().toList()
        ];

        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: Autocomplete<String>(
            key: ValueKey('bm_product_${productProvider.selectedFilter}_${_selectedRegionId}_$selectedName'),
            initialValue: TextEditingValue(text: selectedName == 'All' ? '' : selectedName),
            optionsBuilder: (TextEditingValue textEditingValue) {
              return allOptions.where((String option) =>
                  option.toLowerCase().contains(textEditingValue.text.toLowerCase()));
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
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                }
              }
              _handleProductSelection(productId, productProvider);
            },
          ),
        );
      },
    );
  }

  void _handleProductSelection(String productId, BranchManagerProvider productProvider) {
    if (productId == "All") {
      productProvider.clearDropdownSelection();
      return;
    }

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
}

class RouteSelectionWidget extends StatefulWidget {
  final double width;
  final String? regionId;

  const RouteSelectionWidget({super.key, required this.width, this.regionId});

  @override
  State<RouteSelectionWidget> createState() => _RouteSelectionWidgetState();
}

class _RouteSelectionWidgetState extends State<RouteSelectionWidget> {
  bool _routesLoaded = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<BranchManagerProvider>(context, listen: false);
      String regId = (widget.regionId != null && widget.regionId!.isNotEmpty)
          ? widget.regionId!
          : '';
      if (regId.isEmpty) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        regId = prefs.getString('regionId') ?? prefs.getString('staffRegionId') ?? "";
      }
      if (regId.isNotEmpty) {
        provider.getRoutes(regId);
        _routesLoaded = true;
      }
    });
  }

  @override
  void didUpdateWidget(covariant RouteSelectionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.regionId != oldWidget.regionId && widget.regionId != null && widget.regionId!.isNotEmpty) {
      final provider = Provider.of<BranchManagerProvider>(context, listen: false);
      provider.getRoutes(widget.regionId!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: Consumer<BranchManagerProvider>(
        builder: (context, provider, child) {
          final String currentRoute = provider.selectedRoute.isNotEmpty
              ? provider.selectedRoute
              : (provider.selectedRouteForCurrentReport ?? '');

          return Autocomplete<String>(
            key: ValueKey('bm_route_select_${provider.assignedRoutes.length}_$currentRoute'),
            initialValue: TextEditingValue(text: currentRoute),
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutes.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutes
                  .where((String route) =>
                      route.toLowerCase().contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              final parentValue = Provider.of<BranchManagerProvider>(context, listen: false);
              parentValue.routeController = fieldTextEditingController;

              return TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onTap: () {
                  if (fieldTextEditingController.text.isEmpty) {
                    fieldFocusNode.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  border: InputBorder.none,
                  hintText: "Select Routes",
                  hintStyle: const TextStyle(
                    color: grey5454,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                  suffixIcon: (fieldTextEditingController.text.isNotEmpty || currentRoute.isNotEmpty)
                      ? GestureDetector(
                          onTap: () {
                            provider.selectType('');
                            fieldTextEditingController.clear();
                          },
                          child: const Icon(Icons.clear, size: 19, color: grey5454),
                        )
                      : GestureDetector(
                          onTap: () => fieldFocusNode.requestFocus(),
                          child: const Icon(Icons.keyboard_arrow_down, color: grey5454),
                        ),
                ),
                style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              if (selection != 'No assigned routes') {
                provider.selectType(selection);
              }
              FocusScope.of(context).unfocus();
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
                    constraints: BoxConstraints(
                      maxHeight: 200,
                      maxWidth: widget.width,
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
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
          );
        },
      ),
    );
  }
}
