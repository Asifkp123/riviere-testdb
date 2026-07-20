import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:math';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

class AccessoriesTrackingReportScreen extends StatelessWidget {
  AccessoriesTrackingReportScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> columnsForHCDispenser = [
    'Product',
    'Serial Number',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Delivered Date',
  ];
  List<List<String>> rowsForHCDispenser = [
    [
      'Product A',
      'SN001',
      'Dubai',
      'Route-101',
      'Residential',
      'Alice Johnson',
      'CUST001',
      '0501234567',
      '30/09/2024',
    ],
    [
      'Product B',
      'SN002',
      'Abu Dhabi',
      'Route-102',
      'Commercial',
      'Bob Williams',
      'CUST002',
      '0502345678',
      '01/10/2024',
    ],
    [
      'Product C',
      'SN003',
      'Al Ain',
      'Route-103',
      'Residential',
      'Charlie Harris',
      'CUST003',
      '0503456789',
      '02/10/2024',
    ],
    [
      'Product D',
      'SN004',
      'Ajman',
      'Route-104',
      'Commercial',
      'Diana Clark',
      'CUST004',
      '0504567890',
      '03/10/2024',
    ],
    [
      'Product E',
      'SN005',
      'Sharjah',
      'Route-105',
      'Residential',
      'Eve Robinson',
      'CUST005',
      '0505678901',
      '04/10/2024',
    ],
    [
      'Product F',
      'SN006',
      'Dubai',
      'Route-106',
      'Commercial',
      'Frank Wright',
      'CUST006',
      '0506789012',
      '05/10/2024',
    ],
    [
      'Product G',
      'SN007',
      'Abu Dhabi',
      'Route-107',
      'Residential',
      'Grace Adams',
      'CUST007',
      '0507890123',
      '06/10/2024',
    ],
    [
      'Product H',
      'SN008',
      'Al Ain',
      'Route-108',
      'Commercial',
      'Hannah Carter',
      'CUST008',
      '0508901234',
      '07/10/2024',
    ],
    [
      'Product I',
      'SN009',
      'Ajman',
      'Route-109',
      'Residential',
      'Ivy Mitchell',
      'CUST009',
      '0509012345',
      '08/10/2024',
    ],
    [
      'Product J',
      'SN010',
      'Sharjah',
      'Route-110',
      'Commercial',
      'Jackie Evans',
      'CUST010',
      '0500123456',
      '09/10/2024',
    ],
  ];
  List<String> headingsForMiniWater = [
    'Product',
    'Quantity',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
  ];
  List<List<String>> rowDataForMiniWater = [
    [
      'Product A',
      '10',
      'Dubai',
      'Route-101',
      'Residential',
      'Alice Johnson',
      'CUST001',
      '0501234567',
    ],
    [
      'Product B',
      '8',
      'Abu Dhabi',
      'Route-102',
      'Commercial',
      'Bob Williams',
      'CUST002',
      '0502345678',
    ],
    [
      'Product C',
      '12',
      'Al Ain',
      'Route-103',
      'Residential',
      'Charlie Harris',
      'CUST003',
      '0503456789',
    ],
    [
      'Product D',
      '15',
      'Ajman',
      'Route-104',
      'Commercial',
      'Diana Clark',
      'CUST004',
      '0504567890',
    ],
    [
      'Product E',
      '9',
      'Sharjah',
      'Route-105',
      'Residential',
      'Eve Robinson',
      'CUST005',
      '0505678901',
    ],
    [
      'Product F',
      '11',
      'Dubai',
      'Route-106',
      'Commercial',
      'Frank Wright',
      'CUST006',
      '0506789012',
    ],
    [
      'Product G',
      '7',
      'Abu Dhabi',
      'Route-107',
      'Residential',
      'Grace Adams',
      'CUST007',
      '0507890123',
    ],
    [
      'Product H',
      '13',
      'Al Ain',
      'Route-108',
      'Commercial',
      'Hannah Carter',
      'CUST008',
      '0508901234',
    ],
  ];
  List<String> headingsForBottleRack = [
    'Product',
    'Quantity',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
  ];
  List<List<String>> rowDataForBottleRack = [
    [
      'Product A',
      '10',
      'Dubai',
      'Route-101',
      'Residential',
      'Alice Johnson',
      'CUST001',
      '0501234567',
    ],
    [
      'Product B',
      '8',
      'Abu Dhabi',
      'Route-102',
      'Commercial',
      'Bob Williams',
      'CUST002',
      '0502345678',
    ],
    [
      'Product C',
      '12',
      'Al Ain',
      'Route-103',
      'Residential',
      'Charlie Harris',
      'CUST003',
      '0503456789',
    ],
    [
      'Product D',
      '15',
      'Ajman',
      'Route-104',
      'Commercial',
      'Diana Clark',
      'CUST004',
      '0504567890',
    ],
    [
      'Product E',
      '9',
      'Sharjah',
      'Route-105',
      'Residential',
      'Eve Robinson',
      'CUST005',
      '0505678901',
    ],
    [
      'Product F',
      '11',
      'Dubai',
      'Route-106',
      'Commercial',
      'Frank Wright',
      'CUST006',
      '0506789012',
    ],
    [
      'Product G',
      '7',
      'Abu Dhabi',
      'Route-107',
      'Residential',
      'Grace Adams',
      'CUST007',
      '0507890123',
    ],
    [
      'Product H',
      '13',
      'Al Ain',
      'Route-108',
      'Commercial',
      'Hannah Carter',
      'CUST008',
      '0508901234',
    ],
  ];

  List<String> headingsForManualPump = [
    'Product',
    'Quantity',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
  ];
  List<List<String>> rowDataForManualPump = [
    [
      'Product A',
      '10',
      'Dubai',
      'Route-101',
      'Residential',
      'Alice Johnson',
      'CUST001',
      '0501234567',
    ],
    [
      'Product B',
      '8',
      'Abu Dhabi',
      'Route-102',
      'Commercial',
      'Bob Williams',
      'CUST002',
      '0502345678',
    ],
    [
      'Product C',
      '12',
      'Al Ain',
      'Route-103',
      'Residential',
      'Charlie Harris',
      'CUST003',
      '0503456789',
    ],
    [
      'Product D',
      '15',
      'Ajman',
      'Route-104',
      'Commercial',
      'Diana Clark',
      'CUST004',
      '0504567890',
    ],
    [
      'Product E',
      '9',
      'Sharjah',
      'Route-105',
      'Residential',
      'Eve Robinson',
      'CUST005',
      '0505678901',
    ],
    [
      'Product F',
      '11',
      'Dubai',
      'Route-106',
      'Commercial',
      'Frank Wright',
      'CUST006',
      '0506789012',
    ],
    [
      'Product G',
      '7',
      'Abu Dhabi',
      'Route-107',
      'Residential',
      'Grace Adams',
      'CUST007',
      '0507890123',
    ],
    [
      'Product H',
      '13',
      'Al Ain',
      'Route-108',
      'Commercial',
      'Hannah Carter',
      'CUST008',
      '0508901234',
    ],
  ];

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final paginationProvider = Provider.of<PaginationProvider>(context);
    final paginatedRows = paginationProvider.getPaginatedData(rows);

    final startIndex =
        (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints:
              BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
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
                columnSpacing: 20,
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
                paginatedRows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? Colors.white : whiteF5F5,
                  ),
                  cells: [
                    DataCell(Text(
                      '${startIndex + index + 1}',
                      style: const TextStyle(
                          color: Color(0xFF545454),
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    )),
                    ...paginatedRows[index].map((cell) => DataCell(Text(
                          cell,
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPagination(List<List<String>> currentRows) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        int totalItems = currentRows.length;
        int itemsPerPage = paginationProvider.itemsPerPage;
        int totalPages = (totalItems / itemsPerPage).ceil();
        int currentPage = paginationProvider.currentPage;

        // Don't show pagination if there's only one page
        if (totalPages <= 1) return const SizedBox();

        if (totalPages <= 1) return const SizedBox();

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Previous page button
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: currentPage > 1
                    ? () => paginationProvider.previousPage()
                    : null,
                color: currentPage > 1 ? const Color(0xFF3F9DE0) : Colors.grey,
              ),

              // First page
              if (totalPages > 0)
                _buildPageButton(1, currentPage, paginationProvider),

              // Ellipsis if needed
              if (currentPage > 3)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('...', style: TextStyle(color: Colors.grey)),
                ),

              // Current page and surrounding pages
              for (int i = math.max(2, currentPage - 1);
                  i <= math.min(totalPages - 1, currentPage + 1);
                  i++)
                _buildPageButton(i, currentPage, paginationProvider),

              // Ellipsis if needed
              if (currentPage < totalPages - 2)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('...', style: TextStyle(color: Colors.grey)),
                ),

              // Last page
              if (totalPages > 1)
                _buildPageButton(totalPages, currentPage, paginationProvider),

              // Next page button
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: currentPage < totalPages
                    ? () => paginationProvider.nextPage(totalPages)
                    : null,
                color: currentPage < totalPages
                    ? const Color(0xFF3F9DE0)
                    : Colors.grey,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPageButton(
      int pageNum, int currentPage, PaginationProvider provider) {
    return TextButton(
      onPressed: () => provider.setPage(pageNum),
      child: Text(
        '$pageNum',
        style: TextStyle(
          color: currentPage == pageNum ? const Color(0xFF3F9DE0) : Colors.grey,
          fontWeight:
              currentPage == pageNum ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _getTableForFilter(String filter, BuildContext context) {
    final paginationProvider =
        Provider.of<PaginationProvider>(context, listen: false);
    paginationProvider.setTableType(filter);

    List<List<String>> currentRows;
    List<String> currentColumns;

    switch (filter) {
      case 'Hot & Cool Dispenser':
        currentColumns = columnsForHCDispenser;
        currentRows = rowsForHCDispenser;
        break;
      case 'Mini Water Dispenser':
        currentColumns = headingsForMiniWater;
        currentRows = rowDataForMiniWater;
        break;
      case 'Bottle Rack':
        currentColumns = headingsForBottleRack;
        currentRows = rowDataForBottleRack;
        break;
      case 'Manual Pump':
        currentColumns = headingsForManualPump;
        currentRows = rowDataForManualPump;
        break;

      default:
        currentColumns = columnsForHCDispenser;
        currentRows = rowsForHCDispenser;
    }

    return Column(
      children: [
        _buildDataTable(currentColumns, currentRows, context),
        // if (currentRows.isNotEmpty)
        //   Padding(
        //     padding: const EdgeInsets.all(16),
        //     child: _buildPagination(currentRows),
        //   ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Consumer<AdminWebProvider>(
            builder: (context, filterProvider, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset:
                              const Offset(0, 4), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        sidebarProvider.isReportSidebarVisible == false
                            ? Container(
                                height: 40,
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
                          text: "Accessories Tracking Report",
                          fontSize: 22,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  // Filter Chips

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Container(
                          width: 250,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                            // color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(
                                    0, 1), // changes position of shadow
                              ),
                            ],
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              fillColor: whiteFFFF,
                              filled: true,
                              hintText: 'Search Name,ID,Building Name',
                              prefixIcon: Padding(
                                padding: EdgeInsets.only(left: 10.0),
                                child: Icon(Icons.search),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: grey),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        Expanded(
                          flex: 14,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    homeProvider.selectFromDate(context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      color: Colors.white,
                                      border: Border.all(color: Colors.grey),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          homeProvider
                                              .formattedSelectedFromDate,
                                          style: TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16.0),
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    homeProvider.selectToDate(context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      color: Colors.white,
                                      border: Border.all(color: Colors.grey),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          homeProvider.formattedSelectedToDate,
                                          style: TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16.0),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: DropdownButtonExample(
                                      options: [
                                        'Selected Region',
                                        'All',
                                        'Dubai',
                                        'Sharjah',
                                        'Al Ain',
                                        'Ajman',
                                        'Abu Dhabi'
                                      ],
                                      initialValue: 'Selected Region',
                                    ),
                                  )),
                              SizedBox(width: 16.0),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: CustomAutocomplete(
                                      showTitle: false,
                                      title: "",
                                      hintText: "Select Route",
                                      options: const [
                                        '101',
                                        '102',
                                        '103',
                                        '104',
                                        '105',
                                        '106'
                                      ],
                                      onSelected: (String selection) {},
                                      borderRadius: 30,
                                      borderColor: grey,
                                    ),
                                  )),
                              SizedBox(width: 16.0),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: DropdownButtonExample(
                                      options: [
                                        'Selected Product',
                                        'All',
                                        'Pet Bottles',
                                        'Five Gallon',
                                        'Hot & Cool Dispenser',
                                        'Bottle Rack',
                                        'Manual Pump',
                                        'Tissue',
                                        'Mini Water Dispenser'
                                      ],
                                      initialValue: 'Selected Product',
                                    ),
                                  )),
                            ],
                          ),
                        ),

                        SizedBox(width: 10.0),
                        // Expanded(flex: 2, child: SizedBox()),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 15),
                              decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(27)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.search,
                                    color: whiteFFFF,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: 'Search',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Container(
                                height: 50,
                                width: 50,
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border: Border.all(color: grey),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.replay,
                                    size: 30,
                                    color: black0000,
                                  ),
                                )),
                          ],
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: blue3F9D)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/excel.png',
                                scale: 4,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 16.0, bottom: 16.0, right: 16.0),
                    child: Row(
                      children: [
                        Row(
                          children: [
                            'Hot & Cool Dispenser',
                            'Mini Water Dispenser',
                            'Bottle Rack',
                            'Manual Pump'
                          ].map((filter) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: InkWell(
                                onTap: () {
                                  filterProvider
                                      .setSelectedAccessoriesFilter(filter);
                                },
                                child: Container(
                                  height: 45,
                                  //width: 100,
                                  padding: const EdgeInsets.only(
                                      top: 8, bottom: 8, left: 16, right: 16),
                                  decoration: BoxDecoration(
                                    color: filterProvider
                                                .selectedAccessoriesFilter ==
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        filter,
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                            color: filterProvider
                                                        .selectedAccessoriesFilter ==
                                                    filter
                                                ? Colors.white
                                                : Colors.black,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        filterProvider.selectedAccessoriesFilter ==
                                'Hot & Cool Dispenser'
                            ? Container(
                                width: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: DropdownButtonExample(
                                  options: [
                                    'Product Serial No',
                                    'AB1234567890',
                                    'CD1234567890',
                                    'EF1234567890',
                                    'GH1234567890',
                                    'IJ1234567890',
                                    'KL1234567890',
                                    'MN1234567890',
                                    'OP1234567890',
                                    'QR1234567890',
                                    'ST1234567890',
                                    'UV1234567890',
                                    'WX1234567890',
                                  ],
                                  initialValue: 'Product Serial No',
                                ),
                              )
                            : SizedBox(),
                        sizedBoxWT10,
                      ],
                    ),
                  ),

                  // Data Table
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _getTableForFilter(
                        filterProvider.selectedAccessoriesFilter, context),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildPagination(
                        filterProvider.selectedAccessoriesFilter ==
                                'Hot & Cool Dispenser'
                            ? rowsForHCDispenser
                            : filterProvider.selectedAccessoriesFilter ==
                                    'Mini Water Dispenser'
                                ? rowDataForMiniWater
                                : filterProvider.selectedAccessoriesFilter ==
                                        'Bottle Rack'
                                    ? rowDataForBottleRack
                                    : rowDataForManualPump),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

        if (selectedDate != null) {
          final dateProvider =
              Provider.of<AdminWebProvider>(context, listen: false);
          if (isFromDate) {
            dateProvider.setFromDate(selectedDate);
          } else {
            dateProvider.setToDate(selectedDate);
          }
        }
      },
      child: Consumer<AdminWebProvider>(
        builder: (context, dateProvider, child) {
          String displayText = label;
          final dateFormatter = DateFormat('MM/dd/yyyy');
          if (isFromDate && dateProvider.fromDate != null) {
            displayText = dateFormatter.format(dateProvider.fromDate!);
          } else if (!isFromDate && dateProvider.toDate != null) {
            displayText = dateFormatter.format(dateProvider.toDate!);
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

  Widget _buildDropdown(String hint) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              hint,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          items: [],
          onChanged: (value) {},
          isExpanded: true,
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ),
        ),
      ),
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
