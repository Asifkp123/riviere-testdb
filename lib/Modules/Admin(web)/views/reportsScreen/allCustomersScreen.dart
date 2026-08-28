import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';

class AllCustomersScreen extends StatefulWidget {
  const AllCustomersScreen({super.key});

  @override
  State<AllCustomersScreen> createState() => _AllCustomersScreenState();
}

class _AllCustomersScreenState extends State<AllCustomersScreen> {
  ReportFilterModel? appliedFilters;

  final List<String> headingsForCustomerConsumption = const [
    'SL',
    'Added Date',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Foc',
    'M-Foc',
    'Address',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
    'Sales Executive',
    'Active Date',
    'Products',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.fetchAndAddSalesExecutiveNames();
      adminPro.fetchAndAddSalesManNames();
      adminPro.fetchStaffForPhoneOrderFilter();
      adminPro.getRouteDetails();
      _fetchData(adminPro);
    });
  }

  void _fetchData(AdminProvider adminPro) {
    adminPro.fetchInitialCustomersReport(
      fromPetBottle: appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
      fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
          ? (appliedFilters?.petBottleFocQty ?? "All")
          : null,
      foc: appliedFilters?.isFoc == true
          ? (appliedFilters?.focQty ?? "All")
          : null,
      mFoc: appliedFilters?.isMfoc == true
          ? (appliedFilters?.mfocQty ?? "All")
          : null,
      statusQuery: adminPro.selectedCustomerStatus,
      salesExecutiveQuery: appliedFilters?.staff,
      routeNumber: appliedFilters?.route,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDayQuery: appliedFilters?.serviceDay,
      regionQuery: appliedFilters?.region,
      queryText: adminPro.searchControllerforCustomerReport.text,
      fromDate: appliedFilters?.dateRange?.start,
      toDate: appliedFilters?.dateRange?.end,
      dsrBottlesQuery: appliedFilters?.dsrBottles,
      staffTypeQuery: appliedFilters?.staffType,
    );
  }

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    final ReportFilterModel? result = await showDialog<ReportFilterModel>(
      context: context,
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: appliedFilters,
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          showServiceDay: true,
          showProduct: false,
          showBuildingDetails: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showOthers: true,
          showFoc: true,
          showMfoc: true,
          showConsumptionBottle: false,
          showDsrBottles: true,
          showPrice: false,
          showPetBottleCustomer: true,
          showPetBottleFoc: true,
          regions: adminPro.regionListForRepost,
          onGetRoutesByRegion: (region) {
            return adminPro.getRoutesByRegion(context, region ?? "All");
          },
          routes: const [
            '40',
            '41',
            '42',
            '43',
            '62',
          ],
          serviceDays: const [
            'Sunday',
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Friday',
            'Saturday',
          ],
          customerTypes: const [
            'Residence Customer',
            'Corporate Customer',
            'Watchman',
            'Shop',
            'Credit Customer',
            'One - time Customer',
          ],
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          staffs: adminPro.salesExecutiveNames.isNotEmpty
              ? adminPro.salesExecutiveNames
              : const [
                  'Staff 1',
                  'Staff 2',
                  'Staff 3',
                ],
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result;
      });
      _fetchData(adminPro);
    }
  }

  void _onSearch() {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    _fetchData(adminPro);
  }

  void _onRefresh() {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    setState(() {
      appliedFilters = null;
      adminPro.searchControllerforCustomerReport.clear();
    });
    adminPro.refreshCustomerReport();
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Row(
        children: [
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  // HEADERm
                  ReportHeaderWidget(
                    title: 'All Customers Report',
                    isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                    onToggleSidebar: () {
                      sidebarProvider.toggleReportSidebarVisibility();
                    },
                  ),

                  // MAIN CONTENT
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
                      child: Consumer<AdminProvider>(
                        builder: (context, adminPro, child) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // SEARCH + FILTER + ACTION BUTTONS
                              Row(
                                children: [
                                  CustomSearchFieldForReports(
                                    controller: adminPro
                                        .searchControllerforCustomerReport,
                                    width: 250,
                                    onChanged: (value) {
                                      // Search trigger
                                    },
                                    onSubmitted: (value) {
                                      _onSearch();
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  ReportFilterButton(
                                    onTap: _openFilterDialog,
                                    hasActiveFilters: appliedFilters != null,
                                  ),
                                  const SizedBox(width: 10),
                                  ReportSearchButton(
                                    onTap: _onSearch,
                                  ),
                                  const Spacer(),
                                  ReportActionButton(
                                    icon: Icons.refresh,
                                    onTap: _onRefresh,
                                  ),
                                  const SizedBox(width: 10),
                                  adminPro.isDownloadingExcel
                                      ? const SizedBox(
                                          width: 36,
                                          height: 36,
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          ),
                                        )
                                      : ReportActionButton(
                                          icon: Icons.table_view_outlined,
                                          onTap: () => adminPro
                                              .downloadAllCustomersReportAsExcel(
                                            fromWhere: null,
                                          ),
                                        ),
                                ],
                              ),

                              // APPLIED FILTER PILLS
                              ReportAppliedFiltersWidget(
                                appliedFilters: appliedFilters,
                              ),

                              const SizedBox(height: 12),

                              // TABLE
                              Expanded(
                                child: _buildDataTable(
                                  headingsForCustomerConsumption,
                                  convertCustomerReportToRows(
                                    adminPro.selectedCustomerNameForReport
                                            .isEmpty
                                        ? adminPro.filterCustomersReportList
                                        : adminPro.filterCustomersReportList
                                            .where((customer) =>
                                                customer.customerName ==
                                                adminPro
                                                    .selectedCustomerNameForReport)
                                            .toList(),
                                  ),
                                  context,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // PAGINATION
                              adminPro.isLoadingCustomers
                                  ? const Center(
                                      child: SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    )
                                  : PaginationCustomerWidget(
                                      appliedFilters: appliedFilters,
                                    ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataTable(
    List<String> columns,
    List<List<String>> rows,
    BuildContext context,
  ) {
    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    final List<double> colWidths = [
      50, // SL
      120, // Added Date
      120, // Region
      100, // Route
      150, // Customer Type
      200, // Customer Name
      120, // Customer ID
      130, // Phone Number
      120, // Service Day
      100, // DSR Bottles
      80, // Foc
      80, // M-Foc
      250, // Address
      150, // Building Name
      120, // Building Number
      80, // Floor
      100, // Room Number
      160, // Sales Executive
      120, // Active Date
      250, // Products
    ];

    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFF3F8FF),
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(columns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          right: const BorderSide(
                            color: Colors.white,
                            width: 1.5,
                          ),
                          left: index == 0
                              ? const BorderSide(
                                  color: Colors.white,
                                  width: 1.5,
                                )
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: GoogleFonts.poppins(
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemExtent: 70,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: index.isEven
                            ? Colors.white
                            : const Color(0xFFF7F9FC),
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(columns.length, (colIndex) {
                          return Container(
                            width: colWidths[colIndex] + 20,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                right: const BorderSide(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                                left: colIndex == 0
                                    ? const BorderSide(
                                        color: Colors.white,
                                        width: 1.5,
                                      )
                                    : BorderSide.none,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: SingleChildScrollView(
                              child: Text(
                                rows[index][colIndex],
                                style: GoogleFonts.poppins(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String formatProductsAndCoupons(CustomerReportModel report) {
  List<String> items = [];

  if (report.products != null && report.products!.isNotEmpty) {
    report.products!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        String name = value['NAME']?.toString() ?? '';
        dynamic quantity = value['QUANTITY'] ?? 0;
        if (name.isNotEmpty && quantity != 0) {
          items.add('$name($quantity)');
        }
      }
    });
  }

  if (report.couponData != null && report.couponData!.isNotEmpty) {
    report.couponData!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        String name = value['NAME']?.toString() ?? '';
        dynamic quantity = value['QUANTITY'] ?? 0;
        if (name.isNotEmpty && quantity != 0) {
          items.add('$name($quantity)');
        }
      }
    });
  }

  return items.isEmpty ? '-' : items.join(', ');
}

List<List<String>> convertCustomerReportToRows(
  List<CustomerReportModel> reports,
) {
  return reports.map((report) {
    return [
      report.serialNo?.toString() ?? '-',
      report.addedDate != null
          ? DateFormat('dd-MM-yyyy').format(report.addedDate!)
          : '-',
      report.region,
      report.route,
      report.customerCategory,
      report.customerName,
      report.customerId,
      report.customerPhone,
      report.serviceDay.join(', '),
      report.dsrBottles.toString(),
      report.foc.toString(),
      report.mFoc.toString(),
      report.location,
      report.buildingName,
      report.buildingNumber,
      report.floor,
      report.roomNumber,
      report.salesexecutive,
      report.followUpDate != null
          ? DateFormat('dd-MM-yyyy').format(report.followUpDate!)
          : '-',
      formatProductsAndCoupons(report),
    ];
  }).toList();
}

class PaginationCustomerWidget extends StatelessWidget {
  final ReportFilterModel? appliedFilters;
  const PaginationCustomerWidget({super.key, this.appliedFilters});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomersReportAtPage(
              pageIndex,
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              routeNumber: appliedFilters?.route,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "All")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "All")
                  : null,
              serviceDayQuery: appliedFilters?.serviceDay,
              regionQuery: appliedFilters?.region,
              dsrBottlesQuery: appliedFilters?.dsrBottles,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              statusQuery: provider.selectedCustomerStatus,
              customerTypeQuery: appliedFilters?.customerType,
              salesExecutiveQuery: appliedFilters?.staff,
              staffTypeQuery: appliedFilters?.staffType,
            );
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex - 1,
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "All")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "All")
                  : null,
              routeNumber: appliedFilters?.route,
              serviceDayQuery: appliedFilters?.serviceDay,
              regionQuery: appliedFilters?.region,
              dsrBottlesQuery: appliedFilters?.dsrBottles,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              statusQuery: provider.selectedCustomerStatus,
              customerTypeQuery: appliedFilters?.customerType,
              salesExecutiveQuery: appliedFilters?.staff,
              staffTypeQuery: appliedFilters?.staffType,
            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex + 1,
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "All")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "All")
                  : null,
              routeNumber: appliedFilters?.route,
              serviceDayQuery: appliedFilters?.serviceDay,
              regionQuery: appliedFilters?.region,
              dsrBottlesQuery: appliedFilters?.dsrBottles,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              statusQuery: provider.selectedCustomerStatus,
              customerTypeQuery: appliedFilters?.customerType,
              salesExecutiveQuery: appliedFilters?.staff,
              staffTypeQuery: appliedFilters?.staffType,
            );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}

class CustomAutocompleteStaffReport extends StatefulWidget {
  final String initialValue;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteStaffReport({
    super.key,
    required this.initialValue,
    required this.options,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteStaffReport> createState() =>
      _CustomAutocompleteStaffReportState();
}

class _CustomAutocompleteStaffReportState
    extends State<CustomAutocompleteStaffReport> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteStaffReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  String _getValidDropdownValue(
      List<String> list, String value, String fallback) {
    return list.contains(value) ? value : fallback;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = widget.options;

        final validInitialValue = _getValidDropdownValue(
          options,
          dropdownProvider.selectedValueforreport,
          widget.initialValue,
        );

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: validInitialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            dropdownProvider.updateSelectedValue(selection);
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: widget.onChanged,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Select Staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
                            fontSize: 12.04,
                            fontWeight: FontWeight.w400,
                            color: black1111,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class CustomAutocompleteCustomerReport extends StatefulWidget {
  final String initialValue;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteCustomerReport({
    super.key,
    required this.initialValue,
    required this.options,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteCustomerReport> createState() =>
      _CustomAutocompleteCustomerReportState();
}

class _CustomAutocompleteCustomerReportState
    extends State<CustomAutocompleteCustomerReport> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteCustomerReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = widget.options;

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: widget.initialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: _controller?.text.isNotEmpty == true
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            setState(() {
                              _controller?.clear();
                              controller.clear();
                            });
                            if (widget.onChanged != null) widget.onChanged!('');
                          },
                        )
                      : const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Select staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
                            fontSize: 12.04,
                            fontWeight: FontWeight.w400,
                            color: black1111,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
