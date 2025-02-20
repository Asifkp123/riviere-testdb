import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

class CompanyAdjustmentReportScreen extends StatelessWidget {
  CompanyAdjustmentReportScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> columnsForMissingAdjustment = [
    'Region',
    'Route',
    'Date&Time',
    'Driver Name',
    'Product',
    'Quantity',
    'Amount',
  ];
  List<List<String>> rowsForMissingAdjustment = [
    [
      'Dubai',
      'Route-101',
      '30/09/2024 10:30 AM',
      'John Doe',
      'Five Gallon Bottle',
      '2',
      'AED 40',
    ],
    [
      'Abu Dhabi',
      'Route-102',
      '01/10/2024 11:00 AM',
      'Michael Brown',
      'Pet Bottles',
      '8',
      'AED 160',
    ],
    [
      'Al Ain',
      'Route-103',
      '02/10/2024 09:00 AM',
      'Chris Green',
      'Five Gallon Bottle',
      '7',
      'AED 140',
    ],
    [
      'Ajman',
      'Route-104',
      '03/10/2024 08:30 AM',
      'Patricia White',
      'Hot & Cool Dispenser',
      '3',
      'AED 600',
    ],
    [
      'Sharjah',
      'Route-105',
      '04/10/2024 12:00 PM',
      'Linda Lewis',
      'Bottle Rack',
      '5',
      'AED 100',
    ],
    [
      'Dubai',
      'Route-106',
      '05/10/2024 02:00 PM',
      'George King',
      'Manual Pump',
      '5',
      'AED 100',
    ],
    [
      'Abu Dhabi',
      'Route-107',
      '06/10/2024 03:30 PM',
      'Henry Scott',
      'Tissue',
      '10',
      'AED 50',
    ],
    [
      'Al Ain',
      'Route-108',
      '07/10/2024 04:00 PM',
      'Irene Baker',
      'Mini Water Dispenser',
      '2',
      'AED 200',
    ],
  ];
  List<String> headingsForLostAdjustment = [
    'Region',
    'Route',
    'Date&Time',
    'Product',
    'Quantity',
    'Amount',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Salesman Name',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Address',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
  ];
  List<List<String>> rowDataForLostAdjustment = [
    [
      'Dubai',
      'Route-101',
      '30/09/2024 10:30 AM',
      'Five Gallon Bottle',
      '2',
      'AED 40',
      'Residential',
      'John Doe',
      'j48759655',
      'Khalid',
      '0501234567',
      'Monday',
      '5',
      'Sheikh Zayed Road, Dubai',
      'Skyview Residency',
      '83',
      '2',
      '101',
    ],
    [
      'Abu Dhabi',
      'Route-102',
      '01/10/2024 11:00 AM',
      'Pet Bottles',
      '8',
      'AED 160',
      'Commercial',
      'Bob Williams',
      'CUST002',
      'Khalid',
      '0502345678',
      'Tuesday',
      '6',
      '456 Elm St',
      'Building B',
      '10',
      '5',
      '202',
    ],
    [
      'Al Ain',
      'Route-103',
      '02/10/2024 09:00 AM',
      'Five Gallon Bottle',
      '7',
      'AED 140',
      'Residential',
      'Charlie Harris',
      'CUST003',
      'Khalid',
      '0503456789',
      'Wednesday',
      '7',
      '789 Pine St',
      'Building C',
      '10',
      '8',
      '303',
    ],
    [
      'Ajman',
      'Route-104',
      '03/10/2024 08:30 AM',
      'Hot & Cool Dispenser',
      '3',
      'AED 600',
      'Commercial',
      'Diana Clark',
      'CUST004',
      'Khalid',
      '0504567890',
      'Thursday',
      '8',
      '101 Maple St',
      'Building D',
      '10',
      '12',
      '404',
    ],
    [
      'Sharjah',
      'Route-105',
      '04/10/2024 12:00 PM',
      'Bottle Rack',
      '5',
      'AED 100',
      'Residential',
      'Eve Robinson',
      'CUST005',
      'Khalid',
      '0505678901',
      'Friday',
      '9',
      '202 Oak St',
      'Building E',
      '10',
      '6',
      '505',
    ],
    [
      'Dubai',
      'Route-106',
      '05/10/2024 02:00 PM',
      'Manual Pump',
      '5',
      'AED 100',
      'Commercial',
      'Frank Wright',
      'CUST006',
      'Khalid',
      '0506789012',
      'Saturday',
      '10',
      '303 Birch St',
      'Building F',
      '10',
      '7',
      '606',
    ],
    [
      'Abu Dhabi',
      'Route-107',
      '06/10/2024 03:30 PM',
      'Tissue',
      '10',
      'AED 50',
      'Residential',
      'Grace Adams',
      'CUST007',
      'Khalid',
      '0507890123',
      'Sunday',
      '11',
      '404 Cedar St',
      'Building G',
      '10',
      '9',
      '707',
    ],
    [
      'Al Ain',
      'Route-108',
      '07/10/2024 04:00 PM',
      'Mini Water Dispenser',
      '2',
      'AED 200',
      'Commercial',
      'Hannah Carter',
      'CUST008',
      'Khalid',
      '0508901234',
      'Monday',
      '12',
      '505 Spruce St',
      'Building H',
      '10',
      '11',
      '808',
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
      case 'Missing Adjustment':
        currentColumns = columnsForMissingAdjustment;
        currentRows = rowsForMissingAdjustment;
        break;
      case 'Lost Adjustment':
        currentColumns = headingsForLostAdjustment;
        currentRows = rowDataForLostAdjustment;
        break;

      default:
        currentColumns = columnsForMissingAdjustment;
        currentRows = rowsForMissingAdjustment;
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
                                        'assets/arrow-right-double.png',
                                        scale: 4,
                                      )),
                                ),
                              )
                            : SizedBox(),
                        SizedBox(width: 16),
                        Text_Widget(
                          text: "Company Adjustment Report",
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
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          homeProvider
                                              .formattedSelectedFromDate,
                                          style: TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(width: 5),
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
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
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          homeProvider.formattedSelectedToDate,
                                          style: TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(width: 5),
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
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
                          children: ['Missing Adjustment', 'Lost Adjustment']
                              .map((filter) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: InkWell(
                                onTap: () {
                                  filterProvider
                                      .setSelectedCompanyAdjustmentFilter(
                                          filter);
                                },
                                child: Container(
                                  height: 45,
                                  // width: 100,
                                  padding: const EdgeInsets.only(
                                      top: 8, bottom: 8, left: 16, right: 16),
                                  decoration: BoxDecoration(
                                    color: filterProvider
                                                .selectedCompanyAdjustmentFilter ==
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
                                        style: TextStyle(
                                          color: filterProvider
                                                      .selectedCompanyAdjustmentFilter ==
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
                            );
                          }).toList(),
                        ),
                        sizedBoxHT10,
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
                        sizedBoxWT10,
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
                              child: TextField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                maxLength: 6,
                                decoration: InputDecoration(
                                  fillColor: whiteFFFF,
                                  filled: true,
                                  hintText: 'Number of Bottles',
                                  counterText: '',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                ),
                                keyboardType: TextInputType.phone,
                              ),
                            )),
                        sizedBoxWT10,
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
                                  'Customer Type',
                                  'Residence Customer',
                                  'Corporate customer',
                                  'Watch Man',
                                  'Shop',
                                ],
                                initialValue: 'Customer Type',
                              ),
                            )),
                        sizedBoxWT10,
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
                                  'Service Day',
                                  'Monday',
                                  'Tuesday',
                                  'Wednesday',
                                  'Thursday',
                                  'Saturday',
                                  'Sunday',
                                ],
                                initialValue: 'Service Day',
                              ),
                            )),
                        sizedBoxWT10,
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
                                  'Salesman',
                                  'George King',
                                  'Sarah Hall',
                                  'Henry Scott',
                                  'Laura Young',
                                  'Irene Baker',
                                  'Kevin Nelson',
                                  'Jackie Perez',
                                  'Louis Turner',
                                  'Karen Roberts',
                                  'Mark Phillips',
                                  'Jackie Evans'
                                ],
                                initialValue: 'Salesman',
                              ),
                            )),
                      ],
                    ),
                  ),

                  // Data Table
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _getTableForFilter(
                        filterProvider.selectedCompanyAdjustmentFilter,
                        context),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildPagination(
                        filterProvider.selectedCompanyAdjustmentFilter ==
                                'Missing Adjustment'
                            ? rowsForMissingAdjustment
                            : rowDataForLostAdjustment),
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
