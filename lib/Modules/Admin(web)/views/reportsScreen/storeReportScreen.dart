import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../Customer Care (Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart'
    show DateInputFormatter;

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class StoreReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegionId;
  final String? branchRegionName;
  final String? branchRegion;

  const StoreReportScreen({
    super.key,
    this.userRole,
    this.branchRegionId,
    this.branchRegionName,
    this.branchRegion,
  });

  @override
  State<StoreReportScreen> createState() => _StoreReportScreenState();
}

class _StoreReportScreenState extends State<StoreReportScreen> {
  final ValueNotifier<bool> _isLoadingMore = ValueNotifier(false);
  final ScrollController _scrollController = ScrollController();

  bool get isBranchManager =>
      widget.userRole == 'Branch Manager' ||
      (widget.branchRegionId != null && widget.branchRegionId!.isNotEmpty) ||
      (effectiveBranchRegionName != null && effectiveBranchRegionName!.isNotEmpty);

  String? get effectiveBranchRegionName =>
      widget.branchRegionName ?? widget.branchRegion;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final storeProvider =
          Provider.of<AdminProviderTwo>(context, listen: false);
      final adminPro = Provider.of<AdminProvider>(context, listen: false);

      if (storeProvider.regionsList.isEmpty) {
        await storeProvider.fetchRegions();
      }

      if (isBranchManager) {
        final assigned = await adminPro.loadBmAssignedRegions(
          branchRegion: effectiveBranchRegionName,
          branchRegionId: widget.branchRegionId,
        );

        String? initialRegionId = widget.branchRegionId;
        String? initialRegionName = effectiveBranchRegionName;

        if (initialRegionId == null || initialRegionId.isEmpty) {
          if (assigned.isNotEmpty && storeProvider.regionsList.isNotEmpty) {
            final match = storeProvider.regionsList.firstWhere(
              (r) => assigned.contains(r.regionName),
              orElse: () => storeProvider.regionsList.first,
            );
            initialRegionId = match.regionId;
            initialRegionName = match.regionName;
          }
        } else if (initialRegionName == null || initialRegionName.isEmpty) {
          final match = storeProvider.regionsList.firstWhere(
            (r) => r.regionId == initialRegionId,
            orElse: () => RegionModel(initialRegionId!, '', false),
          );
          initialRegionName = match.regionName;
        }

        if (initialRegionId != null &&
            storeProvider.selectedRegionId != initialRegionId) {
          storeProvider.setSelectedRegion(
              initialRegionId, initialRegionName ?? '');
          await storeProvider.fetchSalesExecutives();
          await storeProvider.applyAllFiltersUniformly();
        }
      }
    });
  }

  @override
  void dispose() {
    _isLoadingMore.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // bool _isLoadingMore = false;
  void _loadMoreData(BuildContext context) async {
    debugPrint('🔥 _loadMoreData called');

    if (_isLoadingMore.value) {
      debugPrint('⛔ Already loading, return');
      return;
    }

    final provider = Provider.of<AdminProviderTwo>(context, listen: false);
    final selectedFilter = provider.selectedFilter;

    debugPrint('📌 selectedFilter: $selectedFilter');

    if (provider.isLoadingInventoryReports ||
        provider.isLoadingRouteReports ||
        provider.isLoadingExecutiveReports) {
      debugPrint('⛔ Provider already loading, return');
      debugPrint(
          '   isLoadingInventoryReports: ${provider.isLoadingInventoryReports}');
      debugPrint('   isLoadingRouteReports: ${provider.isLoadingRouteReports}');
      debugPrint(
          '   isLoadingExecutiveReports: ${provider.isLoadingExecutiveReports}');
      return;
    }

    _isLoadingMore.value = true;
    debugPrint('✅ _isLoadingMore set to true');

    try {
      switch (selectedFilter) {
        case 'Inventory In':
        case 'Inventory Out':
          debugPrint(
              '📦 hasMoreInventoryReports: ${provider.hasMoreInventoryReports}');
          if (provider.hasMoreInventoryReports) {
            debugPrint('➡️ Calling goToNextPageForInventoryReports');
            await provider.goToNextPageForInventoryReports();
          } else {
            debugPrint('⛔ No more inventory reports');
          }
          break;
        case 'Route':
          debugPrint('📦 hasMoreRouteDocs: ${provider.hasMoreRouteDocs}');
          if (provider.hasMoreRouteDocs) {
            debugPrint('➡️ Calling goToNextPageForRouteReports');
            provider.goToNextPageForRouteReports();
          } else {
            debugPrint('⛔ No more route docs');
          }
          break;
        case 'SalesExecutive':
          debugPrint(
              '📦 hasMoreExecutiveDocs: ${provider.hasMoreExecutiveDocs}');
          if (provider.hasMoreExecutiveDocs) {
            debugPrint('➡️ Calling goToNextPageForExecutiveReports');
            provider.goToNextPageForExecutiveReports();
          } else {
            debugPrint('⛔ No more executive docs');
          }
          break;
        case 'Warehouse':
          debugPrint(
              '📦 currentPageWareHouse: ${provider.currentPageWareHouse}, totalPageWareHouse: ${provider.totalPageWareHouse}');
          if (provider.currentPageWareHouse < provider.totalPageWareHouse) {
            debugPrint('➡️ Calling goToNextPageForWareHouseReports');
            provider.goToNextPageForWareHouseReports();
          } else {
            debugPrint('⛔ No more warehouse pages');
          }
          break;
        default:
          debugPrint('⛔ Unknown filter: $selectedFilter');
      }
    } catch (e) {
      debugPrint('❌ Error in _loadMoreData: $e');
    } finally {
      _isLoadingMore.value = false;
      debugPrint('✅ _isLoadingMore set to false');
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
    'From',
    'To',
    // 'Particulars',

    'Products',

    'Quantity',

    // 'Balance'
  ];
  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'From',
    'To',
    // 'Particulars',
    'Products',

    'Quantity',

    // 'Balance'
  ];
  List<String> routeColumns = [
    'Date',
    'Time',
    // 'Routes',
    'From',
    'To',
    'Products',

    'Loaded',
    'Unloaded',

    // 'Balance'
  ];

  List<String> executiveColumns = [
    'Date',
    'Time',
    // 'Executive',
    'From',
    'To',
    'Products',

    'Loaded',
    'Unloaded',

    // 'Balance'
  ];

  List<String> wareHouseColumns = [
    'Date',
    'Time',
    // 'Particulars',
    'From',
    'To',
    'Products',

    'Loaded',
    'Unloaded',

    // 'Balance'
  ];

  Widget _buildDataTable(List<String> columns, List<List<String>> rows,
      BuildContext context, bool isLoading,
      {bool isAllSection = false}) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final double tableWidth = MediaQuery.of(context).size.width - 32;
    List<List<String>> sortedRows = List.from(rows);

    sortedRows.sort((a, b) {
      try {
        final dateFormatter = DateFormat('yyyy/MM/dd');
        final timeFormatter = DateFormat('hh:mm a');
        final dateA = dateFormatter.parse(a[0]);
        final timeA = timeFormatter.parse(a[1]);
        final dateTimeA = DateTime(
            dateA.year, dateA.month, dateA.day, timeA.hour, timeA.minute);

        final dateB = dateFormatter.parse(b[0]);
        final timeB = timeFormatter.parse(b[1]);
        final dateTimeB = DateTime(
            dateB.year, dateB.month, dateB.day, timeB.hour, timeB.minute);
        return dateTimeB.compareTo(dateTimeA);
      } catch (e) {
        print('Error parsing date/time for sorting: $e');
        print('Debug: Failed to parse - a: $a, b: $b');
        return 0;
      }
    });

    Map<String, List<int>> docIndexGroups = {};
    for (int i = 0; i < sortedRows.length; i++) {
      String docIndex = '';
      if (sortedRows[i].length > 7) {
        docIndex = sortedRows[i][7];
      } else if (sortedRows[i].length > 6) {
        docIndex = sortedRows[i][6];
      } else {
        print(
            'Debug: Row $i - No DocIndex available, row length: ${sortedRows[i].length}');
      }

      if (docIndex.isNotEmpty) {
        if (!docIndexGroups.containsKey(docIndex)) {
          docIndexGroups[docIndex] = [];
        }
        docIndexGroups[docIndex]!.add(i);
      }
    }

    List<String> uniqueDocIndexes = docIndexGroups.keys.toList();
    uniqueDocIndexes.sort((a, b) {
      int firstIndexA = docIndexGroups[a]!.first;
      int firstIndexB = docIndexGroups[b]!.first;
      return firstIndexA.compareTo(firstIndexB);
    });

    Map<String, int> docIndexToSerialNumber = {};
    for (int i = 0; i < uniqueDocIndexes.length; i++) {
      docIndexToSerialNumber[uniqueDocIndexes[i]] = i + 1;
    }

    if (isLoading) {
      return Center(
        child: SizedBox(
          height: 40,
          width: 40,
          child: CircularProgressIndicator(
            color: Colors.blue,
          ),
        ),
      );
    }

    return SizedBox(
      height: double.infinity,
      child: NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollInfo) {
          if (scrollInfo is ScrollUpdateNotification) {
            final metrics = scrollInfo.metrics;
            debugPrint(
                '📜 scroll pixels: ${metrics.pixels}, maxExtent: ${metrics.maxScrollExtent}');
            if (metrics.pixels >= metrics.maxScrollExtent - 10) {
              if (!_isLoadingMore.value) {
                final provider =
                    Provider.of<AdminProviderTwo>(context, listen: false);
                final isProviderLoading = provider.isLoadingInventoryReports ||
                    provider.isLoadingRouteReports ||
                    provider.isLoadingExecutiveReports;

                if (!isProviderLoading) {
                  bool hasMore = false;
                  switch (provider.selectedFilter) {
                    case 'Inventory In':
                    case 'Inventory Out':
                      hasMore = provider.hasMoreInventoryReports;
                      break;
                    case 'Route':
                      hasMore = provider.hasMoreRouteDocs;
                      break;
                    case 'SalesExecutive':
                      hasMore = provider.hasMoreExecutiveDocs;
                      break;
                    case 'Warehouse':
                      hasMore = provider.currentPageWareHouse <
                          provider.totalPageWareHouse;
                      break;
                  }
                  if (hasMore) {
                    debugPrint(' Bottom reached! Calling _loadMoreData');
                    _loadMoreData(context);
                  }
                }
              }
            }
          }
          return true;
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.vertical,
          child: Column(
            // ✅ Column wrapping
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: tableWidth,
                    minHeight: height * 0.55,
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
                          label: SizedBox(
                            width: 30,
                            child: Text(
                              'SL',
                              style: TextStyle(
                                  color: black1111,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        ...columns.asMap().entries.map((entry) {
                          int idx = entry.key;
                          String column = entry.value;

                          double columnWidth;
                          if (idx == 0) {
                            columnWidth = 50;
                          } else if (idx == 1) {
                            columnWidth = 40;
                          } else {
                            columnWidth = double.infinity;
                          }

                          return DataColumn(
                            label: columnWidth == double.infinity
                                ? Text(
                                    column,
                                    style: const TextStyle(
                                        color: black1111,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                  )
                                : SizedBox(
                                    width: columnWidth,
                                    child: Text(
                                      column,
                                      style: const TextStyle(
                                          color: black1111,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                          );
                        }),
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

                          int serialNumber =
                              docIndexToSerialNumber[docIndex] ?? 1;

                          return DataRow(
                            color: MaterialStateProperty.all(
                              serialNumber > 0
                                  ? (serialNumber.isOdd
                                      ? Colors.white
                                      : whiteF5F5)
                                  : (index.isEven ? Colors.white : whiteF5F5),
                            ),
                            cells: [
                              DataCell(Text(
                                isAllSection
                                    ? (index + 1).toString()
                                    : (isFirstRowOfGroup
                                        ? serialNumber.toString()
                                        : ''),
                                style: const TextStyle(
                                    color: Color(0xFF545454),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              )),
                              ...List.generate(columns.length, (colIndex) {
                                String cellValue = '';

                                if (colIndex == 0) {
                                  cellValue =
                                      (isAllSection || isFirstRowOfGroup) &&
                                              rowLength > 0
                                          ? currentRow[0]
                                          : '';
                                } else if (colIndex == 1) {
                                  cellValue =
                                      (isAllSection || isFirstRowOfGroup) &&
                                              rowLength > 1
                                          ? currentRow[1]
                                          : '';
                                } else if (colIndex < rowLength) {
                                  cellValue = currentRow[colIndex];
                                } else {
                                  print(
                                      'Debug: Column $colIndex - No data available');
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
              // ✅ Loading indicator at bottom
              ValueListenableBuilder<bool>(
                valueListenable: _isLoadingMore,
                builder: (context, isLoading, _) {
                  return isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: CircularProgressIndicator(color: Colors.blue),
                        )
                      : const SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getTableForFilter(String filter, BuildContext context) {
    return Consumer<AdminProviderTwo>(
      // ✅
      builder: (context, value, _) {
        switch (filter) {
          case 'Inventory In':
            return _buildDataTable(inventoryInColumns, value.inventoryInRows,
                context, value.isLoadingInventoryReports,
                isAllSection: false);

          case 'Inventory Out':
            return _buildDataTable(inventoryOutColumns, value.inventoryOutRows,
                context, value.isLoadingInventoryReports,
                isAllSection: false);

          case 'Route':
            return _buildDataTable(routeColumns, value.filteredRouteRows,
                context, value.isLoadingRouteReports,
                isAllSection: false);

          case 'SalesExecutive':
            return _buildDataTable(
                executiveColumns,
                value.filteredExecutiveRows,
                context,
                value.isLoadingExecutiveReports,
                isAllSection: false);

          case 'Warehouse':
            return _buildDataTable(wareHouseColumns, value.wareHouseRow,
                context, value.isLoadingInventoryReports,
                isAllSection: false);

          default:
            return _buildDataTable(
                allColumns, allRows, context, value.isLoadingInventoryReports,
                isAllSection: false);
        }
      },
    );
  }

  Widget _buildPagination(BuildContext context) {
    return Consumer<AdminProviderTwo>(
      builder: (context, storeProvider, child) {
        int currentPage = storeProvider.currentPage;
        int totalPageStoremanager = storeProvider.totalPageStoremanager;
        print(storeProvider.totalPageStoremanager.toString() + ' FKERJ FERJF ');
        if (totalPageStoremanager == 0) {
          return const SizedBox();
        }
        int startPage = (currentPage - 2).clamp(1, totalPageStoremanager);
        int endPage = (currentPage + 2).clamp(1, totalPageStoremanager);

        if (currentPage <= 2) {
          endPage = (5).clamp(1, totalPageStoremanager);
        } else if (currentPage >= totalPageStoremanager - 1) {
          startPage =
              (totalPageStoremanager - 4).clamp(1, totalPageStoremanager);
        }

        List<Widget> pageButtons = [];

        // Add first page + ellipsis if needed
        if (startPage > 1) {
          pageButtons.add(_pageButton(storeProvider, 1));
          if (startPage > 2) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
        }

        // Add main page numbers
        for (int i = startPage; i <= endPage; i++) {
          pageButtons.add(_pageButton(storeProvider, i));
        }

        // Add ellipsis + last page if needed
        if (endPage < totalPageStoremanager) {
          if (endPage < totalPageStoremanager - 1) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
          pageButtons.add(_pageButton(storeProvider, totalPageStoremanager));
        }

        print(storeProvider.currentPage.toString() +
            ' FL<ERFELF ' +
            storeProvider.totalPageStoremanager.toString());
        return Container(
          decoration: const BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Color(0x1F000000),
                offset: Offset(0, -1),
                blurRadius: 16.6,
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  if (storeProvider.currentPage > 1) {
                    storeProvider.goToPreviousPage();
                  }
                },
                color:
                    storeProvider.currentPage > 1 ? Colors.black : Colors.grey,
              ),
              ...pageButtons,
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  if (storeProvider.currentPage <
                      storeProvider.totalPageStoremanager) {
                    storeProvider.goToNextPage();
                  }
                },
                color: storeProvider.currentPage <
                        storeProvider.totalPageStoremanager
                    ? Colors.black
                    : Colors.grey,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPaginationInventoryReports(BuildContext context) {
    return Consumer<AdminProviderTwo>(
      builder: (context, storeProvider, child) {
        int currentPage = storeProvider.currentPage;
        int totalPages = storeProvider.totalPageStoremanager;

        if (totalPages == 0) {
          return const SizedBox(); // or show a loading indicator
        }

        int startPage = (currentPage - 2).clamp(1, totalPages);
        int endPage = (currentPage + 2).clamp(1, totalPages);

        if (currentPage <= 2) {
          endPage = (5).clamp(1, totalPages);
        } else if (currentPage >= totalPages - 1) {
          startPage = (totalPages - 4).clamp(1, totalPages);
        }

        List<Widget> pageButtons = [];

        if (startPage > 1) {
          pageButtons
              .add(_pageButtonInvetry(storeProvider, 1, forInventory: true));
          if (startPage > 2) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
        }

        for (int i = startPage; i <= endPage; i++) {
          pageButtons
              .add(_pageButtonInvetry(storeProvider, i, forInventory: true));
        }

        if (endPage < totalPages) {
          if (endPage < totalPages - 1) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
          pageButtons.add(_pageButtonInvetry(storeProvider, totalPages,
              forInventory: true));
        }

        return Container(
          decoration: const BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Color(0x1F000000),
                offset: Offset(0, -1),
                blurRadius: 16.6,
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  if (storeProvider.currentPage > 1) {
                    storeProvider.goToPreviousPageForInventoryReports();
                  }
                },
                color:
                    storeProvider.currentPage > 1 ? Colors.black : Colors.grey,
              ),
              ...pageButtons,
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  if (storeProvider.currentPage <
                      storeProvider.totalPageStoremanager) {
                    storeProvider.goToNextPageForInventoryReports();
                  }
                },
                color: storeProvider.currentPage <
                        storeProvider.totalPageStoremanager
                    ? Colors.black
                    : Colors.grey,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPaginationWareHouseReports(BuildContext context) {
    return Consumer<AdminProviderTwo>(
      builder: (context, storeProvider, child) {
        if (!storeProvider.isWareHousePaginationReady ||
            storeProvider.totalPageWareHouse <= 1) {
          return const SizedBox(); // or a spinner
        }

        int currentPage = storeProvider.currentPageWareHouse;
        int totalPages = storeProvider.totalPageWareHouse;

        int startPage = (currentPage - 2).clamp(1, totalPages);
        int endPage = (currentPage + 2).clamp(1, totalPages);

        if (currentPage <= 2) {
          endPage = 5.clamp(1, totalPages);
        } else if (currentPage >= totalPages - 1) {
          startPage = (totalPages - 4).clamp(1, totalPages);
        }

        List<Widget> pageButtons = [];

        if (startPage > 1) {
          pageButtons.add(_pageButtonInvetryWareHouse(storeProvider, 1,
              forWareHouse: true));
          if (startPage > 2) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
        }

        for (int i = startPage; i <= endPage; i++) {
          pageButtons.add(_pageButtonInvetryWareHouse(storeProvider, i,
              forWareHouse: true));
        }

        if (endPage < totalPages) {
          if (endPage < totalPages - 1) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
          pageButtons.add(_pageButtonInvetryWareHouse(storeProvider, totalPages,
              forWareHouse: true));
        }

        return Container(
          decoration: const BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Color(0x1F000000),
                offset: Offset(0, -1),
                blurRadius: 16.6,
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: currentPage > 1
                    ? () => storeProvider.goToPreviousPageForWareHouseReports()
                    : null,
                color: currentPage > 1 ? Colors.black : Colors.grey,
              ),
              ...pageButtons,
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: currentPage < totalPages
                    ? () => storeProvider.goToNextPageForWareHouseReports()
                    : null,
                color: currentPage < totalPages ? Colors.black : Colors.grey,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPaginationRouteReports(BuildContext context) {
    return Consumer<AdminProviderTwo>(
      builder: (context, provider, child) {
        int currentPage = provider.currentPageRoute;
        int totalPages = provider.totalPageRoute;

        if (totalPages == 0) {
          return const SizedBox();
        }

        // Calculate page range to display (e.g., 3 pages before and after current)
        int startPage = (currentPage - 2).clamp(1, totalPages);
        int endPage = (currentPage + 2).clamp(1, totalPages);

        List<Widget> pageButtons = [];
        for (int i = startPage; i <= endPage; i++) {
          final isSelected = i == currentPage;
          pageButtons.add(
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isSelected ? Colors.blue : Colors.grey.shade300,
                  foregroundColor: isSelected ? Colors.white : Colors.black,
                ),
                onPressed: () {
                  provider.jumpToRoutePage(i);
                },
                child: Text(i.toString()),
              ),
            ),
          );
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: currentPage > 1
                  ? () => provider.goToPreviousPageForRouteReports()
                  : null,
              color: currentPage > 1 ? Colors.black : Colors.grey,
            ),
            ...pageButtons,
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: currentPage < totalPages
                  ? () => provider.goToNextPageForRouteReports()
                  : null,
              color: currentPage < totalPages ? Colors.black : Colors.grey,
            ),
          ],
        );
      },
    );
  }

  Widget _buildPaginationExecutiveReports(BuildContext context) {
    return Consumer<AdminProviderTwo>(
      builder: (context, provider, child) {
        int currentPage = provider.currentPageExecutive;
        int totalPages = provider.totalPageExecutive;

        if (totalPages == 0) {
          return const SizedBox();
        }

        // Calculate page range to display (e.g., 3 pages before and after current)
        int startPage = (currentPage - 2).clamp(1, totalPages);
        int endPage = (currentPage + 2).clamp(1, totalPages);

        List<Widget> pageButtons = [];
        for (int i = startPage; i <= endPage; i++) {
          final isSelected = i == currentPage;
          pageButtons.add(
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isSelected ? Colors.blue : Colors.grey.shade300,
                  foregroundColor: isSelected ? Colors.white : Colors.black,
                ),
                onPressed: () {
                  provider.jumpToExecutivePage(i);
                },
                child: Text(i.toString()),
              ),
            ),
          );
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: currentPage > 1
                  ? () => provider.goToPreviousPageForExecutiveReports()
                  : null,
              color: currentPage > 1 ? Colors.black : Colors.grey,
            ),
            ...pageButtons,
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: currentPage < totalPages
                  ? () => provider.goToNextPageForExecutiveReports()
                  : null,
              color: currentPage < totalPages ? Colors.black : Colors.grey,
            ),
          ],
        );
      },
    );
  }

  Widget _pageButtonInvetry(AdminProviderTwo storeProvider, int page,
      {bool forInventory = false}) {
    return InkWell(
      // onTap: () {
      // if (page != storeProvider.currentPage) {
      //   if (forInventory) {
      //     storeProvider.jumpToPageForInventoryReports(page);
      //   } else {
      //     storeProvider.jumpToPage(page);
      //   }
      // }
      // },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: page == storeProvider.currentPage
              ? Colors.black
              : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          '$page',
          style: TextStyle(
            color:
                page == storeProvider.currentPage ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _pageButtonInvetryWareHouse(AdminProviderTwo provider, int pageNumber,
      {bool forWareHouse = false}) {
    final bool isSelected = forWareHouse
        ? provider.currentPageWareHouse == pageNumber
        : provider.currentPageStoreManager == pageNumber;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? Colors.blue : Colors.white,
          foregroundColor: isSelected ? Colors.white : Colors.black,
          minimumSize: const Size(40, 36),
          padding: EdgeInsets.zero,
        ),
        onPressed: () {
          if (forWareHouse) {
            provider.setCurrentPageWareHouse(pageNumber);
          } else {
            provider.setCurrentPageStoreManager(pageNumber);
          }
        },
        child: Text(pageNumber.toString()),
      ),
    );
  }

// Helper method for page button....
  Widget _pageButton(AdminProviderTwo provider, int page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: TextButton(
        // onPressed: (){
        //   print('Clicked on Text ');
        // },
        onPressed: () => provider.jumpToPage(page),
        child: Text(
          '$page',
          style: TextStyle(
            color: provider.currentPage == page
                ? const Color(0xFF3F9DE0)
                : Colors.grey,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
        backgroundColor: const Color(0xFFF4F4F4),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            // ✅ ADD THIS
            height: MediaQuery.of(context).size.height -
                32, // full height minus padding
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Consumer<AdminProviderTwo>(
                builder: (context11, filterProvider, child) {
                  return Column(
                    // mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  0, 4), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            sidebarProvider.isReportSidebarVisible == false
                                ? Container(
                                    height: 20,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      color: whiteF4F5,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: InkWell(
                                          onTap: () {
                                            sidebarProvider
                                                .toggleReportSidebarVisibility();
                                          },
                                          child: Image.asset(
                                            'assets/web/arrow-right-double.png',
                                            scale: 4,
                                          )),
                                    ),
                                  )
                                : SizedBox(),
                            SizedBox(width: 16),
                            Text_Widget(
                              text: "Store Report",
                              fontSize: 18,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT10,
                      // Filter Chips
                      // SingleChildScrollView(
                      //   scrollDirection: Axis.horizontal,
                      //   child:
                      Container(
                        padding: const EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width - 32,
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

                            return Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: InkWell(
                                  onTap: () {
                                    final value = Provider.of<AdminProviderTwo>(
                                        context,
                                        listen: false);
                                    value
                                        .clearDateFiltersCurrentReportInventoryIn();
                                    value
                                        .clearDateFiltersCurrentReportInventoryOut();
                                    value.clearDropdownSelection();
                                    value.clearDate();
                                    if (isBranchManager) {
                                      if (widget.branchRegionId != null) {
                                        value.setSelectedRegion(
                                          widget.branchRegionId!,
                                          effectiveBranchRegionName ?? '',
                                        );
                                      }
                                    } else {
                                      value.clearRegionFilter();
                                    }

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
                                        value.getInventoryInOutReports(
                                            "Inventory In");
                                        value.calculateTotalPagesInvetry(
                                            'Inventory In');
                                        break;
                                      case 1: // Inventory Out
                                        value.currentPage = 1;
                                        value.getInventoryInOutReports("OUT");
                                        value.calculateTotalPagesInvetry('OUT');
                                        break;
                                      case 2: // Route
                                        value.currentPage = 1;
                                        value.getRouteTransferReports();
                                        value.calculateTotalPagesRouteReports();
                                        break;
                                      case 3: // SalesExecutive
                                        value
                                            .calculateTotalPagesExecutiveReports();
                                        value.getExecutiveTransferReports();
                                        value.setSelectedForCurrentExecutiveReport(
                                            ''); // Add this line to clear executive

                                        break;
                                      case 4: // Warehouse
                                        value
                                            .calculateTotalPagesWareHouseReports();
                                        value.getWareHouseTransferReports();
                                        break;
                                    }

                                    filterProvider.setSelectedFilter(filter);
                                    print('RJEKERKF');
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.only(
                                        top: 10, bottom: 10, left: 8, right: 8),
                                    decoration: BoxDecoration(
                                      color: filterProvider.selectedFilter ==
                                              filter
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/petBottles/inventoryIcon.png",
                                          scale: 3.5,
                                          color:
                                              filterProvider.selectedFilter ==
                                                      filter
                                                  ? Colors.white
                                                  : Colors.black,
                                        ),
                                        sizedBoxWT8,
                                        Text(
                                          filter,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color:
                                                filterProvider.selectedFilter ==
                                                        filter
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
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      // ),
                      sizedBoxHT10,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                if (filterProvider.selectedFilter ==
                                    'Route') ...[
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
                                _buildPeriodicDateFieldCurrentReport(context),
                                sizedBoxWT30,
                                // if (filterProvider.selectedFilter == 'Inventory In' ||
                                //     filterProvider.selectedFilter == 'Inventory Out') ...[
                                //   Expanded(
                                //     // child: productionUnitDropdown("Select Production Unit"),
                                //     child: productionUnitDropdown("From"),
                                //   ),
                                //   sizedBoxWT10,
                                // ],
                                //
                                //
                                // Expanded(
                                //     child: RegionFilterDropdown("To")
                                // ),

                                if (filterProvider.selectedFilter ==
                                        'Inventory In' ||
                                    filterProvider.selectedFilter ==
                                        'Inventory Out') ...[
                                  Expanded(
                                    child: productionUnitDropdown("From"),
                                  ),
                                  sizedBoxWT10,
                                  Expanded(
                                    child: RegionFilterDropdown("To"),
                                  ),
                                  sizedBoxWT10,
                                ] else ...[
                                  Expanded(
                                    child:
                                        RegionFilterDropdown("Select Region"),
                                  ),
                                  sizedBoxWT10,
                                ],
                                sizedBoxWT10,

                                Expanded(
                                    child: productDropDown("Select Product")),
                                sizedBoxWT10,

                                // Executive dropdown - only show for SalesExecutive filter
                                if (Provider.of<AdminProviderTwo>(context)
                                        .selectedFilter ==
                                    'SalesExecutive')
                                  Expanded(
                                    child: _buildExecutiveDropdown(
                                        "Select Executive", context),
                                  ),
                                sizedBoxWT10,
                                Consumer<AdminProviderTwo>(
                                    builder: (context, value, _) {
                                  return InkWell(
                                    onTap: () async {
                                      await value.downloadStoreReportAsExcel();

                                      // handleDownloadExcel(context);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 30),
                                      decoration: BoxDecoration(
                                          color: blue3F9D,
                                          borderRadius:
                                              BorderRadius.circular(27)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/icons/excel.png',
                                            scale: 4,
                                            color: whiteFFFF,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: 'Download',
                                            fontSize: 15,
                                            fontweight: FontWeight.w500,
                                            color: whiteF4F4,
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                                sizedBoxWT10,

                                InkWell(
                                  onTap: () {
                                    final productProvider =
                                        Provider.of<AdminProviderTwo>(context,
                                            listen: false);
                                    final dateProvider =
                                        Provider.of<AdminProviderTwo>(context,
                                            listen: false);
                                    dateProvider
                                        .clearDateFiltersCurrentReportInventoryIn();
                                    dateProvider
                                        .clearDateFiltersCurrentReportInventoryOut();
                                    dateProvider
                                        .clearDateFiltersCurrentReportRoute();
                                    dateProvider
                                        .clearDateFiltersCurrentReportWareHouse();
                                    dateProvider.clearAllTransferDateFilters();
                                    dateProvider
                                        .clearDateFiltersExecutiveReport();
                                    productProvider.clearDropdownSelection();
                                    if (isBranchManager) {
                                      if (widget.branchRegionId != null) {
                                        productProvider.setSelectedRegion(
                                          widget.branchRegionId!,
                                          effectiveBranchRegionName ?? '',
                                        );
                                      }
                                    } else {
                                      productProvider.clearRegionFilter();
                                    }

                                    productProvider.selectType('');
                                    productProvider.routeController?.clear();
                                    productProvider
                                        .setSelectedFilter('Inventory In');
                                    productProvider.getInventoryInOutReports(
                                        "Inventory In");
                                    productProvider
                                        .getInventoryInOutReports("Out");
                                    productProvider.getRouteTransferReports();
                                    productProvider
                                        .getExecutiveTransferReports();
                                    productProvider
                                        .getWareHouseTransferReports();
                                    productProvider.allStoreTransferList
                                        .clear();
                                    productProvider.allRows.clear();
                                    productProvider.calculateTotalPages();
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
                    ],
                  );
                },
              ),
            ),
          ),
        ));
  }

  Widget _buildPeriodicDateFieldCurrentReport(BuildContext context) {
    return Consumer<AdminProviderTwo>(
      builder: (context, adminPro, _) {
        DateTime? activeFromDate;
        DateTime? activeToDate;

        switch (adminPro.selectedFilter) {
          case 'SalesExecutive':
            activeFromDate = adminPro.fromDateExecutiveReport;
            activeToDate = adminPro.toDateExecutiveReport;
            break;
          case 'Warehouse':
            activeFromDate = adminPro.fromDateCurrentReportWareHouse;
            activeToDate = adminPro.toDateCurrentReportWareHouse;
            break;
          case 'Route':
            activeFromDate = adminPro.fromDateCurrentReportRoute;
            activeToDate = adminPro.toDateCurrentReportRoute;
            break;
          case 'Inventory In':
            activeFromDate = adminPro.fromDateCurrentReportInventoryIn;
            activeToDate = adminPro.toDateCurrentReportInventoryIn;
            break;
          case 'Inventory Out':
            activeFromDate = adminPro.fromDateCurrentReportInventoryOut;
            activeToDate = adminPro.toDateCurrentReportInventoryOut;
            break;
          case 'All':
            activeFromDate = adminPro.transferAlReporFromDate;
            activeToDate = adminPro.transferAlReporToDate;
            break;
        }

        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                bool isManual = false;
                final startController = TextEditingController(
                  text: activeFromDate != null
                      ? DateFormat('dd/MM/yyyy').format(activeFromDate)
                      : "",
                );
                final endController = TextEditingController(
                  text: activeToDate != null
                      ? DateFormat('dd/MM/yyyy').format(activeToDate)
                      : "",
                );

                DateTime? tempFromDate = activeFromDate;
                DateTime? tempToDate = activeToDate;

                return StatefulBuilder(
                  builder: (context, setState) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(isManual ? "Enter Dates" : "Select Date Range",
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: Icon(
                                isManual ? Icons.calendar_today : Icons.edit,
                                color: Colors.blue),
                            onPressed: () =>
                                setState(() => isManual = !isManual),
                          ),
                        ],
                      ),
                      content: SizedBox(
                        height: 320,
                        width: 300,
                        child: isManual
                            ? Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(height: 20),
                                  TextField(
                                    controller: startController,
                                    keyboardType: TextInputType.datetime,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(10),
                                      DateInputFormatter()
                                    ],
                                    decoration: InputDecoration(
                                        labelText: "From Date (DD/MM/YYYY)",
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12))),
                                  ),
                                  const SizedBox(height: 20),
                                  TextField(
                                    controller: endController,
                                    keyboardType: TextInputType.datetime,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(10),
                                      DateInputFormatter()
                                    ],
                                    decoration: InputDecoration(
                                        labelText: "To Date (DD/MM/YYYY)",
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12))),
                                  ),
                                ],
                              )
                            : SfDateRangePicker(
                                selectionMode:
                                    DateRangePickerSelectionMode.range,
                                onSelectionChanged:
                                    (DateRangePickerSelectionChangedArgs args) {
                                  if (args.value is PickerDateRange) {
                                    tempFromDate = args.value.startDate;
                                    tempToDate = args.value.endDate;
                                  }
                                },
                                initialSelectedRange: PickerDateRange(
                                  tempFromDate,
                                  tempToDate,
                                ),
                                maxDate: DateTime.now(),
                              ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () async {
                            switch (adminPro.selectedFilter) {
                              case 'SalesExecutive':
                                adminPro.setFromDateExecutiveReport(null);
                                adminPro.setToDateExecutiveReport(null);
                                break;
                              case 'Warehouse':
                                adminPro
                                    .setFromDateCurrentReportWareHouse(null);
                                adminPro.setToDateCurrentReportWareHouse(null);
                                break;
                              case 'Route':
                                adminPro.setFromDateCurrentReportRoute(null);
                                adminPro.setToDateCurrentReportRoute(null);
                                break;
                              case 'Inventory In':
                                adminPro.setFromDateCurrentReport(null);
                                adminPro
                                    .setToDateCurrentReportInventoryIn(null);
                                break;
                              case 'Inventory Out':
                                adminPro
                                    .setFromDateCurrentReportInventoryOut(null);
                                adminPro
                                    .setToDateCurrentReportInventoryOut(null);
                                break;
                              case 'All':
                                adminPro.setAllTransferFromDate(null);
                                adminPro.setAllTransferToDate(null);
                                break;
                            }
                            await adminPro.applyAllFiltersUniformly();
                            Navigator.pop(context);
                          },
                          child: const Text("Clear",
                              style: TextStyle(color: Colors.grey)),
                        ),
                        TextButton(
                          onPressed: () async {
                            if (isManual) {
                              try {
                                tempFromDate = DateFormat('dd/MM/yyyy')
                                    .parse(startController.text);
                                tempToDate = DateFormat('dd/MM/yyyy')
                                    .parse(endController.text);
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text("Invalid date format!")));
                                return;
                              }
                            }

                            switch (adminPro.selectedFilter) {
                              case 'SalesExecutive':
                                adminPro
                                    .setFromDateExecutiveReport(tempFromDate);
                                adminPro.setToDateExecutiveReport(tempToDate);
                                break;
                              case 'Warehouse':
                                adminPro.setFromDateCurrentReportWareHouse(
                                    tempFromDate);
                                adminPro.setToDateCurrentReportWareHouse(
                                    tempToDate);
                                break;
                              case 'Route':
                                adminPro.setFromDateCurrentReportRoute(
                                    tempFromDate);
                                adminPro
                                    .setToDateCurrentReportRoute(tempToDate);
                                break;
                              case 'Inventory In':
                                adminPro.setFromDateCurrentReport(tempFromDate);
                                adminPro.setToDateCurrentReportInventoryIn(
                                    tempToDate);
                                break;
                              case 'Inventory Out':
                                adminPro.setFromDateCurrentReportInventoryOut(
                                    tempFromDate);
                                adminPro.setToDateCurrentReportInventoryOut(
                                    tempToDate);
                                break;
                              case 'All':
                                adminPro.setAllTransferFromDate(tempFromDate);
                                adminPro.setAllTransferToDate(tempToDate);
                                break;
                            }

                            await adminPro.applyAllFiltersUniformly();
                            Navigator.pop(context);
                          },
                          child: const Text("OK",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ]),
            height: 50,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.calendar_month, size: 18, color: grey5454),
                const SizedBox(width: 8),
                Text(
                  activeFromDate != null && activeToDate != null
                      ? "${DateFormat('dd/MM/yy').format(activeFromDate)} - ${DateFormat('dd/MM/yy').format(activeToDate)}"
                      : "Select Period",
                  style: TextStyle(
                    fontSize: 13,
                    color: activeFromDate != null ? Colors.black : grey5454,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDateFieldCurrentReport(
      String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final dateProvider =
            Provider.of<AdminProviderTwo>(context, listen: false);
        final productProvider =
            Provider.of<AdminProviderTwo>(context, listen: false);

        DateTime initialDate;
        DateTime finalDate;
        DateTime firstDate = DateTime(2000);
        DateTime lastDate = DateTime.now();

        print(productProvider.selectedFilter + ' KFJERFERKF ');
        // Handle initialDate based on the currently selected filter
        if (productProvider.selectedFilter == "SalesExecutive") {
          if (isFromDate) {
            initialDate =
                dateProvider.fromDateExecutiveReport ?? DateTime.now();
          } else {
            initialDate = dateProvider.toDateExecutiveReport ?? DateTime.now();
          }
        } else if (productProvider.selectedFilter == "Warehouse") {
          if (isFromDate) {
            initialDate =
                dateProvider.fromDateCurrentReportWareHouse ?? DateTime.now();
          } else {
            initialDate =
                dateProvider.toDateCurrentReportWareHouse ?? DateTime.now();
          }
        } else if (productProvider.selectedFilter == "Route") {
          if (isFromDate) {
            initialDate =
                dateProvider.fromDateCurrentReportRoute ?? DateTime.now();
          } else {
            initialDate =
                dateProvider.toDateCurrentReportRoute ?? DateTime.now();
          }
        } else if (productProvider.selectedFilter == "Inventory In") {
          if (isFromDate) {
            initialDate =
                dateProvider.fromDateCurrentReportInventoryIn ?? DateTime.now();
          } else {
            initialDate =
                dateProvider.toDateCurrentReportInventoryIn ?? DateTime.now();
          }
        } else if (productProvider.selectedFilter == "Inventory Out") {
          if (isFromDate) {
            initialDate = dateProvider.fromDateCurrentReportInventoryOut ??
                DateTime.now();
          } else {
            initialDate =
                dateProvider.toDateCurrentReportInventoryOut ?? DateTime.now();
          }
        } else {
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

        // if (selectedDate != null) {
        //   if (productProvider.selectedFilter == "SalesExecutive") {
        //     if (isFromDate) {
        //       dateProvider.setFromDateExecutiveReport(selectedDate);
        //     } else {
        //       dateProvider.setToDateExecutiveReport(selectedDate);
        //       if (dateProvider.fromDateExecutiveReport != null &&
        //           dateProvider.toDateExecutiveReport != null) {
        //         await dateProvider.getExecutiveTransferReports(
        //           productId: dateProvider.selectedSalesExecutiveProduct,
        //           fromDate: dateProvider.fromDateExecutiveReport,
        //           toDate: dateProvider.toDateExecutiveReport,
        //         );
        //       }
        //     }
        //   } else if (productProvider.selectedFilter == "Warehouse") {
        //     if (isFromDate) {
        //       dateProvider.setFromDateCurrentReportWareHouse(selectedDate);
        //     } else {
        //       dateProvider.setToDateCurrentReportWareHouse(selectedDate);
        //       if (dateProvider.fromDateCurrentReportWareHouse != null &&
        //           dateProvider.toDateCurrentReportWareHouse != null) {
        //         await dateProvider.getWareHouseTransferReports(
        //           productId: dateProvider.selectedWarehouseProduct,
        //           fromDate: dateProvider.fromDateCurrentReportWareHouse,
        //           toDate: dateProvider.toDateCurrentReportWareHouse,
        //         );
        //       }
        //     }
        //   } else if (productProvider.selectedFilter == "Route") {
        //     if (isFromDate) {
        //       dateProvider.setFromDateCurrentReportRoute(selectedDate);
        //     } else {
        //       dateProvider.setToDateCurrentReportRoute(selectedDate);
        //       if (dateProvider.fromDateCurrentReportRoute != null &&
        //           dateProvider.toDateCurrentReportRoute != null) {
        //         await dateProvider.getRouteTransferReports(
        //           productId: dateProvider.selectedRouteProduct,
        //           fromDate: dateProvider.fromDateCurrentReportRoute,
        //           toDate: dateProvider.toDateCurrentReportRoute,
        //         );
        //       }
        //     }
        //   } else if (productProvider.selectedFilter == "Inventory In") {
        //     if (isFromDate) {
        //       dateProvider.setFromDateCurrentReport(selectedDate);
        //       if (dateProvider.fromDateCurrentReportInventoryIn != null &&
        //           dateProvider.toDateCurrentReportInventoryIn != null) {
        //         await dateProvider.getInventoryInOutReports(
        //           'Inventory In',
        //           productId: dateProvider.selectedProductInventoryIn,
        //           fromDate: dateProvider.fromDateCurrentReportInventoryIn,
        //           toDate: dateProvider.toDateCurrentReportInventoryIn,
        //         );
        //       }
        //     } else {
        //       dateProvider.setToDateCurrentReportInventoryIn(selectedDate);
        //     }
        //   } else if (productProvider.selectedFilter == "Inventory Out") {
        //     if (isFromDate) {
        //       dateProvider.setFromDateCurrentReportInventoryOut(selectedDate);
        //       if (dateProvider.fromDateCurrentReportInventoryOut != null &&
        //           dateProvider.toDateCurrentReportInventoryOut != null) {
        //         await dateProvider.getInventoryInOutReports(
        //           'OUT',
        //           productId: dateProvider.selectedProductInventoryOut,
        //           fromDate: dateProvider.fromDateCurrentReportInventoryOut,
        //           toDate: dateProvider.toDateCurrentReportInventoryOut,
        //         );
        //       }
        //     } else {
        //       dateProvider.setToDateCurrentReportInventoryOut(selectedDate);
        //       if (dateProvider.fromDateCurrentReportInventoryOut != null &&
        //           dateProvider.toDateCurrentReportInventoryOut != null) {
        //         await dateProvider.getInventoryInOutReports(
        //           'OUT',
        //           productId: dateProvider.selectedProductInventoryOut,
        //           fromDate: dateProvider.fromDateCurrentReportInventoryOut,
        //           toDate: dateProvider.toDateCurrentReportInventoryOut,
        //         );
        //       }
        //     }
        //   } else if (productProvider.selectedFilter == "All") {
        //     if (isFromDate) {
        //       dateProvider.setAllTransferFromDate(selectedDate);
        //     } else {
        //       dateProvider.setAllTransferToDate(selectedDate);
        //     }
        //   }
        //
        //
        //   if (productProvider.selectedFilter == "SalesExecutive") {
        //     if (dateProvider.fromDateExecutiveReport != null && dateProvider.toDateExecutiveReport != null) {
        //       dateProvider.applyExecutiveReportFilters();
        //     }
        //   } else if (productProvider.selectedFilter == "Route") {
        //     if (dateProvider.fromDateCurrentReportRoute != null && dateProvider.toDateCurrentReportRoute != null) {
        //       dateProvider.applyRouteReportFilters();
        //     }
        //   } else {
        //     dateProvider.applyAllFilters();
        //   }
        // }
        if (selectedDate != null) {
          // Set the date based on current filter
          if (productProvider.selectedFilter == "SalesExecutive") {
            if (isFromDate) {
              dateProvider.setFromDateExecutiveReport(selectedDate);
            } else {
              dateProvider.setToDateExecutiveReport(selectedDate);
            }
          } else if (productProvider.selectedFilter == "Warehouse") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReportWareHouse(selectedDate);
            } else {
              dateProvider.setToDateCurrentReportWareHouse(selectedDate);
            }
          } else if (productProvider.selectedFilter == "Route") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReportRoute(selectedDate);
            } else {
              dateProvider.setToDateCurrentReportRoute(selectedDate);
            }
          } else if (productProvider.selectedFilter == "Inventory In") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReport(selectedDate);
            } else {
              dateProvider.setToDateCurrentReportInventoryIn(selectedDate);
            }
          } else if (productProvider.selectedFilter == "Inventory Out") {
            if (isFromDate) {
              dateProvider.setFromDateCurrentReportInventoryOut(selectedDate);
            } else {
              dateProvider.setToDateCurrentReportInventoryOut(selectedDate);
            }
          } else if (productProvider.selectedFilter == "All") {
            if (isFromDate) {
              dateProvider.setAllTransferFromDate(selectedDate);
            } else {
              dateProvider.setAllTransferToDate(selectedDate);
            }
          }

          // Use unified filter application
          await dateProvider.applyAllFiltersUniformly();
        }
      },
      child: Consumer<AdminProviderTwo>(
        builder: (context, dateProvider, child) {
          String displayText = label;
          final dateFormatter = DateFormat('dd/MM/yyyy');
          final productProvider =
              Provider.of<AdminProviderTwo>(context, listen: false);

          // Display the appropriate date based on the selected filter
          if (productProvider.selectedFilter == "SalesExecutive") {
            if (isFromDate && dateProvider.fromDateExecutiveReport != null) {
              displayText =
                  dateFormatter.format(dateProvider.fromDateExecutiveReport!);
            } else if (!isFromDate &&
                dateProvider.toDateExecutiveReport != null) {
              displayText =
                  dateFormatter.format(dateProvider.toDateExecutiveReport!);
            }
          } else if (productProvider.selectedFilter == "Warehouse") {
            if (isFromDate &&
                dateProvider.fromDateCurrentReportWareHouse != null) {
              displayText = dateFormatter
                  .format(dateProvider.fromDateCurrentReportWareHouse!);
            } else if (!isFromDate &&
                dateProvider.toDateCurrentReportWareHouse != null) {
              displayText = dateFormatter
                  .format(dateProvider.toDateCurrentReportWareHouse!);
            }
          } else if (productProvider.selectedFilter == "Route") {
            if (isFromDate && dateProvider.fromDateCurrentReportRoute != null) {
              displayText = dateFormatter
                  .format(dateProvider.fromDateCurrentReportRoute!);
            } else if (!isFromDate &&
                dateProvider.toDateCurrentReportRoute != null) {
              displayText =
                  dateFormatter.format(dateProvider.toDateCurrentReportRoute!);
            }
          } else if (productProvider.selectedFilter == "Inventory In") {
            if (isFromDate &&
                dateProvider.fromDateCurrentReportInventoryIn != null) {
              displayText = dateFormatter
                  .format(dateProvider.fromDateCurrentReportInventoryIn!);
            } else if (!isFromDate &&
                dateProvider.toDateCurrentReportInventoryIn != null) {
              displayText = dateFormatter
                  .format(dateProvider.toDateCurrentReportInventoryIn!);
            }
          } else if (productProvider.selectedFilter == "Inventory Out") {
            if (isFromDate &&
                dateProvider.fromDateCurrentReportInventoryOut != null) {
              displayText = dateFormatter
                  .format(dateProvider.fromDateCurrentReportInventoryOut!);
            } else if (!isFromDate &&
                dateProvider.toDateCurrentReportInventoryOut != null) {
              displayText = dateFormatter
                  .format(dateProvider.toDateCurrentReportInventoryOut!);
            }
          } else if (productProvider.selectedFilter == "All") {
            if (isFromDate && dateProvider.transferAlReporFromDate != null) {
              displayText =
                  dateFormatter.format(dateProvider.transferAlReporFromDate!);
            } else if (!isFromDate &&
                dateProvider.transferAlReporToDate != null) {
              displayText =
                  dateFormatter.format(dateProvider.transferAlReporToDate!);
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
                  child: Icon(Icons.calendar_month_outlined,
                      size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Widget _buildDateFieldCurrentReport(String label, bool isFromDate, BuildContext context) {
  //   return GestureDetector(
  //     onTap: () async {
  //       final dateProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
  //       final productProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
  //
  //       DateTime initialDate;
  //       DateTime finalDate;
  //       DateTime firstDate = DateTime(2000);
  //       DateTime lastDate = DateTime.now();
  //
  //       print(productProvider.selectedFilter+' KFJERFERKF ');
  //
  //       // Handle initialDate based on the currently selected filter
  //       if (productProvider.selectedFilter == "SalesExecutive") {
  //         if (isFromDate) {
  //           initialDate = dateProvider.fromDateExecutiveReport ?? DateTime.now();
  //         } else {
  //           initialDate = dateProvider.toDateExecutiveReport ?? DateTime.now();
  //         }
  //       }
  //       else if (productProvider.selectedFilter == "Warehouse") {
  //         if (isFromDate) {
  //           initialDate = dateProvider.fromDateCurrentReportWareHouse ?? DateTime.now();
  //         } else {
  //           initialDate = dateProvider.toDateCurrentReportWareHouse ?? DateTime.now();
  //         }
  //       }
  //       else if (productProvider.selectedFilter == "Route") {
  //         if (isFromDate) {
  //           initialDate = dateProvider.fromDateCurrentReportRoute ?? DateTime.now();
  //         } else {
  //           initialDate = dateProvider.toDateCurrentReportRoute ?? DateTime.now();
  //         }
  //       }
  //       else if (productProvider.selectedFilter == "Inventory In") {
  //         if (isFromDate) {
  //           initialDate = dateProvider.fromDateCurrentReportInventoryIn ?? DateTime.now();
  //         } else {
  //           initialDate = dateProvider.toDateCurrentReportInventoryIn ?? DateTime.now();
  //         }
  //       }
  //       else if (productProvider.selectedFilter == "Inventory Out") {
  //         if (isFromDate) {
  //           initialDate = dateProvider.fromDateCurrentReportInventoryOut ?? DateTime.now();
  //         } else {
  //           initialDate = dateProvider.toDateCurrentReportInventoryOut ?? DateTime.now();
  //         }
  //       }
  //       else {
  //         initialDate = DateTime.now();
  //       }
  //
  //       if (!isFromDate) {
  //         DateTime? fromDate;
  //         if (productProvider.selectedFilter == "SalesExecutive") {
  //           fromDate = dateProvider.fromDateExecutiveReport;
  //         } else if (productProvider.selectedFilter == "Warehouse") {
  //           fromDate = dateProvider.fromDateCurrentReportWareHouse;
  //         } else if (productProvider.selectedFilter == "Route") {
  //           fromDate = dateProvider.fromDateCurrentReportRoute;
  //         } else if (productProvider.selectedFilter == "Inventory In") {
  //           fromDate = dateProvider.fromDateCurrentReportInventoryIn;
  //         } else if (productProvider.selectedFilter == "Inventory Out") {
  //           fromDate = dateProvider.fromDateCurrentReportInventoryOut;
  //         }
  //
  //         if (fromDate != null) {
  //           firstDate = fromDate;
  //         }
  //       }
  //
  //       if (initialDate.isAfter(lastDate)) {
  //         initialDate = lastDate;
  //       }
  //       if (initialDate.isBefore(firstDate)) {
  //         initialDate = firstDate;
  //       }
  //
  //       DateTime? selectedDate = await showDatePicker(
  //         context: context,
  //         initialDate: initialDate,
  //         firstDate: firstDate,
  //         lastDate: lastDate,
  //       );
  //
  //       if (selectedDate != null) {
  //         if (productProvider.selectedFilter == "SalesExecutive") {
  //           if (isFromDate) {
  //             dateProvider.setFromDateExecutiveReport(selectedDate);
  //           } else {
  //             dateProvider.setToDateExecutiveReport(selectedDate);
  //           }
  //
  //
  //           if (dateProvider.fromDateExecutiveReport != null &&
  //               dateProvider.toDateExecutiveReport != null) {
  //             print('Calling Executive API with dates: ${dateProvider.fromDateExecutiveReport} to ${dateProvider.toDateExecutiveReport}');
  //             await dateProvider.getExecutiveTransferReports(
  //               productId: dateProvider.selectedSalesExecutiveProduct,
  //               fromDate: dateProvider.fromDateExecutiveReport,
  //               toDate: dateProvider.toDateExecutiveReport,
  //             );
  //           }
  //         } else if (productProvider.selectedFilter == "Warehouse") {
  //           if (isFromDate) {
  //             dateProvider.setFromDateCurrentReportWareHouse(selectedDate);
  //           } else {
  //             dateProvider.setToDateCurrentReportWareHouse(selectedDate);
  //           }
  //
  //
  //           if (dateProvider.fromDateCurrentReportWareHouse != null &&
  //               dateProvider.toDateCurrentReportWareHouse != null) {
  //             await dateProvider.getWareHouseTransferReports(
  //               productId: dateProvider.selectedWarehouseProduct,
  //               fromDate: dateProvider.fromDateCurrentReportWareHouse,
  //               toDate: dateProvider.toDateCurrentReportWareHouse,
  //             );
  //           }
  //         } else if (productProvider.selectedFilter == "Route") {
  //           if (isFromDate) {
  //             dateProvider.setFromDateCurrentReportRoute(selectedDate);
  //           } else {
  //             dateProvider.setToDateCurrentReportRoute(selectedDate);
  //           }
  //
  //
  //           if (dateProvider.fromDateCurrentReportRoute != null &&
  //               dateProvider.toDateCurrentReportRoute != null) {
  //             await dateProvider.getRouteTransferReports(
  //               productId: dateProvider.selectedRouteProduct,
  //               fromDate: dateProvider.fromDateCurrentReportRoute,
  //               toDate: dateProvider.toDateCurrentReportRoute,
  //             );
  //           }
  //         } else if (productProvider.selectedFilter == "Inventory In") {
  //           if (isFromDate) {
  //             dateProvider.setFromDateCurrentReport(selectedDate);
  //           } else {
  //             dateProvider.setToDateCurrentReportInventoryIn(selectedDate);
  //           }
  //
  //
  //           if (dateProvider.fromDateCurrentReportInventoryIn != null &&
  //               dateProvider.toDateCurrentReportInventoryIn != null) {
  //             await dateProvider.getInventoryInOutReports(
  //               'Inventory In',
  //               productId: dateProvider.selectedProductInventoryIn,
  //               fromDate: dateProvider.fromDateCurrentReportInventoryIn,
  //               toDate: dateProvider.toDateCurrentReportInventoryIn,
  //             );
  //           }
  //         } else if (productProvider.selectedFilter == "Inventory Out") {
  //           if (isFromDate) {
  //             dateProvider.setFromDateCurrentReportInventoryOut(selectedDate);
  //           } else {
  //             dateProvider.setToDateCurrentReportInventoryOut(selectedDate);
  //           }
  //
  //
  //           if (dateProvider.fromDateCurrentReportInventoryOut != null &&
  //               dateProvider.toDateCurrentReportInventoryOut != null) {
  //             await dateProvider.getInventoryInOutReports(
  //               'OUT',
  //               productId: dateProvider.selectedProductInventoryOut,
  //               fromDate: dateProvider.fromDateCurrentReportInventoryOut,
  //               toDate: dateProvider.toDateCurrentReportInventoryOut,
  //             );
  //           }
  //         } else if (productProvider.selectedFilter == "All") {
  //           if (isFromDate) {
  //             dateProvider.setAllTransferFromDate(selectedDate);
  //           } else {
  //             dateProvider.setAllTransferToDate(selectedDate);
  //           }
  //         }
  //
  //         // Apply filters
  //         if (productProvider.selectedFilter == "SalesExecutive") {
  //           if (dateProvider.fromDateExecutiveReport != null && dateProvider.toDateExecutiveReport != null) {
  //             dateProvider.applyExecutiveReportFilters();
  //           }
  //         } else if (productProvider.selectedFilter == "Route") {
  //           if (dateProvider.fromDateCurrentReportRoute != null && dateProvider.toDateCurrentReportRoute != null) {
  //             dateProvider.applyRouteReportFilters();
  //           }
  //         } else {
  //           dateProvider.applyAllFilters();
  //         }
  //       }
  //     },
  //     child: Consumer<StoreManagerWebProvider>(
  //       builder: (context, dateProvider, child) {
  //         String displayText = label;
  //         final dateFormatter = DateFormat('dd/MM/yyyy');
  //         final productProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
  //
  //         // Display the appropriate date based on the selected filter
  //         if (productProvider.selectedFilter == "SalesExecutive") {
  //           if (isFromDate && dateProvider.fromDateExecutiveReport != null) {
  //             displayText = dateFormatter.format(dateProvider.fromDateExecutiveReport!);
  //           } else if (!isFromDate && dateProvider.toDateExecutiveReport != null) {
  //             displayText = dateFormatter.format(dateProvider.toDateExecutiveReport!);
  //           }
  //         } else if (productProvider.selectedFilter == "Warehouse") {
  //           if (isFromDate && dateProvider.fromDateCurrentReportWareHouse != null) {
  //             displayText = dateFormatter.format(dateProvider.fromDateCurrentReportWareHouse!);
  //           } else if (!isFromDate && dateProvider.toDateCurrentReportWareHouse != null) {
  //             displayText = dateFormatter.format(dateProvider.toDateCurrentReportWareHouse!);
  //           }
  //         } else if (productProvider.selectedFilter == "Route") {
  //           if (isFromDate && dateProvider.fromDateCurrentReportRoute != null) {
  //             displayText = dateFormatter.format(dateProvider.fromDateCurrentReportRoute!);
  //           } else if (!isFromDate && dateProvider.toDateCurrentReportRoute != null) {
  //             displayText = dateFormatter.format(dateProvider.toDateCurrentReportRoute!);
  //           }
  //         } else if (productProvider.selectedFilter == "Inventory In") {
  //           if (isFromDate && dateProvider.fromDateCurrentReportInventoryIn != null) {
  //             displayText = dateFormatter.format(dateProvider.fromDateCurrentReportInventoryIn!);
  //           } else if (!isFromDate && dateProvider.toDateCurrentReportInventoryIn != null) {
  //             displayText = dateFormatter.format(dateProvider.toDateCurrentReportInventoryIn!);
  //           }
  //         } else if (productProvider.selectedFilter == "Inventory Out") {
  //           if (isFromDate && dateProvider.fromDateCurrentReportInventoryOut != null) {
  //             displayText = dateFormatter.format(dateProvider.fromDateCurrentReportInventoryOut!);
  //           } else if (!isFromDate && dateProvider.toDateCurrentReportInventoryOut != null) {
  //             displayText = dateFormatter.format(dateProvider.toDateCurrentReportInventoryOut!);
  //           }
  //         } else if (productProvider.selectedFilter == "All") {
  //           if (isFromDate && dateProvider.transferAlReporFromDate != null) {
  //             displayText = dateFormatter.format(dateProvider.transferAlReporFromDate!);
  //           } else if (!isFromDate && dateProvider.transferAlReporToDate != null) {
  //             displayText = dateFormatter.format(dateProvider.transferAlReporToDate!);
  //           }
  //         }
  //
  //         return Container(
  //           decoration: BoxDecoration(
  //             border: Border.all(color: Colors.grey.shade300),
  //             borderRadius: BorderRadius.circular(8),
  //           ),
  //           child: Stack(
  //             children: [
  //               Padding(
  //                 padding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
  //                 child: Text(
  //                   displayText,
  //                   style: TextStyle(
  //                     color: Colors.grey.shade600,
  //                     fontSize: 14,
  //                   ),
  //                 ),
  //               ),
  //               const Positioned(
  //                 left: 12,
  //                 top: 12,
  //                 child: Icon(Icons.calendar_month_outlined, size: 20, color: Colors.black),
  //               ),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  // SaleseExecutive.....
  Widget _buildExecutiveDropdown(String hint, BuildContext context) {
    return Consumer<AdminProviderTwo>(
      builder: (context, provider, child) {
        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: provider.selectedExecutiveForCurrentReport?.isEmpty ?? true
                  ? null
                  : provider.selectedExecutiveForCurrentReport,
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
              items: provider.salesExecutiveNames.map((executive) {
                return DropdownMenuItem<String>(
                  value: executive,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(executive),
                  ),
                );
              }).toList(),
              onChanged: (value) async {
                provider.setSelectedForCurrentExecutiveReport(value!);
                // provider.applyExecutiveReportFilters();
                await provider.applyAllFiltersUniformly();
              },
              isExpanded: true,
              icon: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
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
    return Consumer<AdminProviderTwo>(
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
            print(
                'selected Product for filtter: ${product.productName}, ID: ${product.productId}');
            return DropdownMenuItem<String>(
              value: product.productId,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(product.productName),
              ),
            );
          }).toList(),
        ];

        // return Container(
        //   height: 50,
        //   decoration: BoxDecoration(
        //     border: Border.all(color: Colors.grey.shade300),
        //     borderRadius: BorderRadius.circular(8),
        //   ),
        //   child: DropdownButtonHideUnderline(
        //     child: DropdownButton<String>(
        //       value: selectedValue,
        //       hint: Padding(
        //         padding: const EdgeInsets.only(left: 12),
        //         child: Text(
        //           hint,
        //           style: TextStyle(
        //             color: Colors.grey.shade600,
        //             fontSize: 14,
        //           ),
        //         ),
        //       ),
        //       items: dropdownItems,
        //       onChanged: (value) async {
        //
        //         if (value == "All") {
        //           productProvider.clearDropdownSelection();
        //           productProvider.getInventoryInOutReports("Inventory In");
        //           productProvider.getInventoryInOutReports("Out");
        //           productProvider.getRouteTransferReports();
        //           productProvider.getExecutiveTransferReports();
        //           productProvider.getWareHouseTransferReports();
        //           return;
        //         }
        //
        //         // Handle individual product selection based on current filter
        //         switch (productProvider.selectedFilter) {
        //           case 'Inventory In':
        //             productProvider.setSelectedProductInventoryIn(value!);
        //             productProvider.getInventoryInOutReports('Inventory In', productId: value);
        //             break;
        //           case 'Inventory Out':
        //             productProvider.setSelectedProductInventoryOut(value!);
        //             productProvider.getInventoryInOutReports('OUT', productId: value);
        //             break;
        //           case 'Route':
        //             productProvider.setSelectedRouteProduct(value!);
        //             if (productProvider.routeRows.isEmpty) {
        //               await productProvider.getRouteTransferReports(
        //                 productId: value,
        //                 fromDate: productProvider.fromDateCurrentReportRoute,
        //                 toDate: productProvider.toDateCurrentReportRoute,
        //               );
        //             } else {
        //               productProvider.applyRouteReportFilters();
        //             }
        //             break;
        //           case 'SalesExecutive':
        //             productProvider.setSelectedSalesExecutiveProduct(value!);
        //             productProvider.applyExecutiveReportFilters();
        //             break;
        //           case 'Warehouse':
        //             productProvider.setSelectedWarehouseProduct(value!);
        //             productProvider.getWareHouseTransferReports(productId: value);
        //             break;
        //           case 'All':
        //             final selectedProduct = productProvider.allProducts.firstWhere(
        //                   (product) => product.productId == value,
        //             );
        //             productProvider.setSelectedAllTransfer(value!);
        //             await productProvider.fetchAllStoreTransferReportByProduct(value, selectedProduct.productName);
        //             productProvider.notifyListeners();
        //             break;
        //         }
        //       },
        //       isExpanded: true,
        //       icon: const Padding(
        //         padding: EdgeInsets.only(right: 12),
        //         child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        //       ),
        //       selectedItemBuilder: (BuildContext context) {
        //         // Create selected item builder with "All" option
        //         List<Widget> selectedItems = [
        //           // "All" option
        //           Align(
        //             alignment: Alignment.centerLeft,
        //             child: Padding(
        //               padding: const EdgeInsets.only(left: 12),
        //               child: Text(
        //                 "All",
        //                 style: TextStyle(
        //                   color: Colors.black,
        //                   fontSize: 14,
        //                 ),
        //               ),
        //             ),
        //           ),
        //           // All products
        //           ...productProvider.allProducts.map((product) {
        //             return Align(
        //               alignment: Alignment.centerLeft,
        //               child: Padding(
        //                 padding: const EdgeInsets.only(left: 12),
        //                 child: Text(
        //                   product.productName,
        //                   style: TextStyle(
        //                     color: Colors.black,
        //                     fontSize: 14,
        //                   ),
        //                 ),
        //               ),
        //             );
        //           }).toList(),
        //         ];
        //         return selectedItems;
        //       },
        //     ),
        //   ),
        // );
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
                  // Set the product based on current filter
                  switch (productProvider.selectedFilter) {
                    case 'Inventory In':
                      productProvider.setSelectedProductInventoryIn(value!);
                      break;
                    case 'Inventory Out':
                      productProvider.setSelectedProductInventoryOut(value!);
                      break;
                    case 'Route':
                      productProvider.setSelectedRouteProduct(value!);
                      break;
                    case 'SalesExecutive':
                      productProvider.setSelectedSalesExecutiveProduct(value!);
                      break;
                    case 'Warehouse':
                      productProvider.setSelectedWarehouseProduct(value!);
                      break;
                    case 'All':
                      productProvider.setSelectedAllTransfer(value!);
                      break;
                  }

                  // Use unified filter application
                  await productProvider.applyAllFiltersUniformly();
                },
                isExpanded: true,
                icon: const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                ),
              ),
            ));
      },
    );
  }

  // Widget RegionFilterDropdown(String hint) {
  //   return Consumer<AdminProviderTwo>(
  //     builder: (context, provider, child) {
  //       List<DropdownMenuItem<String>> regionItems = [
  //         DropdownMenuItem<String>(
  //           value: "All",
  //           child: Padding(
  //             padding: const EdgeInsets.only(left: 12),
  //             child:
  //             Text("All"),
  //             // Text("All Regions"),
  //           ),
  //         ),
  //         ...provider.regionsList.map((region) {
  //           return DropdownMenuItem<String>(
  //             value: region.regionId,
  //             child: Padding(
  //               padding: const EdgeInsets.only(left: 12),
  //               child: Text(region.regionName),
  //             ),
  //           );
  //         }).toList(),
  //       ];
  //
  //       return Container(
  //         height: 50,
  //         decoration: BoxDecoration(
  //           border: Border.all(color: Colors.grey.shade300),
  //           borderRadius: BorderRadius.circular(8),
  //         ),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton<String>(
  //             value: provider.selectedRegionId ?? "All",
  //             hint: Padding(
  //               padding: const EdgeInsets.only(left: 12),
  //               child: Text(
  //                 hint,
  //                 style: TextStyle(
  //                   color: Colors.grey.shade600,
  //                   fontSize: 14,
  //                 ),
  //               ),
  //             ),
  //             items: regionItems,
  //             onChanged: (value) async {
  //
  //               if (value == "All") {
  //                 provider.clearRegionFilter();
  //               } else {
  //                 final selectedRegion = provider.regionsList.firstWhere(
  //                       (region) => region.regionId == value,
  //                 );
  //
  //                 provider.setSelectedRegion(value, selectedRegion.regionName);
  //               }
  //               await provider.fetchSalesExecutives();
  //
  //               // Reset selected executive when region changes
  //               provider.setSelectedForCurrentExecutiveReport('');
  //
  //
  //               // Reset to page 1 when filter changes
  //               // provider.currentPage = 1;
  //               // provider.currentPageRoute = 1;
  //               // provider.currentPageExecutive = 1;
  //               // provider.currentPageWareHouse = 1;
  //               //
  //               // // Refresh based on current filter
  //               // String currentFilter = provider.selectedFilter;
  //               //
  //               // switch (currentFilter) {
  //               //   case 'Inventory In':
  //               //     await provider.calculateTotalPagesInvetry('Inventory In', regionId: value);
  //               //     await provider.getInventoryInOutReports(
  //               //       "Inventory In",
  //               //       regionId: value,
  //               //       productId: provider.selectedProductInventoryIn,
  //               //       fromDate: provider.fromDateCurrentReportInventoryIn,
  //               //       toDate: provider.toDateCurrentReportInventoryIn,
  //               //     );
  //               //     break;
  //               //
  //               //   case 'Inventory Out':
  //               //     await provider.calculateTotalPagesInvetry('OUT', regionId: value);
  //               //     await provider.getInventoryInOutReports(
  //               //       "OUT",
  //               //       regionId: value,
  //               //       productId: provider.selectedProductInventoryOut,
  //               //       fromDate: provider.fromDateCurrentReportInventoryOut,
  //               //       toDate: provider.toDateCurrentReportInventoryOut,
  //               //     );
  //               //     break;
  //               //
  //               //   case 'Route':
  //               //     await provider.calculateTotalPagesRouteReports(regionId: value);
  //               //     await provider.getRouteTransferReports(
  //               //       regionId: value,
  //               //       productId: provider.selectedRouteProduct,
  //               //       fromDate: provider.fromDateCurrentReportRoute,
  //               //       toDate: provider.toDateCurrentReportRoute,
  //               //     );
  //               //     break;
  //               //
  //               //   case 'SalesExecutive':
  //               //     await provider.calculateTotalPagesExecutiveReports(regionId: value);
  //               //     await provider.getExecutiveTransferReports(
  //               //       regionId: value,
  //               //       productId: provider.selectedSalesExecutiveProduct,
  //               //       fromDate: provider.fromDateExecutiveReport,
  //               //       toDate: provider.toDateExecutiveReport,
  //               //     );
  //               //     break;
  //               //
  //               //   case 'Warehouse':
  //               //     await provider.calculateTotalPagesWareHouseReports(regionId: value);
  //               //     await provider.getWareHouseTransferReports(
  //               //       regionId: value,
  //               //       productId: provider.selectedWarehouseProduct,
  //               //       fromDate: provider.fromDateCurrentReportWareHouse,
  //               //       toDate: provider.toDateCurrentReportWareHouse,
  //               //     );
  //               //     break;
  //               //
  //               //   case 'All':
  //               //     await provider.calculateTotalPages(regionId: value);
  //               //     await provider.fetchAllStoreTransferReport(
  //               //       regionId: value,
  //               //       productId: provider.selectedProductAllTransfer,
  //               //       fromDate: provider.transferAlReporFromDate,
  //               //       toDate: provider.transferAlReporToDate,
  //               //     );
  //               //     break;
  //               // }
  //               await provider.applyAllFiltersUniformly();
  //
  //             },
  //             isExpanded: true,
  //             icon: const Padding(
  //               padding: EdgeInsets.only(right: 12),
  //               child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
  Widget RegionFilterDropdown(String hint) {
    return Consumer2<AdminProviderTwo, AdminProvider>(
      builder: (context, provider, adminPro, child) {
        List<RegionModel> availableRegions = provider.regionsList;
        if (isBranchManager && adminPro.bmRegionNames.isNotEmpty) {
          availableRegions = provider.regionsList
              .where((r) => adminPro.bmRegionNames.contains(r.regionName))
              .toList();
        }

        List<DropdownMenuItem<String>> regionItems = [
          if (!isBranchManager)
            const DropdownMenuItem<String>(
              value: "All",
              child: Padding(
                padding: EdgeInsets.only(left: 12),
                child: Text("All"),
              ),
            ),
          ...availableRegions.map((region) {
            return DropdownMenuItem<String>(
              value: region.regionId,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(region.regionName),
              ),
            );
          }),
        ];

        // Determine the displayed value safely
        String? selectedValue;
        if (provider.selectedRegionId != null &&
            regionItems.any((item) => item.value == provider.selectedRegionId)) {
          selectedValue = provider.selectedRegionId;
        } else if (!isBranchManager) {
          selectedValue = "All";
        } else if (availableRegions.isNotEmpty) {
          selectedValue = availableRegions.first.regionId;
        }

        if (isBranchManager &&
            provider.selectedRegionId == null &&
            selectedValue != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final reg = availableRegions.firstWhere(
              (r) => r.regionId == selectedValue,
              orElse: () => availableRegions.first,
            );
            provider.setSelectedRegion(selectedValue!, reg.regionName);
          });
        }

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
              items: regionItems,
              onChanged: (value) async {
                if (value == null || value == "All") {
                  provider.clearRegionFilter();
                } else {
                  final selectedRegion = availableRegions.firstWhere(
                    (region) => region.regionId == value,
                    orElse: () => provider.regionsList.firstWhere(
                      (r) => r.regionId == value,
                      orElse: () => RegionModel(value, '', false),
                    ),
                  );
                  provider.setSelectedRegion(value, selectedRegion.regionName);
                }

                await provider.fetchSalesExecutives();
                await provider.applyAllFiltersUniformly();
              },
              isExpanded: true,
              icon: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ),

              // Controls what appears in the dropdown after selection
              selectedItemBuilder: (BuildContext context) {
                return regionItems.map((item) {
                  final value = item.value;
                  String displayText;

                  if (value == "All") {
                    displayText = hint;
                  } else {
                    final region = provider.regionsList.firstWhere(
                      (r) => r.regionId == value,
                      orElse: () => RegionModel(value ?? '', value ?? '', false),
                    );
                    displayText = region.regionName.isNotEmpty
                        ? region.regionName
                        : (value ?? '');
                  }

                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        displayText,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                }).toList();
              },
            ),
          ),
        );
      },
    );
  }

  // Widget RegionDropDown(String hint) {
  //   return Consumer<AdminProviderTwo>(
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
  //
  //       List<DropdownMenuItem<String>> dropdownItems = [
  //         DropdownMenuItem<String>(
  //           value: "All",
  //           child: Padding(
  //             padding: const EdgeInsets.only(left: 12),
  //             child: Text("All"),
  //           ),
  //         ),
  //         // Add all products
  //         ...productProvider.allProducts.map((product) {
  //           print('selected Product for filtter: ${product.productName}, ID: ${product.productId}');
  //           return DropdownMenuItem<String>(
  //             value: product.productId,
  //             child: Padding(
  //               padding: const EdgeInsets.only(left: 12),
  //               child: Text(product.productName),
  //             ),
  //           );
  //         }).toList(),
  //       ];
  //
  //       return Container(
  //         height: 50,
  //         decoration: BoxDecoration(
  //           border: Border.all(color: Colors.grey.shade300),
  //           borderRadius: BorderRadius.circular(8),
  //         ),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton<String>(
  //             value: selectedValue,
  //             hint: Padding(
  //               padding: const EdgeInsets.only(left: 12),
  //               child: Text(
  //                 hint,
  //                 style: TextStyle(
  //                   color: Colors.grey.shade600,
  //                   fontSize: 14,
  //                 ),
  //               ),
  //             ),
  //             items: dropdownItems,
  //             onChanged: (value) async {
  //
  //               if (value == "All") {
  //                 productProvider.clearDropdownSelection();
  //                 productProvider.getInventoryInOutReports("Inventory In");
  //                 productProvider.getInventoryInOutReports("Out");
  //                 productProvider.getRouteTransferReports();
  //                 productProvider.getExecutiveTransferReports();
  //                 productProvider.getWareHouseTransferReports();
  //                 return;
  //               }
  //
  //               // Handle individual product selection based on current filter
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
  //                     await productProvider.getRouteTransferReports(
  //                       productId: value,
  //                       fromDate: productProvider.fromDateCurrentReportRoute,
  //                       toDate: productProvider.toDateCurrentReportRoute,
  //                     );
  //                   } else {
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
  //                   final selectedProduct = productProvider.allProducts.firstWhere(
  //                         (product) => product.productId == value,
  //                   );
  //                   productProvider.setSelectedAllTransfer(value!);
  //                   await productProvider.fetchAllStoreTransferReportByProduct(value, selectedProduct.productName);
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
  //               // Create selected item builder with "All" option
  //               List<Widget> selectedItems = [
  //                 // "All" option
  //                 Align(
  //                   alignment: Alignment.centerLeft,
  //                   child: Padding(
  //                     padding: const EdgeInsets.only(left: 12),
  //                     child: Text(
  //                       "All",
  //                       style: TextStyle(
  //                         color: Colors.black,
  //                         fontSize: 14,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 // All products
  //                 ...productProvider.allProducts.map((product) {
  //                   return Align(
  //                     alignment: Alignment.centerLeft,
  //                     child: Padding(
  //                       padding: const EdgeInsets.only(left: 12),
  //                       child: Text(
  //                         product.productName,
  //                         style: TextStyle(
  //                           color: Colors.black,
  //                           fontSize: 14,
  //                         ),
  //                       ),
  //                     ),
  //                   );
  //                 }).toList(),
  //               ];
  //               return selectedItems;
  //             },
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  Widget productionUnitDropdown(String hint) {
    return Consumer<AdminProviderTwo>(
      builder: (context, provider, child) {
        String? selectedValue;
        switch (provider.selectedFilter) {
          case 'Inventory In':
            selectedValue = provider.selectedProductionUnitInventoryIn;
            break;
          case 'Inventory Out':
            selectedValue = provider.selectedProductionUnitInventoryOut;
            break;
          default:
            selectedValue = null;
        }

        // Filter production units based on selected filter
        List filteredUnits = provider.productionUnits.where((unit) {
          if (provider.selectedFilter == 'Inventory In' &&
              unit.name.toLowerCase() == 'scrap') {
            return false; // Exclude Scrap
          }
          if (provider.selectedFilter == 'Inventory Out' &&
              unit.name.toLowerCase() == 'purchase') {
            return false; // Exclude Purchase
          }
          return true;
        }).toList();

        List<DropdownMenuItem<String>> dropdownItems = [
          DropdownMenuItem<String>(
            value: "All",
            child: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Text("All"),
            ),
          ),
          ...filteredUnits.map((unit) {
            return DropdownMenuItem<String>(
              value: unit.id,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(unit.name),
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
                  if (provider.selectedFilter == 'Inventory In') {
                    provider.setSelectedProductionUnitInventoryIn(null);
                  } else if (provider.selectedFilter == 'Inventory Out') {
                    provider.setSelectedProductionUnitInventoryOut(null);
                  }
                } else {
                  switch (provider.selectedFilter) {
                    case 'Inventory In':
                      provider.setSelectedProductionUnitInventoryIn(value!);
                      break;
                    case 'Inventory Out':
                      provider.setSelectedProductionUnitInventoryOut(value!);
                      break;
                  }
                }

                await provider.applyAllFiltersUniformly();
              },
              isExpanded: true,
              icon: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ),
              selectedItemBuilder: (BuildContext context) {
                List<Widget> selectedItems = [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        "All Production Units",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  ...filteredUnits.map((unit) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Text(
                          unit.name,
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
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (!_routesLoaded) {
    //     final provider = Provider.of<AdminProviderTwo>(context, listen: false);
    //     // String userRegion = provider.currentStaffDetails?.staffRegion ?? "";
    //     // if (userRegion.isNotEmpty) {
    //       provider.loadRoutesForRegion();
    //       _routesLoaded = true;
    //     }
    //   }
    // });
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
      child: Consumer<AdminProviderTwo>(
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
              final parentValue =
                  Provider.of<AdminProviderTwo>(context, listen: false);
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
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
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
            onSelected: (String selection) async {
              provider.selectType(selection); // save route
              print(selection);
              print("selection");
              if (selection.isNotEmpty) {
                provider.routeWiseFilterStoreTrasnferData(
                    selection); // filter first
              }

              await provider
                  .applyAllFiltersUniformly(); // apply combined filter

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

// import 'package:flutter/material.dart';
// import 'dart:math' as math;
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
// import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
// import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
//
// class StoreReportScreen extends StatelessWidget {
//   StoreReportScreen({super.key});
//
//   List<String> generateRoutes() {
//     return List.generate(
//       55,
//       (index) => 'Route-${101 + index}',
//     );
//   }
//
//   List<String> inventoryInColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Count',
//     'Balance',
//   ];
//   List<List<String>> inventoryInRows = [
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit AUH',
//       '80',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit AUH',
//       '12',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//   ];
//   List<String> inventoryOutColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Count',
//     'Balance',
//   ];
//   List<List<String>> inventoryOutRows = [
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '50',
//       '753',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit AUH',
//       '80',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit AUH',
//       '',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '1485',
//     ],
//   ];
//   List<String> routeColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Loaded',
//     'Unloaded',
//     'Balance',
//   ];
//   List<List<String>> routeRows = [
//     [
//       '30/09/2024',
//       '08:00 AM',
//       'Route-121',
//       '200',
//       '',
//       '2420',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit AUH',
//       '80',
//       '40',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit AUH',
//       '',
//       '20',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '40',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '40',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '40',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '40',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '40',
//       '1485',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Production Unit DXB',
//       '100',
//       '40',
//       '1485',
//     ],
//   ];
//
//   List<String> wareHouseColumns = [
//     'Date',
//     'Time',
//     'Particular',
//     'Loaded',
//     'Unloaded',
//     'Balance',
//   ];
//   List<List<String>> wareHouseRows = [
//     [
//       '30/09/2024',
//       '08:00 AM',
//       'Dubai',
//       '200',
//       '',
//       '2420',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Sharjah',
//       '80',
//       '40',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Al Ain',
//       '',
//       '20',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Al Ain',
//       '',
//       '20',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Al Ain',
//       '',
//       '20',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Al Ain',
//       '',
//       '20',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Al Ain',
//       '',
//       '20',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Al Ain',
//       '',
//       '20',
//       '1385',
//     ],
//     [
//       '30/09/2024',
//       '10:30 AM',
//       'Al Ain',
//       '100',
//       '40',
//       '1485',
//     ],
//   ];
//
//   Widget _buildDataTable(
//       List<String> columns, List<List<String>> rows, BuildContext context) {
//     final paginationProvider = Provider.of<PaginationProvider>(context);
//     final paginatedRows = paginationProvider.getPaginatedData(rows);
//
//     final startIndex =
//         (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;
//
//     return SizedBox(
//       width: double.infinity,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: ConstrainedBox(
//           constraints:
//               BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
//           child: Theme(
//             data: Theme.of(context).copyWith(
//               dataTableTheme: DataTableThemeData(
//                 headingTextStyle: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.white,
//                 ),
//                 dataTextStyle: const TextStyle(fontSize: 14),
//                 horizontalMargin: 12,
//                 columnSpacing: 20,
//                 dividerThickness: 0.5,
//                 headingRowColor: MaterialStateProperty.all(blueF3FF),
//               ),
//             ),
//             child: DataTable(
//               border: TableBorder.all(
//                 color: Colors.white,
//                 width: 1.5,
//               ),
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//               ),
//               columns: [
//                 const DataColumn(
//                   label: Text(
//                     'SL',
//                     style: TextStyle(
//                         color: black1111,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600),
//                   ),
//                 ),
//                 ...columns.map((column) => DataColumn(
//                       label: Text(
//                         column,
//                         style: const TextStyle(
//                             color: black1111,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600),
//                       ),
//                     )),
//               ],
//               rows: List.generate(
//                 paginatedRows.length,
//                 (index) => DataRow(
//                   color: MaterialStateProperty.all(
//                     index.isEven ? Colors.white : whiteF5F5,
//                   ),
//                   cells: [
//                     DataCell(Text(
//                       '${startIndex + index + 1}',
//                       style: const TextStyle(
//                           color: Color(0xFF545454),
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600),
//                     )),
//                     ...paginatedRows[index].map((cell) => DataCell(Text(
//                           cell,
//                           style: const TextStyle(
//                               color: Color(0xFF545454),
//                               fontSize: 14,
//                               fontWeight: FontWeight.w600),
//                         ))),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPagination(List<List<String>> currentRows) {
//     return Consumer<PaginationProvider>(
//       builder: (context, paginationProvider, child) {
//         int totalItems = currentRows.length;
//         int itemsPerPage = paginationProvider.itemsPerPage;
//         int totalPages = (totalItems / itemsPerPage).ceil();
//         int currentPage = paginationProvider.currentPage;
//
//         // Don't show pagination if there's only one page
//         if (totalPages <= 1) return const SizedBox();
//
//         if (totalPages <= 1) return const SizedBox();
//
//         return Container(
//           padding: const EdgeInsets.symmetric(vertical: 8),
//           decoration: const BoxDecoration(
//             color: whiteFFFF,
//             boxShadow: [
//               BoxShadow(
//                 color: Color(0x1F000000),
//                 offset: Offset(0, -1),
//                 blurRadius: 16.6,
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Previous page button
//               IconButton(
//                 icon: const Icon(Icons.chevron_left),
//                 onPressed: currentPage > 1
//                     ? () => paginationProvider.previousPage()
//                     : null,
//                 color: currentPage > 1 ? const Color(0xFF3F9DE0) : Colors.grey,
//               ),
//
//               // First page
//               if (totalPages > 0)
//                 _buildPageButton(1, currentPage, paginationProvider),
//
//               // Ellipsis if needed
//               if (currentPage > 3)
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 8),
//                   child: Text('...', style: TextStyle(color: Colors.grey)),
//                 ),
//
//               // Current page and surrounding pages
//               for (int i = math.max(2, currentPage - 1);
//                   i <= math.min(totalPages - 1, currentPage + 1);
//                   i++)
//                 _buildPageButton(i, currentPage, paginationProvider),
//
//               // Ellipsis if needed
//               if (currentPage < totalPages - 2)
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 8),
//                   child: Text('...', style: TextStyle(color: Colors.grey)),
//                 ),
//
//               // Last page
//               if (totalPages > 1)
//                 _buildPageButton(totalPages, currentPage, paginationProvider),
//
//               // Next page button
//               IconButton(
//                 icon: const Icon(Icons.chevron_right),
//                 onPressed: currentPage < totalPages
//                     ? () => paginationProvider.nextPage(totalPages)
//                     : null,
//                 color: currentPage < totalPages
//                     ? const Color(0xFF3F9DE0)
//                     : Colors.grey,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildPageButton(
//       int pageNum, int currentPage, PaginationProvider provider) {
//     return TextButton(
//       onPressed: () => provider.setPage(pageNum),
//       child: Text(
//         '$pageNum',
//         style: TextStyle(
//           color: currentPage == pageNum ? const Color(0xFF3F9DE0) : Colors.grey,
//           fontWeight:
//               currentPage == pageNum ? FontWeight.bold : FontWeight.normal,
//         ),
//       ),
//     );
//   }
//
//   Widget _getTableForFilter(String filter, BuildContext context) {
//     final paginationProvider =
//         Provider.of<PaginationProvider>(context, listen: false);
//     paginationProvider.setTableType(filter);
//
//     List<List<String>> currentRows;
//     List<String> currentColumns;
//
//     switch (filter) {
//       case 'Inventory In':
//         currentColumns = inventoryInColumns;
//         currentRows = inventoryInRows;
//         break;
//       case 'Inventory Out':
//         currentColumns = inventoryOutColumns;
//         currentRows = inventoryOutRows;
//         break;
//       case 'Warehouse':
//         currentColumns = wareHouseColumns;
//         currentRows = wareHouseRows;
//
//         break;
//       case 'Route':
//         currentColumns = routeColumns;
//         currentRows = routeRows;
//         break;
//       default:
//         currentColumns = inventoryInColumns;
//         currentRows = inventoryInRows;
//     }
//
//     return Column(
//       children: [
//         _buildDataTable(currentColumns, currentRows, context),
//         // if (currentRows.isNotEmpty)
//         //   Padding(
//         //     padding: const EdgeInsets.all(16),
//         //     child: _buildPagination(currentRows),
//         //   ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final sidebarProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);
//     final homeProvider = Provider.of<AdminProviderTwo>(context);
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F4F4),
//       body: SingleChildScrollView(
//         child: Container(
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(12),
//               topRight: Radius.circular(12),
//             ),
//           ),
//           child: Consumer<AdminWebProvider>(
//             builder: (context, filterProvider, child) {
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//                     decoration: BoxDecoration(
//                       color: whiteFFFF,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           spreadRadius: 1,
//                           blurRadius: 2,
//                           offset:
//                               const Offset(0, 4), // changes position of shadow
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         sidebarProvider.isReportSidebarVisible == false
//                             ? Container(
//                                 height: 40,
//                                 width: 40,
//                                 decoration: BoxDecoration(
//                                   color: whiteF4F5,
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 child: Center(
//                                   child: InkWell(
//                                       onTap: () {
//                                         sidebarProvider
//                                             .toggleReportSidebarVisibility();
//                                       },
//                                       child: Image.asset(
//                                         'assets/web/arrow-right-double.png',
//                                         scale: 4,
//                                       )),
//                                 ),
//                               )
//                             : SizedBox(),
//                         SizedBox(width: 16),
//                         Text_Widget(
//                           text: "Store Report",
//                           fontSize: 22,
//                           fontweight: wt500,
//                         ),
//                       ],
//                     ),
//                   ),
//                   sizedBoxHT10,
//                   // Filter Chips
//                   SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Container(
//                       padding: const EdgeInsets.all(16),
//                       width: MediaQuery.of(context).size.width - 32,
//                       child: Row(
//                         children: [
//                           'All',
//                           'Inventory In',
//                           'Inventory Out',
//                           'Route',
//                           'Warehouse'
//                         ].map((filter) {
//                           return Expanded(
//                             child: Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 4),
//                               child: InkWell(
//                                 onTap: () {
//                                   filterProvider.setSelectedFilter(filter);
//                                 },
//                                 child: Container(
//                                   height: 45,
//                                   padding: const EdgeInsets.only(
//                                       top: 8, bottom: 8, left: 16, right: 16),
//                                   decoration: BoxDecoration(
//                                     color:
//                                         filterProvider.selectedFilter == filter
//                                             ? const Color(0xFF3F9DE0)
//                                             : Colors.white,
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black.withOpacity(0.2),
//                                         blurRadius: 6,
//                                         spreadRadius: -0.25,
//                                         offset: const Offset(0, 4),
//                                       ),
//                                     ],
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: [
//                                       Text(
//                                         filter,
//                                         textAlign: TextAlign.center,
//                                         style: TextStyle(
//                                           color:
//                                               filterProvider.selectedFilter ==
//                                                       filter
//                                                   ? Colors.white
//                                                   : Colors.black,
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                       ),
//                     ),
//                   ),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           flex: 14,
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 flex: 1,
//                                 child: InkWell(
//                                   onTap: () {
//                                     homeProvider.selectFromDate(context);
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 12),
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(30),
//                                       color: Colors
//                                           .white, // Replace with your actual color
//                                       border: Border.all(
//                                           color: Colors
//                                               .grey), // Replace with your actual color
//                                     ),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         Icon(
//                                           Icons.calendar_month,
//                                           color: grey5454,
//                                           size: 24,
//                                         ),
//                                         SizedBox(width: 5),
//                                         Text(
//                                           homeProvider
//                                               .formattedSelectedFromDate,
//                                           style: TextStyle(
//                                             fontSize: 15,
//                                           ),
//                                           overflow: TextOverflow.ellipsis,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(width: 16.0),
//                               Expanded(
//                                 flex: 1,
//                                 child: InkWell(
//                                   onTap: () {
//                                     homeProvider.selectToDate(context);
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 12),
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(30),
//                                       color: Colors
//                                           .white, // Replace with your actual color
//                                       border: Border.all(
//                                           color: Colors
//                                               .grey), // Replace with your actual color
//                                     ),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         Icon(
//                                           Icons.calendar_month,
//                                           color: grey5454,
//                                           size: 24,
//                                         ),
//                                         SizedBox(width: 5),
//                                         Text(
//                                           homeProvider.formattedSelectedToDate,
//                                           style: TextStyle(
//                                             fontSize: 15,
//                                           ),
//                                           overflow: TextOverflow.ellipsis,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(width: 16.0),
//                               Expanded(
//                                   flex: 1,
//                                   child: DropdownButtonExample(
//                                     options: [
//                                       'Selected Region',
//                                       'All',
//                                       'Dubai',
//                                       'Sharjah',
//                                       'Al Ain',
//                                       'Ajman',
//                                       'Abu Dhabi'
//                                     ],
//                                     initialValue: 'Selected Region',
//                                   )),
//                               SizedBox(width: 16.0),
//                               Expanded(
//                                   flex: 1,
//                                   child: CustomAutocomplete(
//                                     showTitle: false,
//                                     title: "",
//                                     hintText: "Select Route",
//                                     options: const [
//                                       '101',
//                                       '102',
//                                       '103',
//                                       '104',
//                                       '105',
//                                       '106'
//                                     ],
//                                     onSelected: (String selection) {},
//                                     borderRadius: 30,
//                                     borderColor: grey,
//                                   )),
//                               SizedBox(width: 16.0),
//                               Expanded(
//                                   flex: 1,
//                                   child: DropdownButtonExample(
//                                     options: [
//                                       'Selected Product',
//                                       'All',
//                                       'Pet Bottles',
//                                       'Five Gallon',
//                                       'Hot & Cool Dispenser',
//                                       'Bottle Rack',
//                                       'Manual Pump',
//                                       'Tissue',
//                                       'Mini Water Dispenser'
//                                     ],
//                                     initialValue: 'Selected Product',
//                                   )),
//                             ],
//                           ),
//                         ),
//
//                         SizedBox(width: 10.0),
//                         // Expanded(flex: 2, child: SizedBox()),
//                         Row(
//                           children: [
//                             Container(
//                               padding: EdgeInsets.symmetric(
//                                   vertical: 12, horizontal: 15),
//                               decoration: BoxDecoration(
//                                   color: blue3F9D,
//                                   borderRadius: BorderRadius.circular(27)),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.search,
//                                     color: whiteFFFF,
//                                   ),
//                                   sizedBoxWT5,
//                                   Text_Widget(
//                                     text: 'Search',
//                                     fontSize: 15,
//                                     fontweight: FontWeight.w500,
//                                     color: whiteF4F4,
//                                   )
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(width: 10.0),
//                             Container(
//                                 height: 50,
//                                 width: 50,
//                                 padding: EdgeInsets.all(10),
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: grey),
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: Center(
//                                   child: Icon(
//                                     Icons.replay,
//                                     size: 30,
//                                     color: black0000,
//                                   ),
//                                 )),
//                           ],
//                         ),
//                         sizedBoxWT10,
//                         Container(
//                           padding: EdgeInsets.symmetric(
//                               vertical: 12, horizontal: 30),
//                           decoration: BoxDecoration(
//                               color: blue3F9D,
//                               borderRadius: BorderRadius.circular(27)),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Image.asset(
//                                 'assets/icons/excel.png',
//                                 scale: 4,
//                                 color: whiteFFFF,
//                               ),
//                               sizedBoxWT5,
//                               Text_Widget(
//                                 text: 'Download',
//                                 fontSize: 15,
//                                 fontweight: FontWeight.w500,
//                                 color: whiteF4F4,
//                               )
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   sizedBoxHT10,
//
//                   // Data Table
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: _getTableForFilter(
//                         filterProvider.selectedFilter, context),
//                   ),
//
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: _buildPagination(filterProvider.selectedFilter == 'Inventory In'
//                             ? inventoryInRows
//                             : filterProvider.selectedFilter == 'Inventory Out'
//                                 ? inventoryOutRows
//                                 : filterProvider.selectedFilter == 'Route'
//                                     ? routeRows
//                                     : wareHouseRows),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
//     return GestureDetector(
//       onTap: () async {
//         DateTime? selectedDate = await showDatePicker(
//           context: context,
//           initialDate: DateTime.now(),
//           firstDate: DateTime(2000),
//           lastDate: DateTime(2100),
//         );
//
//         if (selectedDate != null) {
//           final dateProvider =
//               Provider.of<AdminWebProvider>(context, listen: false);
//           if (isFromDate) {
//             dateProvider.setFromDate(selectedDate);
//           } else {
//             dateProvider.setToDate(selectedDate);
//           }
//         }
//       },
//       child: Consumer<AdminWebProvider>(
//         builder: (context, dateProvider, child) {
//           String displayText = label;
//           final dateFormatter = DateFormat('MM/dd/yyyy');
//           if (isFromDate && dateProvider.fromDate != null) {
//             displayText = dateFormatter.format(dateProvider.fromDate!);
//           } else if (!isFromDate && dateProvider.toDate != null) {
//             displayText = dateFormatter.format(dateProvider.toDate!);
//           }
//
//           return Container(
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey.shade300),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Stack(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
//                   child: Text(
//                     displayText,
//                     style: TextStyle(
//                       color: Colors.grey.shade600,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 const Positioned(
//                   left: 12,
//                   top: 12,
//                   child: Icon(Icons.calendar_month_outlined,
//                       size: 20, color: Colors.black),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildDropdown(String hint) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<String>(
//           hint: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Text(
//               hint,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//           items: [],
//           onChanged: (value) {},
//           isExpanded: true,
//           icon: const Padding(
//             padding: EdgeInsets.only(right: 12),
//             child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBalanceCard(String title, String value) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: blueEDFF,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title,
//               style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                   fontSize: 14,
//                   fontWeight: wt600,
//                   color: black1111,
//                 ),
//               )),
//           sizedBoxHT3,
//           Text(value,
//               style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                   fontSize: 16,
//                   fontWeight: wt600,
//                   color: black2129,
//                 ),
//               )),
//         ],
//       ),
//     );
//   }
// }
