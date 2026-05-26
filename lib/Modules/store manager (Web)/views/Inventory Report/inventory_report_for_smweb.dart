import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';

class InventoryReportForSMWeb extends StatelessWidget {
  InventoryReportForSMWeb({super.key});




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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final double tableWidth = MediaQuery.of(context).size.width - 32;
    List<List<String>> sortedRows = List.from(rows);
    // sortedRows.sort((a, b) {
    //   try {
    //     final dateFormatter = DateFormat('yyyy/MM/dd');
    //     final timeFormatter = DateFormat('hh:mm a');
    //     final dateA = dateFormatter.parse(a[0]);
    //     final timeA = timeFormatter.parse(a[1]);
    //     final dateTimeA = DateTime(dateA.year, dateA.month, dateA.day, timeA.hour, timeA.minute);
    //
    //     final dateB = dateFormatter.parse(b[0]);
    //     final timeB = timeFormatter.parse(b[1]);
    //     final dateTimeB = DateTime(dateB.year, dateB.month, dateB.day, timeB.hour, timeB.minute);
    //     return dateTimeB.compareTo(dateTimeA);
    //   } catch (e) {
    //     print('Error parsing date/time for sorting: $e');
    //     print('Debug: Failed to parse - a: $a, b: $b');
    //     return 0;
    //   }
    // });
    // Map<String, List<int>> docIndexGroups = {};
    //
    // for (int i = 0; i < sortedRows.length; i++) {
    //   String docIndex = '';
    //   if (sortedRows[i].length > 7) {
    //     docIndex = sortedRows[i][7];
    //   } else if (sortedRows[i].length > 6) {
    //     docIndex = sortedRows[i][6];
    //   } else {
    //     print('Debug: Row $i - No DocIndex available, row length: ${sortedRows[i].length}');
    //   }
    //
    //   if (docIndex.isNotEmpty) {
    //     if (!docIndexGroups.containsKey(docIndex)) {
    //       docIndexGroups[docIndex] = [];
    //     }
    //     docIndexGroups[docIndex]!.add(i);
    //   }
    // }
    // List<String> uniqueDocIndexes = docIndexGroups.keys.toList();
    // uniqueDocIndexes.sort((a, b) {
    //   int firstIndexA = docIndexGroups[a]!.first;
    //   int firstIndexB = docIndexGroups[b]!.first;
    //   return firstIndexA.compareTo(firstIndexB);
    // });

    // Map<String, int> docIndexToSerialNumber = {};
    // for (int i = 0; i < uniqueDocIndexes.length; i++) {
    //   docIndexToSerialNumber[uniqueDocIndexes[i]] = i + 1;
    //   // print('Debug: Assigned serial number ${i + 1} to DocIndex: ${uniqueDocIndexes[i]}');
    // }

    // print('Debug: Final DocIndex to Serial Number mapping:');
    // docIndexToSerialNumber.forEach((key, value) {
    //   // print('Debug: DocIndex "$key" -> Serial Number: $value');
    // });

    return SizedBox(
      height: height * 0.55,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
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



                    int serialNumber =
                        int.tryParse(docIndex) ?? 1;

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
      ),
    );

    // This won't be reached, but for completeness
    print('=== _buildDataTable Debug End ===');
  }

  Widget _getTableForFilter(String filter, BuildContext context) {

    final value = Provider.of<StoreManagerWebProvider>(context, listen: false);
    switch (filter) {
    // case 'All':
    //   return _buildDataTable(allColumns, value.allRows, context, isAllSection: true);

      case 'Inventory In':
        return _buildDataTable(inventoryInColumns, value.inventoryInRows,  context, isAllSection: false);

      case 'Inventory Out':
        return _buildDataTable(inventoryOutColumns, value.inventoryOutRows,  context, isAllSection: false);

      case 'Route':
        return _buildDataTable(routeColumns, value.filteredRouteRows, context, isAllSection: false);

      case 'SalesExecutive':
        return _buildDataTable(executiveColumns, value.filteredExecutiveRows ,  context, isAllSection: false);

      case 'Warehouse':
        return _buildDataTable(wareHouseColumns, value.wareHouseRow,  context, isAllSection: false);

      default:
        return _buildDataTable(allColumns, allRows,  context, isAllSection: false);
    }

    print('=== _getTableForFilter Debug End ===');
  }

  Widget _buildPagination(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, storeProvider, child) {
        int currentPage = storeProvider.currentPage;
        int totalPageStoremanager = storeProvider.totalPageStoremanager;
        print(storeProvider.totalPageStoremanager.toString()+' FKERJ FERJF ');
        if (totalPageStoremanager == 0) {
          return const SizedBox();
        }
        int startPage = (currentPage - 2).clamp(1, totalPageStoremanager);
        int endPage = (currentPage + 2).clamp(1, totalPageStoremanager);

        if (currentPage <= 2) {
          endPage = (5).clamp(1, totalPageStoremanager);
        } else if (currentPage >= totalPageStoremanager - 1) {
          startPage = (totalPageStoremanager - 4).clamp(1, totalPageStoremanager);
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

        print(storeProvider.currentPage.toString()+' FL<ERFELF ' + storeProvider.totalPageStoremanager.toString());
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
                onPressed:(){
                if(storeProvider.currentPage > 1){
                  storeProvider.goToPreviousPage();
                }
                },

                color: storeProvider.currentPage > 1 ? Colors.black : Colors.grey,
              ),
              ...pageButtons,
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: (){
                  if(storeProvider.currentPage < storeProvider.totalPageStoremanager){
                    storeProvider.goToNextPage();
                    }
                },
                color: storeProvider.currentPage < storeProvider.totalPageStoremanager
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
    return Consumer<StoreManagerWebProvider>(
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
          pageButtons.add(_pageButtonInvetry(storeProvider, 1, forInventory: true));
          if (startPage > 2) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
        }

        for (int i = startPage; i <= endPage; i++) {
          pageButtons.add(_pageButtonInvetry(storeProvider, i, forInventory: true));
        }

        if (endPage < totalPages) {
          if (endPage < totalPages - 1) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
          pageButtons.add(_pageButtonInvetry(storeProvider, totalPages, forInventory: true));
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
                color: storeProvider.currentPage > 1 ? Colors.black : Colors.grey,
              ),
              ...pageButtons,
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  if (storeProvider.currentPage < storeProvider.totalPageStoremanager) {
                    storeProvider.goToNextPageForInventoryReports();
                  }
                },
                color: storeProvider.currentPage < storeProvider.totalPageStoremanager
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
    return Consumer<StoreManagerWebProvider>(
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
          pageButtons.add(_pageButtonInvetryWareHouse(storeProvider, 1, forWareHouse: true));
          if (startPage > 2) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
        }

        for (int i = startPage; i <= endPage; i++) {
          pageButtons.add(_pageButtonInvetryWareHouse(storeProvider, i, forWareHouse: true));
        }

        if (endPage < totalPages) {
          if (endPage < totalPages - 1) {
            pageButtons.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('...', style: TextStyle(color: Colors.grey)),
            ));
          }
          pageButtons.add(_pageButtonInvetryWareHouse(storeProvider, totalPages, forWareHouse: true));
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
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        int currentPage = provider.currentPageRoute;
        int totalPages = provider.totalPageRoute;
        print("Current Page: $currentPage");
        print("Total Pages: $totalPages");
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
                  backgroundColor: isSelected ? Colors.blue : Colors.grey.shade300,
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
                  ? () => provider.goToPreviousPageForRouteReports(currentPage-1)
                  : null,
              color: currentPage > 1 ? Colors.black : Colors.grey,
            ),
            ...pageButtons,
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: currentPage < totalPages
                  ? () => provider.goToNextPageForRouteReports(currentPage+1)
                  : null,
              color: currentPage < totalPages ? Colors.black : Colors.grey,
            ),
          ],
        );
      },
    );
  }

  Widget _buildPaginationExecutiveReports(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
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
                  backgroundColor: isSelected ? Colors.blue : Colors.grey.shade300,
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

  Widget _pageButtonInvetry(StoreManagerWebProvider storeProvider, int page, {bool forInventory = false}) {
    return InkWell(
      onTap: () {
        // if (page != storeProvider.currentPage) {
        //   if (forInventory) {
        //     storeProvider.jumpToPageForInventoryReports(page);
        //   } else {
        //     storeProvider.jumpToPage(page);
        //   }
        // }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: page == storeProvider.currentPage ? Colors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          '$page',
          style: TextStyle(
            color: page == storeProvider.currentPage ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _pageButtonInvetryWareHouse(StoreManagerWebProvider provider, int pageNumber, {bool forWareHouse = false}) {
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
  Widget _pageButton(StoreManagerWebProvider provider, int page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: TextButton(
        onPressed: (){
          print('Clicked on Text ');
        },
        // onPressed: () => provider.jumpToPage(page),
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
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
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
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _getTableForFilter(
                          filterProvider.selectedFilter, context),
                    ),
                    // Pagination
                    Visibility(visible: filterProvider.selectedFilter=='All',
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _buildPagination(context),
                      ),
                    ), Visibility(visible: filterProvider.selectedFilter=='Inventory In'||
                        filterProvider.selectedFilter=='Inventory Out',
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _buildPaginationInventoryReports(context),
                      ),
                    ),Visibility(visible: filterProvider.selectedFilter=='Warehouse',
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _buildPaginationWareHouseReports(context),
                      ),
                    ),Visibility(visible: filterProvider.selectedFilter=='Route',
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _buildPaginationRouteReports(context),
                      ),
                    ),Visibility(visible: filterProvider.selectedFilter=='SalesExecutive',
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _buildPaginationExecutiveReports(context),
                      ),
                    ),
                  ],
                );
              },
            ),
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

                dateProvider.calculateTotalPagesRouteReports( fromDate: dateProvider.fromDateCurrentReportRoute,
                  toDate: dateProvider.toDateCurrentReportRoute,);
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
  //           // API call for Warehouse - both dates selected ആയാൽ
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
  //           // API call for Route - both dates selected ആയാൽ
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
  //           // API call for Inventory In - both dates selected ആയാൽ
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
  //           // API call for Inventory Out - both dates selected ആയാൽ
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
                      productId: value,
                      fromDate: productProvider.fromDateCurrentReportInventoryIn,
                      toDate: productProvider.toDateCurrentReportInventoryIn,
                    );
                    productProvider.getInventoryInOutReports("Inventory In",page: 1,
                      productId: value,
                      fromDate: productProvider.fromDateCurrentReportInventoryIn,
                      toDate: productProvider.toDateCurrentReportInventoryIn,
                      isInitial: true,);
                  }else if(productProvider.selectedFilter=="Inventory Out"){
                    productProvider.calculateTotalPagesInventory('OUT',
                      productId: value,
                      fromDate: productProvider.fromDateCurrentReportInventoryOut,
                      toDate: productProvider.toDateCurrentReportInventoryOut,
                    );
                    productProvider.getInventoryInOutReports("OUT",page: 1,
                      productId: value,
                      fromDate: productProvider.fromDateCurrentReportInventoryOut,
                      toDate: productProvider.toDateCurrentReportInventoryOut,
                      isInitial: true,);
                  }else if(productProvider.selectedFilter=="SalesExecutive"){
                    productProvider.calculateTotalPagesExecutiveReports(
                      productId: value,
                      executive: productProvider.selectedExecutiveForCurrentReport,
                      fromDate: productProvider.fromDateExecutiveReport,
                      toDate: productProvider.toDateExecutiveReport,
                    );
                    productProvider.getExecutiveTransferReports(
                      page: 1,
                      isInitial: true,
                      productId: value,
                      executive: productProvider.selectedExecutiveForCurrentReport,
                      fromDate: productProvider.fromDateExecutiveReport,
                      toDate: productProvider.toDateExecutiveReport,
                    );
                  }else if(productProvider.selectedFilter=='Route'){
                    productProvider.calculateTotalPagesRouteReports(
                      productId: value,
                      route: productProvider.selectedRoute,
                      fromDate: productProvider.fromDateCurrentReportRoute??DateTime.now(),
                      toDate: productProvider.toDateCurrentReportRoute??DateTime.now(),);
                    productProvider.getRouteTransferReports(isRefresh:true,page: 1,
                      productId: value,
                      route: productProvider.selectedRoute,
                      fromDate: productProvider.fromDateCurrentReportRoute??DateTime.now(),
                      toDate: productProvider.toDateCurrentReportRoute??DateTime.now(),);
                  }else{
                    productProvider.getWareHouseTransferReports(
                      productId: value,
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




