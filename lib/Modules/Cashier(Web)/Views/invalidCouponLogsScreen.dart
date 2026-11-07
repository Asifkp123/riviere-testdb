import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/models/invalid_coupon_log_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class InvalidCouponLogsScreen extends StatefulWidget {
  final String? initialRegionName;
  final String? initialRegionId;

  const InvalidCouponLogsScreen({
    Key? key,
    this.initialRegionName,
    this.initialRegionId,
  }) : super(key: key);

  @override
  State<InvalidCouponLogsScreen> createState() => _InvalidCouponLogsScreenState();
}

class _InvalidCouponLogsScreenState extends State<InvalidCouponLogsScreen> {
  ReportFilterModel? appliedFilters;

  final List<String> headingsForInvalidCouponLogs = const [
    'Sl',
    'Date & Time',
    'Scanned Barcode',
    'Reason',
    'Staff Name',
    'Staff Role',
    'Route',
    'Region',
    'Book Number',
    'Coupon Name',
    'Customer',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      // Start without a fixed region filter - fetch all logs initially, only filter when added
      adminPro.selectedInvalidCouponRegion = null;
      adminPro.selectedInvalidCouponRoute = null;
      adminPro.selectedInvalidCouponRole = null;
      adminPro.invalidCouponStartDate = null;
      adminPro.invalidCouponEndDate = null;
      adminPro.searchInvalidCouponController.clear();
      appliedFilters = null;
      adminPro.fetchInitialInvalidCouponLogs();
    });
  }

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
  ) async {
    final initialReg = appliedFilters?.region ?? widget.initialRegionName;

    final Set<String> regionsSet = {'All'};
    if (widget.initialRegionName != null && widget.initialRegionName!.isNotEmpty) {
      regionsSet.add(widget.initialRegionName!);
    }
    for (var r in adminPro.regionListForRepost) {
      if (r != 'Region' && r.trim().isNotEmpty) {
        regionsSet.add(r.trim());
      }
    }
    for (var r in adminPro.allRegionsList) {
      if (r.regionName.trim().isNotEmpty) {
        regionsSet.add(r.regionName.trim());
      }
    }
    final availableRegions = regionsSet.toList();

    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: appliedFilters,
          showDate: true,
          showRegion: true,
          showRoute: true,
          showStaffType: true,
          staffTypeHeading: 'Staff Role',
          staffTypes: const [
            'SALESMAN',
            'SALES EXECUTIVE',
            'DRIVER',
            'CASHIER',
          ],
          regions: availableRegions,
          routes: adminPro.getRoutesByRegion(context, initialReg ?? 'Region'),
          onGetRoutesByRegion: (region) {
            return adminPro.getRoutesByRegion(
              context,
              region ?? initialReg ?? 'Region',
            );
          },
          // Only show Date, Region, Route, and Staff Role - hide all others
          showServiceDay: false,
          showStaff: false,
          showProduct: false,
          showCustomerType: false,
          showCustomerCategory: false,
          showCustomerName: false,
          showBuildingDetails: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showReactiveDate: false,
          showInactiveDate: false,
          showOthers: false,
          showOneTimeCustomer: false,
          showFoc: false,
          showMfoc: false,
          showConsumptionBottle: false,
          showDsrBottles: false,
          showPrice: false,
          showPetBottleCustomer: false,
          showPetBottleFoc: false,
          showLocation: false,
          showShiftedRoute: false,
          showShiftedRegion: false,
          showAddedByStaff: false,
          showAddedByStaffType: false,
          showComplaintType: false,
          showServiceStatus: false,
          showCoolerCategory: false,
          showStandbyStatus: false,
          showStatus: false,
          showCancelType: false,
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      final reg = appliedFilters?.region;
      adminPro.selectedInvalidCouponRegion = (reg == null || reg == 'All' || reg == 'Region') ? null : reg;

      final rt = appliedFilters?.route;
      adminPro.selectedInvalidCouponRoute = (rt == null || rt == 'All' || rt == 'Route') ? null : rt;

      final role = appliedFilters?.staffType;
      adminPro.selectedInvalidCouponRole = (role == null || role == 'All' || role == 'Staff Role') ? null : role;

      if (appliedFilters?.dateRange != null) {
        adminPro.setInvalidCouponDateRange(
          appliedFilters!.dateRange!.start,
          appliedFilters!.dateRange!.end,
        );
      } else {
        adminPro.invalidCouponStartDate = null;
        adminPro.invalidCouponEndDate = null;
        adminPro.fetchInitialInvalidCouponLogs();
      }
    }
  }

  Widget _buildDataTable(
    List<String> columns,
    List<InvalidCouponLogModel> rows,
    BuildContext context,
  ) {
    final adminPro = Provider.of<AdminProvider>(context);

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );

    if (adminPro.isLoadingInvalidCouponLogs) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (rows.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: Text(
            'No invalid coupon scan logs found',
            style: TextStyle(
              fontSize: 15,
              color: grey8080,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'Sl') {
        colWidths.add(50);
      } else if (col == 'Date & Time') {
        colWidths.add(170);
      } else if (col == 'Scanned Barcode') {
        colWidths.add(150);
      } else if (col == 'Reason') {
        colWidths.add(280);
      } else if (col == 'Staff Name') {
        colWidths.add(160);
      } else if (col == 'Staff Role') {
        colWidths.add(110);
      } else if (col == 'Route') {
        colWidths.add(90);
      } else if (col == 'Region') {
        colWidths.add(130);
      } else if (col == 'Book Number') {
        colWidths.add(120);
      } else if (col == 'Coupon Name') {
        colWidths.add(140);
      } else if (col == 'Customer') {
        colWidths.add(160);
      } else {
        colWidths.add(130);
      }
    }

    double totalWidth = colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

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
              // Header Row
              Container(
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(columns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right: const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Rows
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, index) {
                    final model = rows[index];
                    final rowColor = index.isEven ? clFFFFFF : whiteF5F5;

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: const Border(
                            bottom: BorderSide(color: Colors.white, width: 1.5),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // 0: Sl
                            _buildCellContainer(
                              colWidths[0] + 20,
                              0,
                              SelectableText(
                                '${model.slNo ?? (index + 1)}',
                                style: tableTextStyle,
                              ),
                            ),

                            // 1: Date & Time
                            _buildCellContainer(
                              colWidths[1] + 20,
                              1,
                              SelectableText(
                                model.dateFormatted.isNotEmpty
                                    ? model.dateFormatted
                                    : (model.createdAt != null
                                        ? DateFormat('dd-MM-yyyy hh:mm a').format(model.createdAt!.toUtc().add(const Duration(hours: 4)))
                                        : model.date),
                                style: tableTextStyle,
                              ),
                            ),

                            // 2: Scanned Barcode
                            _buildCellContainer(
                              colWidths[2] + 20,
                              2,
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: SelectableText(
                                  model.scannedBarcode,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ),

                            // 3: Reason
                            _buildCellContainer(
                              colWidths[3] + 20,
                              3,
                              SelectableText(
                                _cleanReason(model.reason),
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFFD32F2F),
                                ),
                              ),
                            ),

                            // 4: Staff Name
                            _buildCellContainer(
                              colWidths[4] + 20,
                              4,
                              SelectableText(
                                model.staffName.isNotEmpty
                                    ? model.staffName
                                    : (model.whoScanned.isNotEmpty ? model.whoScanned : '-'),
                                style: tableTextStyle,
                              ),
                            ),

                            // 5: Role
                            _buildCellContainer(
                              colWidths[5] + 20,
                              5,
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(6),
                                  ),
                                child: Text(
                                  (model.staffRole.isNotEmpty ? model.staffRole : 'SALESMAN').toUpperCase() == 'SALES'
                                      ? 'SALESMAN'
                                      : (model.staffRole.isNotEmpty ? model.staffRole : 'SALESMAN'),
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ),

                            // 6: Route
                            _buildCellContainer(
                              colWidths[6] + 20,
                              6,
                              SelectableText(
                                model.route.isNotEmpty ? model.route : '-',
                                style: tableTextStyle,
                              ),
                            ),

                            // 7: Region
                            _buildCellContainer(
                              colWidths[7] + 20,
                              7,
                              SelectableText(
                                model.region.isNotEmpty ? model.region : '-',
                                style: tableTextStyle,
                              ),
                            ),

                            // 8: Book Number
                            _buildCellContainer(
                              colWidths[8] + 20,
                              8,
                              SelectableText(
                                model.bookNumber > 0
                                    ? '${model.bookNumber}'
                                    : (model.bookId.isNotEmpty ? model.bookId : '-'),
                                style: tableTextStyle,
                              ),
                            ),

                            // 9: Coupon Name
                            _buildCellContainer(
                              colWidths[9] + 20,
                              9,
                              SelectableText(
                                model.couponName.isNotEmpty ? model.couponName : '-',
                                style: tableTextStyle,
                              ),
                            ),

                            // 10: Customer
                            _buildCellContainer(
                              colWidths[10] + 20,
                              10,
                              SelectableText(
                                model.customerName.isNotEmpty ? model.customerName : '-',
                                style: tableTextStyle,
                              ),
                            ),
                          ],
                        ),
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

  String _cleanReason(String raw) {
    final lower = raw.toLowerCase();
    if (lower.contains('already redeemed')) {
      return 'Leaf already redeemed';
    }
    if (lower.contains('does not belong') || lower.contains('not found')) {
      return 'Coupon leaf not found in system';
    }
    if (lower.contains('not been sold') || lower.contains('not sold')) {
      return 'Coupon book not sold to customer';
    }
    if (lower.contains('already scanned')) {
      return 'Already scanned for this order';
    }
    return raw;
  }

  Widget _buildCellContainer(double width, int index, Widget child) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          right: const BorderSide(color: Colors.white, width: 1.5),
          left: index == 0
              ? const BorderSide(color: Colors.white, width: 1.5)
              : BorderSide.none,
        ),
      ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer<AdminProvider>(
        builder: (context, adminPro, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Bar
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: whiteF4F5,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.arrow_back, color: black1111, size: 20),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text_Widget(
                      text: "Invalid Coupon Logs",
                      fontSize: 18,
                      fontweight: wt500,
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFEBEE),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFFFCDD2)),
                      ),
                      child: Text(
                        "${adminPro.invalidCouponLogsTotalCount} Attempts",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFD32F2F),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Search & Filter Box
              Container(
                color: clFFFFFF,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomSearchFieldForReports(
                          controller: adminPro.searchInvalidCouponController,
                          hintText: 'Search barcode, staff, customer, reason',
                          width: 280,
                          onChanged: (value) {},
                          onSubmitted: (value) => adminPro.onInvalidCouponSearch(value),
                        ),
                        const SizedBox(width: 10),
                        ReportFilterButton(
                          onTap: () => _openFilterDialog(context, adminPro),
                          hasActiveFilters: appliedFilters != null && appliedFilters!.hasAnyFilter,
                        ),
                        const SizedBox(width: 10),
                        ReportSearchButton(
                          onTap: () => adminPro.onInvalidCouponSearch(adminPro.searchInvalidCouponController.text),
                        ),
                        const Spacer(),
                        RefreshButton(
                          onTap: () async {
                            appliedFilters = null;
                            adminPro.clearInvalidCouponFilters();
                            setState(() {});
                          },
                        ),
                        const SizedBox(width: 10),
                        ExcelDownloadButton(
                          isLoading: adminPro.isDownloadingInvalidCouponLogs,
                          onTap: () async {
                            await adminPro.downloadInvalidCouponLogsExcel();
                          },
                        ),
                      ],
                    ),
                    ReportAppliedFiltersWidget(
                      appliedFilters: appliedFilters,
                      staffLabel: 'Staff Name',
                      staffTypeLabel: 'Staff Role',
                    ),
                  ],
                ),
              ),

              // Data Table
              Expanded(
                child: Container(
                  color: clFFFFFF,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildDataTable(
                    headingsForInvalidCouponLogs,
                    adminPro.invalidCouponLogsList,
                    context,
                  ),
                ),
              ),

              // Pagination Footer
              Padding(
                padding: const EdgeInsets.all(16),
                child: adminPro.isLoadingInvalidCouponLogs
                    ? const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(color: blue0DED),
                        ),
                      )
                    : Center(
                        child: FirestorePaginationWidget(
                          totalDocCount: adminPro.invalidCouponLogsTotalCount,
                          pageSize: adminPro.invalidCouponLogsPageSize,
                          currentPageIndex: adminPro.invalidCouponLogsCurrentPage,
                          isLoading: adminPro.isLoadingInvalidCouponLogs,
                          callType: '',
                          onPageSelected: (pageIndex, callType) {
                            adminPro.fetchInvalidCouponLogsPage(pageIndex);
                          },
                          onPreviousPage: () {
                            adminPro.fetchInvalidCouponLogsPage(adminPro.invalidCouponLogsCurrentPage - 1);
                          },
                          onNextPage: (callType) {
                            adminPro.fetchInvalidCouponLogsPage(adminPro.invalidCouponLogsCurrentPage + 1);
                          },
                          selectedColor: const Color(0xFF3F9DFF),
                          unselectedColor: Colors.white,
                          borderColor: const Color(0xFF9B9B9B),
                          textColor: const Color(0xFF111111),
                          selectedTextColor: Colors.white,
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
