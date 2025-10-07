import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../Customer Care (Web)/modalClass/modals.dart';

class ServiceReportScreen extends StatelessWidget {
  ServiceReportScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> headingsForCustomerConsumption = [
    'Product',
    'Product Type',
    'Complaint',
    'Complaint Brief',
    'Customer Name',
    'Customer ID',
    'Region',
    'Route',
    'Salesman',
    'Pickup Date',
    'Pending Date',
    'Postponed Date',
    'Service Date',
    'Remark',
    'Service Charge',
    'Returned Date',
    'Completed Date',
  ];
  List<List<String>> rowDataForCustomerConsumption = [
    [
      'Water Bottle',
      'Sale',
      'Leakage',
      'Bottle is leaking',
      'John Doe',
      'CUST001',
      'Dubai',
      'Route-101',
      'Salesman A',
      '01/01/2023',
      '02/01/2023',
      '03/01/2023',
      '04/01/2023',
      'Fixed',
      '10 AED',
      '05/01/2023',
      '06/01/2023',
    ],
    [
      'Juice Pack',
      'Sale',
      'Damaged',
      'Pack is damaged',
      'Jane Smith',
      'CUST002',
      'Abu Dhabi',
      'Route-102',
      'Salesman B',
      '02/01/2023',
      '03/01/2023',
      '04/01/2023',
      '05/01/2023',
      'Replaced',
      '15 AED',
      '06/01/2023',
      '07/01/2023',
    ],
    [
      'Milk Carton',
      'Sale',
      'Expired',
      'Milk is expired',
      'Michael Brown',
      'CUST003',
      'Sharjah',
      'Route-103',
      'Salesman C',
      '03/01/2023',
      '04/01/2023',
      '05/01/2023',
      '06/01/2023',
      'Refunded',
      '20 AED',
      '07/01/2023',
      '08/01/2023',
    ],
    [
      'Bread Pack',
      'Sale',
      'Moldy',
      'Bread has mold',
      'Emily Davis',
      'CUST004',
      'Ajman',
      'Route-104',
      'Salesman D',
      '04/01/2023',
      '05/01/2023',
      '06/01/2023',
      '07/01/2023',
      'Replaced',
      '5 AED',
      '08/01/2023',
      '09/01/2023',
    ],
    [
      'Egg Carton',
      'Sale',
      'Broken',
      'Eggs are broken',
      'Chris Green',
      'CUST005',
      'Al Ain',
      'Route-105',
      'Salesman E',
      '05/01/2023',
      '06/01/2023',
      '07/01/2023',
      '08/01/2023',
      'Refunded',
      '12 AED',
      '09/01/2023',
      '10/01/2023',
    ],
    [
      'Cheese Pack',
      'Sale',
      'Spoiled',
      'Cheese is spoiled',
      'David Wilson',
      'CUST006',
      'Dubai',
      'Route-106',
      'Salesman F',
      '06/01/2023',
      '07/01/2023',
      '08/01/2023',
      '09/01/2023',
      'Replaced',
      '18 AED',
      '10/01/2023',
      '11/01/2023',
    ],
    [
      'Butter Pack',
      'Sale',
      'Melted',
      'Butter is melted',
      'Patricia White',
      'CUST007',
      'Abu Dhabi',
      'Route-107',
      'Salesman G',
      '07/01/2023',
      '08/01/2023',
      '09/01/2023',
      '10/01/2023',
      'Refunded',
      '8 AED',
      '11/01/2023',
      '12/01/2023',
    ],
    [
      'Yogurt Pack',
      'Sale',
      'Sour',
      'Yogurt is sour',
      'Daniel Martinez',
      'CUST008',
      'Sharjah',
      'Route-108',
      'Salesman H',
      '08/01/2023',
      '09/01/2023',
      '10/01/2023',
      '11/01/2023',
      'Replaced',
      '10 AED',
      '12/01/2023',
      '13/01/2023',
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
                          text: "Service Report",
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
                        Consumer<AdminProvider>(
                          builder: (context,adPro,_) {
                            return Container(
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
                              child:  TextField(
                                controller: adPro.serviceRequestSearchQuery,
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
                            );
                          }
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
                            Consumer<AdminProvider>(
                              builder: (context,adPro,_) {
                                return InkWell(
                                  onTap: (){
                                    adPro.fetchInitialServiceRequests(
                                      queryText: adPro.serviceRequestSearchQuery.text,
                                    );
                                  },
                                  child: Container(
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
                                );
                              }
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
                        Container(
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
                              'Customer Type',
                              'Residence Customer',
                              'Corporate customer',
                              'Watch Man',
                              'Shop',
                            ],
                            initialValue: 'Customer Type',
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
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
                              'Complaint Type',
                              'Leakage',
                              'Damaged',
                              'Expired',
                              'Moldy',
                              'Broken',
                              'Spoiled',
                              'Melted',
                              'Sour'
                            ],
                            initialValue: 'Complaint Type',
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Data Table
                  Consumer<AdminProvider>(
                    builder: (context,adPro,_) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child:
                        // _buildDataTable(headingsForCustomerConsumption,
                        //     rowDataForCustomerConsumption, context),
                        ServiceRequestReportTable(requests:adPro.filterServiceRequestReportList,),
                      );
                    }
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildPagination(rowDataForCustomerConsumption),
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
class ServiceRequestReportTable extends StatelessWidget {
  final List<ServiceRequestModel> requests;

  const ServiceRequestReportTable({super.key, required this.requests});

  @override
  Widget build(BuildContext context) {
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    final rowDataForCustomerConsumption = requests.expand((req) {
      final productsList = (req.products['items'] as List<dynamic>? ?? [])
          .map((prod) => [
        prod['PRODUCT_NAME'] ?? "",
        prod['SALE_TYPE'] ?? "",
        req.complaint,
        req.complaintBrief,
        req.customerName,
        req.customerId,
        req.region,
        req.route,
        req.salesMan,
        req.pickupDate != DateTime(0) ? fmt.format(req.pickupDate) : "",
        req.pendingDate != DateTime(0) ? fmt.format(req.pendingDate) : "",
        req.postponedDate != DateTime(0) ? fmt.format(req.postponedDate) : "",
        req.returnedDate != DateTime(0) ? fmt.format(req.returnedDate) : "",
        req.servicedDate != DateTime(0) ? fmt.format(req.servicedDate) : "",
      ])
          .toList();

      if (productsList.isEmpty) {
        productsList.add([
          "",
          "",
          req.complaint,
          req.complaintBrief,
          req.customerName,
          req.customerId,
          req.region,
          req.route,
          req.salesMan,
          req.pickupDate != DateTime(0) ? fmt.format(req.pickupDate) : "",
          req.pendingDate != DateTime(0) ? fmt.format(req.pendingDate) : "",
          req.postponedDate != DateTime(0) ? fmt.format(req.postponedDate) : "",
          req.returnedDate != DateTime(0) ? fmt.format(req.returnedDate) : "",
          req.servicedDate != DateTime(0) ? fmt.format(req.servicedDate) : "",
        ]);
      }

      return productsList;
    }).toList();

    final headingsForCustomerConsumption = [
      'Product',
      'Product Type',
      'Complaint',
      'Complaint Brief',
      'Customer Name',
      'Customer ID',
      'Region',
      'Route',
      'Salesman',
      'Pickup Date',
      'Pending Date',
      'Postponed Date',
      'Returned Date',
      'Serviced Date',
    ];

    return _buildDataTable(headingsForCustomerConsumption, rowDataForCustomerConsumption, context);
  }

  Widget _buildDataTable(List<String> columns, List<List<dynamic>> rows, BuildContext context) {
    final paginationProvider = Provider.of<PaginationProvider>(context);
    final paginatedRows = paginationProvider.getPaginatedData(rows);

    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          border: TableBorder.all(color: Colors.grey.shade300),
          columns: [
            const DataColumn(label: Text('SL')),
            ...columns.map((col) => DataColumn(label: Text(col))),
          ],
          rows: List.generate(
            paginatedRows.length,
                (index) => DataRow(cells: [
              DataCell(Text('${startIndex + index + 1}')),
              ...paginatedRows[index].map((cell) => DataCell(Text(cell))),
            ]),
          ),
        ),
      ),
    );
  }
}
