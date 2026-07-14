import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/models/NewCustomerModel.dart';

class NewCustomer extends StatelessWidget {
  final String from;
  NewCustomer({super.key, this.from = 'HOME'});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  final List<String> allColumns = [
    'SL',
    'Route',
    'Customer',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last week'
  ];
  final List<List<String>> allRows = [
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Faris KP',
      '08/12/2024/',
      'Muhammed RC',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
  ];

  Widget _buildDataTable(List<String> columns,
      List<NewCustomerModel> customerList, BuildContext context) {
    // Define fixed column widths matching the headers and rows perfectly
    final Map<int, TableColumnWidth> columnWidths = const {
      0: FixedColumnWidth(60.0),   // SL
      1: FixedColumnWidth(100.0),  // Route
      2: FixedColumnWidth(200.0),  // Customer
      3: FixedColumnWidth(130.0),  // Joined Date
      4: FixedColumnWidth(180.0),  // Sales Executive
      5: FixedColumnWidth(120.0),  // Initial Bottles
      6: FixedColumnWidth(120.0),  // DSR Bottles
      7: FixedColumnWidth(100.0),  // This Week
      8: FixedColumnWidth(100.0),  // Last Week
      9: FixedColumnWidth(120.0),  // 2nd Last week
    };

    final headerTable = Table(
      columnWidths: columnWidths,
      border: TableBorder.all(
        color: Colors.white,
        width: 1.5,
      ),
      children: [
        TableRow(
          decoration: BoxDecoration(color: blue8ED0),
          children: columns.asMap().entries.map((entry) {
            final index = entry.key;
            final column = entry.value;
            Widget label = Text(
              column,
              style: const TextStyle(
                color: whiteFFFF,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            );

            if ([
              'Joined Date',
              'Initial Bottles',
              'DSR Bottles',
              'This Week',
              'Last Week',
              '2nd Last week'
            ].contains(column)) {
              label = Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(child: label),
                  sizedBoxWT10,
                  Image.asset(
                    'assets/icons/sortIcon.png',
                    height: 16,
                    width: 16,
                  ),
                ],
              );
            }

            return Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              alignment: _isAlignedRight(index, columns)
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: label,
            );
          }).toList(),
        ),
      ],
    );

    final bodyTable = Table(
      columnWidths: columnWidths,
      border: TableBorder.all(
        color: Colors.white,
        width: 1.5,
      ),
      children: List.generate(
        customerList.length,
        (index) {
          final customer = customerList[index];
          final List<String> rowData = [
            customer.slNo.toString(),
            customer.rountNo,
            customer.name,
            _formatDate(customer.joinDate),
            customer.addedExcecutive,
            customer.intialBottles.toString(),
            customer.dsrBottles.toString(),
            customer.thisWeek,
            customer.lastWeek,
            customer.secondLastWeek,
          ];

          return TableRow(
            decoration: BoxDecoration(
              color: index.isEven ? Colors.white : whiteF5F5,
            ),
            children: rowData.asMap().entries.map((entry) {
              final cell = entry.value;
              final columnIndex = entry.key;
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                alignment: _isAlignedRight(columnIndex, columns)
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Text(
                  cell,
                  style: const TextStyle(
                    color: black2129,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );

    const double totalWidth = 1230.0;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            children: [
              headerTable,
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: bodyTable,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isAlignedRight(int columnIndex, List<String> columns) {
    final alignedColumns = [
      'Initial Bottles',
      'DSR Bottles',
      'This Week',
      'Last Week',
      '2nd Last week'
    ];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
  }

  Widget _buildFilters(BuildContext context, BranchManagerSalesProvider salesPro,
      double height, double width) {
    return Row(
      children: [
        Expanded(
          flex: 14,
          child: Consumer<BranchManagerSalesProvider>(
              builder: (context, bmPro, child) {
            return Row(
              children: [
                Visibility(
                    visible: from == 'ROUTE',
                    child: IconButton(
                        onPressed: () {
                          finish(context);
                        },
                        icon: const Icon(Icons.arrow_back_ios))),
                Visibility(
                  visible: from != 'ROUTE',
                  child: Expanded(
                    child: buildDropdownField(
                      ' Route',
                      bmPro.routeList,
                      bmPro.selectedActivityRoute,
                      (value) {
                        bmPro.selectedActivityRoutee = value;
                      },
                      100,
                      height / 17,
                      width / 125,
                      16,
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                SizedBox(
                  width: 300,
                  child: InkWell(
                    onTap: () {
                      _showDateRangePickerDialog(context, salesPro);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.calendar_month,
                            color: black5454,
                            size: 24,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            salesPro.selectedFromDate != null &&
                                    salesPro.selectedToDate != null
                                ? "${salesPro.formattedSelectedFromDate} - ${salesPro.formattedSelectedToDate}"
                                : "Select Date Range",
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: black5454),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: buildDropdownField(
                    'Select Added Type',
                    ['salesman', 'sales executive'],
                    bmPro.selectedAddedType,
                    (value) {
                      bmPro.filterSelectedCategory = value;
                    },
                    100,
                    height / 17,
                    width / 125,
                    16,
                  ),
                ),
              ],
            );
          }),
        ),
        const SizedBox(
          width: 10,
        ),
        Consumer<BranchManagerSalesProvider>(
            builder: (context, valuee, child) {
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: () {
              if (valuee.selectedFromDate != null ||
                  valuee.selectedToDate != null ||
                  valuee.selectedActivityRoutee != null ||
                  valuee.filterSelectedCategory != null) {
                valuee.getBranchAllNewCustomers(
                    from, valuee.routeNoSelected);
              } else {
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(
                  content: Center(
                      child: Text('Please select Filter Options')),
                  backgroundColor: Colors.black,
                ));
              }
            },
            child: Container(
              width: 80,
              height: 40,
              decoration: BoxDecoration(
                color: blue3F9D,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text_Widget(
                      text: "Apply",
                      fontSize: width / 118,
                      fontweight: wt500,
                      color: Colors.white),
                ],
              ),
            ),
          );
        }),
        const SizedBox(
          width: 10,
        ),
        InkWell(
          onTap: () {
            BranchManagerSalesProvider bmSalesProvider =
                Provider.of<BranchManagerSalesProvider>(context,
                    listen: false);
            bmSalesProvider.clearFilterNewCustomers(from);
          },
          child: Container(
            width: 35,
            height: 35,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: blue3F9D,
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.refresh,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Consumer<BranchManagerSalesProvider>(
          builder: (context, val, _) {
            return InkWell(
              onTap: val.isExportingExcel
                  ? null
                  : () {
                      val.exportNewCustomersToExcel(
                        screenType: 'BM',
                        from: from,
                        routeNo: val.routeNoSelected,
                      );
                    },
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                ),
                alignment: Alignment.center,
                child: val.isExportingExcel
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : Image.asset(
                        "assets/icons/excel.png",
                        height: 20,
                        width: 20,
                      ),
              ),
            );
          },
        )
      ],
    );
  }

  Widget _buildTableSection(BranchManagerSalesProvider va, double height,
      double width, BuildContext context) {
    if (va.loaderBool && va.filterBranchWiseNewCustomersList.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (va.filterBranchWiseNewCustomersList.isEmpty) {
      return const Center(child: Text("No Customers Available"));
    }
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification notification) {
        if (notification is ScrollEndNotification) {
          double maxScroll = notification.metrics.maxScrollExtent;
          double currentScroll = notification.metrics.pixels;
          if (maxScroll - currentScroll < 100) {
            if (!va.isLoadingMoreCustomers && va.hasMoreCustomers) {
              va.loadMoreCustomersGM(
                  from, va.routeNoSelected, va.regionIdpassed);
            }
          }
        }
        return false;
      },
      child: Column(
        children: [
          Expanded(
            child: _buildDataTable(
                allColumns, va.filterBranchWiseNewCustomersList, context),
          ),
          if (va.isLoadingMoreCustomers)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: CircularProgressIndicator(),
            ),
          if (!va.hasMoreCustomers &&
              va.filterBranchWiseNewCustomersList.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text('No more customers to load',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final sidebarProvider = Provider.of<DashboardScreenProviderForBM>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          // 1. Heading and Back Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34)),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      sidebarProvider.backToPreviousScreen();
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            color: CupertinoColors.inactiveGray.withOpacity(0.34)),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: 16,
                      ),
                    ),
                  ),
                  sizedBoxWT15,
                  Expanded(
                    child: Text_Widget(
                      text: "New Customers",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Main Content (Filters and Scrollable Table Body)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Consumer<BranchManagerSalesProvider>(
                  builder: (context1, salesPro, child) {
                    return Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildFilters(context, salesPro, height, width),
                          sizedBoxHT10,
                          Expanded(
                            child: _buildTableSection(
                                salesPro, height, width, context),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // 3. Pagination Widget (Fixed at the bottom of the page)
          Consumer<BranchManagerSalesProvider>(
            builder: (context45, va, _) {
              if (va.customerDocCount <= 0) {
                return const SizedBox();
              }
              int totalPages = (va.customerDocCount / va.limit).ceil();
              int startPage =
                  (va.customerCurrentPageIndex - 4).clamp(1, totalPages);
              int endPage = (startPage + 9).clamp(startPage, totalPages);

              return Container(
                height: height / 17,
                padding: EdgeInsets.symmetric(horizontal: width / 185),
                decoration: BoxDecoration(
                  color: clFFFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: const Offset(0, -4),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: width / 10),
                    Row(
                      children: [
                        SizedBox(
                          height: width / 50,
                          width: width / 50,
                          child: ElevatedButton(
                            onPressed:
                                va.loaderBool || va.customerCurrentPageIndex <= 0
                                    ? null
                                    : () => va.fetchCustomersReportsAtPage(
                                        va.customerCurrentPageIndex - 1,
                                        from,
                                        va.routeNoSelected),
                            style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero),
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: cl000000,
                              size: width / 142.51,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (va.loaderBool)
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: SizedBox(
                              width: 25,
                              height: 25,
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else
                          Row(
                            children: [
                              for (int i = startPage; i <= endPage; i++)
                                InkWell(
                                  onTap: () => va.fetchCustomersReportsAtPage(
                                      i - 1, from, va.routeNoSelected),
                                  child: Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal: width / 350),
                                    padding: EdgeInsets.all(width / 220),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        strokeAlign: 0.5,
                                        color: va.customerCurrentPageIndex +
                                                    1 ==
                                                i
                                            ? grey9B9B
                                            : Colors.transparent,
                                        width: 0.5,
                                      ),
                                      borderRadius: BorderRadius.circular(5.0),
                                    ),
                                    child: Text(
                                      '$i',
                                      style: TextStyle(
                                        color: va.customerCurrentPageIndex +
                                                    1 ==
                                                i
                                            ? cl000000
                                            : grey9B9B,
                                        fontSize: width / 125,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        const SizedBox(width: 10),
                        SizedBox(
                          height: width / 50,
                          width: width / 50,
                          child: ElevatedButton(
                            onPressed: va.loaderBool ||
                                    (va.customerCurrentPageIndex + 1) >=
                                        totalPages
                                ? null
                                : () => va.fetchCustomersReportsAtPage(
                                    va.customerCurrentPageIndex + 1,
                                    from,
                                    va.routeNoSelected),
                            style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: cl000000,
                              size: width / 142.51,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: width / 10),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

String _formatDate(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.year}';
}

Future<void> _showDateRangePickerDialog(
    BuildContext context, BranchManagerSalesProvider salesPro) async {
  PickerDateRange? pickedRange;
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Select Date Range"),
            content: SizedBox(
              width: 300,
              height: 350,
              child: SfDateRangePicker(
                headerStyle: DateRangePickerHeaderStyle(
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                monthCellStyle: DateRangePickerMonthCellStyle(
                  blackoutDateTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  disabledDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  leadingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  weekendTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  todayTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  trailingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  specialDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                rangeSelectionColor: blue3F9D.withOpacity(0.1),
                todayHighlightColor: blue3F9D,
                selectionColor: blue3F9D,
                startRangeSelectionColor: blue3F9D,
                endRangeSelectionColor: blue3F9D,
                rangeTextStyle: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                ),
                selectionMode: DateRangePickerSelectionMode.range,
                initialSelectedRange: salesPro.selectedFromDate != null &&
                        salesPro.selectedToDate != null
                    ? PickerDateRange(
                        salesPro.selectedFromDate!,
                        salesPro.selectedToDate!,
                      )
                    : null,
                minDate: DateTime(2020),
                maxDate: DateTime.now(),
                onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                  setState(() {
                    pickedRange = args.value;
                  });
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
              ElevatedButton(
                onPressed: (pickedRange != null &&
                        pickedRange!.startDate != null &&
                        pickedRange!.endDate != null)
                    ? () {
                        salesPro.setDateRange(
                          pickedRange!.startDate,
                          pickedRange!.endDate,
                        );
                        Navigator.pop(context);
                      }
                    : null,
                child: Text(
                  "OK",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
