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

class ExistingCustomersScreen extends StatefulWidget {
  const ExistingCustomersScreen({super.key});

  @override
  State<ExistingCustomersScreen> createState() =>
      _ExistingCustomersScreenState();
}

class _ExistingCustomersScreenState extends State<ExistingCustomersScreen> {
  ReportFilterModel? appliedFilters;

  final List<String> headingsForCustomerConsumption = const [
    'SL',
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
    'Deposit Gallon Bottle',
    'Facility Gallon Bottle',
    'Facility Hot & Cool Dispenser',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.fetchStaffForPhoneOrderFilter();
      adminPro.fetchAndAddSalesExecutiveNames();
      adminPro.fetchAndAddSalesManNames();
      adminPro.getRouteDetails();
      adminPro.customersReportList.clear();
      adminPro.filterCustomersReportList.clear();
      adminPro.customersDocCount = 0;
      adminPro.customersTotalPages = 0;
      adminPro.customersCurrentPageIndex = 0;
    });
  }

  void _fetchData(AdminProvider adminPro) {
    adminPro.fetchInitialCustomersReport(
      fromWhere: "Existing",
      fromPetBottle: appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
      fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
          ? (appliedFilters?.petBottleFocQty ?? "All")
          : null,
      foc: appliedFilters?.isFoc == true
          ? (appliedFilters?.focQty ?? "FOC")
          : null,
      mFoc: appliedFilters?.isMfoc == true
          ? (appliedFilters?.mfocQty ?? "MFOC")
          : null,
      statusQuery: adminPro.selectedCustomerStatus,
      salesExecutiveQuery: appliedFilters?.staff,
      routeNumber: appliedFilters?.route,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDayQuery: appliedFilters?.serviceDay,
      regionQuery: appliedFilters?.region,
      productQuery: appliedFilters?.product,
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
          showProduct: true,
          showServiceDay: true,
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
          products: adminPro.existingCustomersProductList.isNotEmpty
              ? adminPro.existingCustomersProductList
              : const [
                  '5 Gallon',
                  'Pet Bottle',
                  'Manual Pump',
                  'Hot & Cold Dispenser',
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
                  // HEADER
                  ReportHeaderWidget(
                    title: 'Existing Customers Report',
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
                                            fromWhere: "Existing",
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
      180, // Deposit Gallon Bottle
      180, // Facility Gallon Bottle
      230, // Facility Hot & Cool Dispenser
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

List<List<String>> convertCustomerReportToRows(
  List<CustomerReportModel> reports,
) {
  return reports.map((report) {
    return [
      report.serialNo?.toString() ?? '-',
      report.region,
      report.route,
      report.customerCategory,
      report.customerName,
      report.customerCode.isNotEmpty ? report.customerCode : report.customerId,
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
      report.depositCount.toString(),
      report.facilityCount.toString(),
      report.hotAndCoolDispenserCount.toString(),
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
              fromWhere: "Existing",
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "FOC")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "MFOC")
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
              productQuery: appliedFilters?.product,
              staffTypeQuery: appliedFilters?.staffType,
            );
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex - 1,
              fromWhere: "Existing",
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "FOC")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "MFOC")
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
              productQuery: appliedFilters?.product,
              staffTypeQuery: appliedFilters?.staffType,
            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex + 1,
              fromWhere: "Existing",
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "FOC")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "MFOC")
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
              productQuery: appliedFilters?.product,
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
