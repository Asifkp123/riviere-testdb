import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/new_enquiry_report_model.dart';

class NewEnquiriesReportScreen extends StatefulWidget {
  const NewEnquiriesReportScreen({super.key});

  @override
  State<NewEnquiriesReportScreen> createState() =>
      _NewEnquiriesReportScreenState();
}

class _NewEnquiriesReportScreenState extends State<NewEnquiriesReportScreen> {
  ReportFilterModel? appliedFilters;
  final TextEditingController searchController = TextEditingController();

  final List<String> headingsForCustomerConsumption = [
    "SL",
    'Region',
    'Route',
    'Date&Time',
    'Staff Type',
    'Staff Name',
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
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _fetchData(AdminProvider adminPro) {
    adminPro.fetchInitialNewEnquiryReport(
      fromPetBottle: appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
      fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true ? "All" : null,
      foc: appliedFilters?.isFoc == true ? "FOC" : null,
      mFoc: appliedFilters?.isMfoc == true ? "MFOC" : null,
      staffType: appliedFilters?.staffType,
      salesExecutiveQuery: appliedFilters?.staff,
      fromDate: appliedFilters?.dateRange?.start,
      toDate: appliedFilters?.dateRange?.end,
      queryText: searchController.text.trim(),
      regionQuery: appliedFilters?.region,
      routeNumber: appliedFilters?.route,
      customerTypeQuery: appliedFilters?.customerType,
      locationQuery: appliedFilters?.location,
      customerNameQuery: null,
    );
  }

  void _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: appliedFilters,
          // Enabled filters for New Enquiries Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          showLocation: true,
          showFoc: true,
          showMfoc: true,
          showPetBottleCustomer: true,
          showPetBottleFoc: true,
          // Disabled unused filters
          showServiceDay: false,
          showProduct: false,
          showBuildingDetails: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showConsumptionBottle: false,
          showDsrBottles: false,
          showPrice: false,
          showOthers: false,
          // Dynamic data options
          regions: adminPro.regionListForRepost,
          routes: adminPro.routeDetailsList
              .map((e) => e.routeNo)
              .where((no) => no.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          onGetRoutesByRegion: (region) {
            if (region == null || region == 'All') {
              return adminPro.routeDetailsList
                  .map((e) => e.routeNo)
                  .where((no) => no.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }
            return adminPro.routeDetailsList
                .where((r) => r.region == region)
                .map((e) => e.routeNo)
                .where((no) => no.isNotEmpty)
                .toSet()
                .toList()
              ..sort();
          },
          customerTypes: const [
            'Residence Customer',
            'Corporate customer',
            'Watch Man',
            'Shop',
          ],
          staffTypes: const [
            'Sales Executive',
            'Customer Care',
            'Salesman',
            'Driver',
          ],
          staffs: adminPro.salesExecutiveNames.isNotEmpty
              ? adminPro.salesExecutiveNames
              : adminPro.salesManNames,
          locations: adminPro.NewEnquiryReportLocationList,
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });
      _fetchData(adminPro);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
            decoration: BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: cl000000.withOpacity(0.12),
                  spreadRadius: 0,
                  blurRadius: 15,
                  offset: const Offset(1, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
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
                              sidebarProvider.toggleReportSidebarVisibility();
                            },
                            child: Image.asset(
                              'assets/web/arrow-right-double.png',
                              scale: 4,
                            ),
                          ),
                        ),
                      )
                    : const SizedBox(),
                sizedBoxWT16,
                Text_Widget(
                  text: "New Enquiries Report",
                  fontSize: 22,
                  fontweight: wt500,
                ),
              ],
            ),
          ),
          sizedBoxHT10,
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                children: [
                  // SEARCH + FILTER + ACTIONS BOX
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
                    child: Consumer<AdminProvider>(
                      builder: (context, adminPro, _) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CustomSearchFieldForReports(
                                  controller: searchController,
                                  width: 235,
                                  onChanged: (value) {},
                                ),
                                const SizedBox(width: 10),
                                ReportFilterButton(
                                  onTap: _openFilterDialog,
                                  hasActiveFilters: appliedFilters != null,
                                ),
                                const SizedBox(width: 10),
                                ReportSearchButton(
                                  onTap: () {
                                    _fetchData(adminPro);
                                  },
                                ),
                                const Spacer(),
                                ReportActionButton(
                                  icon: Icons.refresh,
                                  onTap: () {
                                    setState(() {
                                      appliedFilters = null;
                                      searchController.clear();
                                    });
                                    adminPro.refreshNewEnquiryReport();
                                  },
                                ),
                                const SizedBox(width: 10),
                                ReportActionButton(
                                  icon: Icons.table_view_outlined,
                                  onTap: () {
                                    adminPro
                                        .downloadFilteredNewEnquiryAsExcelWebApi(
                                      fromPetBottle: appliedFilters
                                                  ?.isPetBottleCustomer ==
                                              true
                                          ? "Yes"
                                          : null,
                                      fromPetBottleFoc: appliedFilters
                                                  ?.isPetBottleFoc ==
                                              true
                                          ? "All"
                                          : null,
                                      foc: appliedFilters?.isFoc == true
                                          ? "FOC"
                                          : null,
                                      mFoc: appliedFilters?.isMfoc == true
                                          ? "MFOC"
                                          : null,
                                      staffType: appliedFilters?.staffType,
                                      salesExecutiveQuery:
                                          appliedFilters?.staff,
                                      fromDate:
                                          appliedFilters?.dateRange?.start,
                                      toDate: appliedFilters?.dateRange?.end,
                                      queryText: searchController.text.trim(),
                                      regionQuery: appliedFilters?.region,
                                      routeNumber: appliedFilters?.route,
                                      customerTypeQuery:
                                          appliedFilters?.customerType,
                                      locationQuery: appliedFilters?.location,
                                      customerNameQuery: null,
                                    );
                                  },
                                ),
                              ],
                            ),

                            // APPLIED FILTER PILLS
                            ReportAppliedFiltersWidget(
                              appliedFilters: appliedFilters,
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  // DATA TABLE
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Consumer<AdminProvider>(
                        builder: (context, adminPro, child) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: _buildDataTable(
                              headingsForCustomerConsumption,
                              convertEnquiryReportToRows(
                                  adminPro.filterNewEnquiryReportList),
                              context,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Consumer<AdminProvider>(
            builder: (context, va, child) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: va.isLoadingEnquiry
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(color: blue0DED),
                      )
                    : PaginationEnquiryWidget(
                        appliedFilters: appliedFilters,
                        searchQuery: searchController.text.trim(),
                      ),
              );
            },
          ),
        ],
      ),
    );
  }

  List<List<String>> convertEnquiryReportToRows(
    List<NewEnquiryReportModel> reports,
  ) {
    return reports.map((report) {
      return [
        report.serialNo?.toString() ?? '-',
        report.region,
        report.route,
        report.dateTime != null
            ? DateFormat('dd-MM-yyyy hh:mm a').format(report.dateTime!)
            : '-',
        report.staff,
        report.salesExecutive,
        report.customerType,
        report.customerName,
        report.customerId,
        report.phoneNumber,
        report.serviceDay.join(', '),
        report.dsrBottles.toString(),
        report.foc.toString(),
        report.mFoc.toString(),
        report.address,
        report.buildingName,
        report.buildingNumber,
        report.floor,
        report.roomNumber,
      ];
    }).toList();
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }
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
                headingTextStyle: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                dataTextStyle: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                ),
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
                ...columns.map((column) => DataColumn(
                      label: Text(
                        column,
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    )),
              ],
              rows: List.generate(
                rows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? clFFFFFF : whiteF7F7,
                  ),
                  cells: [
                    ...rows[index].map((cell) => DataCell(Text(
                          cell,
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                          ),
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
}

class PaginationEnquiryWidget extends StatelessWidget {
  final ReportFilterModel? appliedFilters;
  final String searchQuery;

  const PaginationEnquiryWidget({
    Key? key,
    this.appliedFilters,
    this.searchQuery = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.newEnquiryDocCount,
          pageSize: provider.newEnquiryPageSize,
          currentPageIndex: provider.newEnquiryCurrentPageIndex,
          isLoading: provider.isLoadingEnquiry,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchNewEnquiryReportAtPage(
              pageIndex,
              fromPetBottle: appliedFilters?.isPetBottleCustomer == true
                  ? "Yes"
                  : null,
              fromPetBottleFoc:
                  appliedFilters?.isPetBottleFoc == true ? "All" : null,
              staffType: appliedFilters?.staffType,
              foc: appliedFilters?.isFoc == true ? "FOC" : null,
              mFoc: appliedFilters?.isMfoc == true ? "MFOC" : null,
              salesExecutiveQuery: appliedFilters?.staff,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              queryText: searchQuery,
              regionQuery: appliedFilters?.region,
              routeNumber: appliedFilters?.route,
              customerTypeQuery: appliedFilters?.customerType,
              locationQuery: appliedFilters?.location,
              customerNameQuery: null,
            );
          },
          onPreviousPage: () {
            provider.fetchNewEnquiryReportAtPage(
              provider.newEnquiryCurrentPageIndex - 1,
              fromPetBottle: appliedFilters?.isPetBottleCustomer == true
                  ? "Yes"
                  : null,
              fromPetBottleFoc:
                  appliedFilters?.isPetBottleFoc == true ? "All" : null,
              staffType: appliedFilters?.staffType,
              foc: appliedFilters?.isFoc == true ? "FOC" : null,
              mFoc: appliedFilters?.isMfoc == true ? "MFOC" : null,
              salesExecutiveQuery: appliedFilters?.staff,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              queryText: searchQuery,
              regionQuery: appliedFilters?.region,
              routeNumber: appliedFilters?.route,
              customerTypeQuery: appliedFilters?.customerType,
              locationQuery: appliedFilters?.location,
              customerNameQuery: null,
            );
          },
          onNextPage: (callType) {
            provider.fetchNewEnquiryReportAtPage(
              provider.newEnquiryCurrentPageIndex + 1,
              fromPetBottle: appliedFilters?.isPetBottleCustomer == true
                  ? "Yes"
                  : null,
              fromPetBottleFoc:
                  appliedFilters?.isPetBottleFoc == true ? "All" : null,
              staffType: appliedFilters?.staffType,
              foc: appliedFilters?.isFoc == true ? "FOC" : null,
              mFoc: appliedFilters?.isMfoc == true ? "MFOC" : null,
              salesExecutiveQuery: appliedFilters?.staff,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              queryText: searchQuery,
              regionQuery: appliedFilters?.region,
              routeNumber: appliedFilters?.route,
              customerTypeQuery: appliedFilters?.customerType,
              locationQuery: appliedFilters?.location,
              customerNameQuery: null,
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
