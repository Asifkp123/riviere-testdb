import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/cancelled_dsr_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DsrCancelledReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const DsrCancelledReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<DsrCancelledReportScreen> createState() =>
      _DsrCancelledReportScreenState();
}

class _DsrCancelledReportScreenState extends State<DsrCancelledReportScreen> {
  ReportFilterModel? appliedFilters;

  int currentPage = 1;
  int rowsPerPage = 50;

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _realtimeSubscription;
  bool _isFirstSnapshot = true;

  @override
  void dispose() {
    _realtimeSubscription?.cancel();
    super.dispose();
  }

  static ReportFilterModel _getTodayDefaultFilter() {
    final now = DateTime.now();
    return ReportFilterModel(
      dateRange: DateTimeRange(
        start: DateTime(now.year, now.month, now.day),
        end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
      ),
    );
  }

  bool get isBranchManager =>
      widget.userRole == 'Branch Manager' ||
      (widget.branchRegion != null && widget.branchRegion!.isNotEmpty);

  String? get effectiveRegion {
    if (appliedFilters?.region != null && appliedFilters!.region!.isNotEmpty) {
      return appliedFilters!.region;
    }
    if (isBranchManager) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      return widget.branchRegion ??
          (adminPro.bmRegionNames.isNotEmpty
              ? adminPro.bmRegionNames.first
              : null);
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    appliedFilters = _getTodayDefaultFilter();
    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      appliedFilters =
          _getTodayDefaultFilter().copyWith(region: widget.branchRegion);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);

      if (isBranchManager) {
        final regions = await adminPro.loadBmAssignedRegions(
          branchRegion: widget.branchRegion,
          branchRegionId: widget.branchRegionId,
        );
        if (mounted) {
          if (appliedFilters?.region == null ||
              appliedFilters!.region!.isEmpty) {
            final defaultReg = widget.branchRegion ??
                (regions.isNotEmpty ? regions.first : null);
            if (defaultReg != null && defaultReg.isNotEmpty) {
              setState(() {
                appliedFilters =
                    (appliedFilters ?? _getTodayDefaultFilter())
                        .copyWith(region: defaultReg);
              });
            }
          }
        }
      }
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
      if (adminPro.routeDetailsList.isEmpty &&
          adminPro.adminViewRoutesList.isEmpty) {
        adminPro.getRouteDetails();
      }
      if (adminPro.phoneOrderStaffList.isEmpty) {
        adminPro.fetchStaffForPhoneOrderFilter();
      }
      adminPro.fetchCancelledDsrStaffNames();

      if (appliedFilters?.dateRange != null) {
        adminPro.fromCustomerReportDate = appliedFilters!.dateRange!.start;
        adminPro.toCustomerReportDate = appliedFilters!.dateRange!.end;
      }
      if (effectiveRegion != null) {
        adminPro.selectedRegionForCustomerReport = effectiveRegion!;
      }

      _fetchData(page: 0);
    });
  }

  void _fetchData({int page = 0}) {
    if (!mounted) return;
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    DateTime? fromDate =
        appliedFilters?.dateRange?.start ?? adminPro.fromCustomerReportDate;
    DateTime? toDate =
        appliedFilters?.dateRange?.end ?? adminPro.toCustomerReportDate;

    reportsPro.fetchInitialCancelledDsrReport(
      context: context,
      page: page,
      pageSize: rowsPerPage,
      queryText: reportsPro.cancelledDsrSearchQuery.text.trim(),
      regionQuery:
          effectiveRegion ?? adminPro.selectedRegionForCustomerReport,
      routeQuery: appliedFilters?.route ?? adminPro.selectedRouteNoForReport,
      customerTypeQuery: appliedFilters?.customerType ??
          adminPro.selectedCustomerTypeForReport,
      serviceDayQuery: appliedFilters?.serviceDay ??
          reportsPro.selectedServiceDayForCancelledDsr,
      fromDate: fromDate,
      toDate: toDate,
      staff: appliedFilters?.staff ?? adminPro.selectedValueforreport,
      staffType:
          appliedFilters?.staffType ?? adminPro.selectedStaffTypeReport,
      cancelType: appliedFilters?.cancelType,
    );

    _setupRealtimeListener();
  }

  void _setupRealtimeListener() {
    _realtimeSubscription?.cancel();
    _isFirstSnapshot = true;

    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);

    DateTime? fromDate =
        appliedFilters?.dateRange?.start ?? adminPro.fromCustomerReportDate;
    DateTime? toDate =
        appliedFilters?.dateRange?.end ?? adminPro.toCustomerReportDate;
    String? region =
        effectiveRegion ?? adminPro.selectedRegionForCustomerReport;
    String? route =
        appliedFilters?.route ?? adminPro.selectedRouteNoForReport;
    String? staff =
        appliedFilters?.staff ?? adminPro.selectedValueforreport;
    String? staffType =
        appliedFilters?.staffType ?? adminPro.selectedStaffTypeReport;
    String? cancelType = appliedFilters?.cancelType;

    Query<Map<String, dynamic>> query =
        FirebaseFirestore.instance.collection("CANCELLED_DSR");

    if (fromDate != null && toDate != null) {
      final start = DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
      final end = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
      query = query
          .where('CANCELLED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('CANCELLED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
    }

    if (region.trim().isNotEmpty &&
        region != "Region" &&
        region != "All") {
      query = query.where('REGION', isEqualTo: region.trim());
    }

    if (route.trim().isNotEmpty &&
        route != "Route" &&
        route != "All") {
      query = query.where('ROUTE', isEqualTo: route.trim());
    }

    if (staff.trim().isNotEmpty &&
        staff != "Select Staff" &&
        staff != "All") {
      query = query.where('CANCELLED_STAFF', isEqualTo: staff.trim());
    }

    if (staffType.trim().isNotEmpty &&
        staffType != "Staff Type" &&
        staffType != "All") {
      query = query.where('CANCELLED_STAFF_TYPE', isEqualTo: staffType.trim());
    }

    if (cancelType != null &&
        cancelType.trim().isNotEmpty &&
        cancelType != "All" &&
        cancelType != "Cancel Type") {
      final lower = cancelType.trim().toLowerCase();
      if (lower.contains("cancel")) {
        query = query.where('CANCELLED_TYPE', isEqualTo: 'Customer Cancelled');
      } else if (lower.contains("unavailable")) {
        query = query.where('CANCELLED_TYPE', isEqualTo: 'Customer Unavailable');
      } else {
        query = query.where('CANCELLED_REASON', isEqualTo: cancelType.trim());
      }
    }

    try {
      query = query.orderBy('CANCELLED_DATE', descending: true);
    } catch (_) {}

    _realtimeSubscription = query.snapshots().listen(
      (snapshot) {
        if (!mounted) return;

        if (_isFirstSnapshot) {
          _isFirstSnapshot = false;
          return;
        }

        final queryText = reportsPro.cancelledDsrSearchQuery.text.trim().toLowerCase();

        for (final change in snapshot.docChanges) {
          final data = change.doc.data();
          if (data == null) continue;
          final docId = change.doc.id;
          data['id'] = docId;
          final model = CancelledDsrReportModel.fromMap(data);

          final matchesQuery = queryText.isEmpty ||
              model.customerName.toLowerCase().contains(queryText) ||
              model.customerPhone.toLowerCase().contains(queryText) ||
              model.customerCode.toLowerCase().contains(queryText) ||
              model.customerId.toLowerCase().contains(queryText) ||
              model.location.toLowerCase().contains(queryText) ||
              model.buildingName.toLowerCase().contains(queryText) ||
              model.cancelledStaff.toLowerCase().contains(queryText) ||
              model.cancelledStaffType.toLowerCase().contains(queryText);

          if (change.type == DocumentChangeType.added) {
            final exists = reportsPro.filteredCancelledDsrReportList
                .any((e) => (e.customerId == model.customerId && e.cancelledDate == model.cancelledDate) || e.customerId == docId);
            if (!exists && matchesQuery) {
              reportsPro.filteredCancelledDsrReportList.insert(0, model);
              reportsPro.cancelledDsrReportList.insert(0, model);
              reportsPro.cancelledDsrReportDocCount += 1;
              reportsPro.assignCancelledDsrSerialNumbers(
                reportsPro.filteredCancelledDsrReportList,
                start: (reportsPro.cancelledDsrReportCurrentPageIndex *
                        reportsPro.cancelledDsrReportPageSize) +
                    1,
              );
            }
          } else if (change.type == DocumentChangeType.modified) {
            final index = reportsPro.filteredCancelledDsrReportList
                .indexWhere((e) => e.customerId == model.customerId || e.customerId == docId);
            if (index != -1) {
              if (matchesQuery) {
                reportsPro.filteredCancelledDsrReportList[index] = model;
              } else {
                reportsPro.filteredCancelledDsrReportList.removeAt(index);
              }
            }
          } else if (change.type == DocumentChangeType.removed) {
            reportsPro.filteredCancelledDsrReportList
                .removeWhere((e) => e.customerId == model.customerId || e.customerId == docId);
            reportsPro.cancelledDsrReportList
                .removeWhere((e) => e.customerId == model.customerId || e.customerId == docId);
            reportsPro.cancelledDsrReportDocCount =
                (reportsPro.cancelledDsrReportDocCount - 1).clamp(0, 1 << 31);
          }
        }
        setState(() {});
      },
      onError: (err) {
        debugPrint("⚠️ Cancelled DSR realtime listener warning: $err");
      },
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [20, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        _fetchData(page: 0);
      }
    });
  }

  Widget _buildPaginationRow(int currentPg, int totalPages) {
    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        setState(() {
          currentPage = page;
        });
        _fetchData(page: page - 1);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
    ReportsProvider reportsPro,
  ) async {
    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: isBranchManager
              ? (appliedFilters ??
                  (effectiveRegion != null
                      ? _getTodayDefaultFilter().copyWith(region: effectiveRegion)
                      : _getTodayDefaultFilter()))
              : appliedFilters,
          // Enabled filters for DSR Cancelled Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showServiceDay: true,
          showCustomerType: false,
          showStaffType: true,
          showStaff: true,
          showCancelType: true,
          // Disabled unused filters
          showProduct: false,
          showLocation: false,
          showBuildingDetails: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showFoc: false,
          showMfoc: false,
          showPetBottleCustomer: false,
          showPetBottleFoc: false,
          showConsumptionBottle: false,
          showDsrBottles: false,
          showPrice: false,
          showOthers: false,
          // Dynamic data options
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          routes: (effectiveRegion != null &&
                  effectiveRegion!.isNotEmpty &&
                  effectiveRegion != 'Region' &&
                  effectiveRegion != 'All')
              ? adminPro.getRoutesByRegion(context, effectiveRegion!)
              : [],
          onGetRoutesByRegion: (region) {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            if (reg.isEmpty || reg == 'Region' || reg == 'All') {
              return [];
            }
            return adminPro.getRoutesByRegion(context, reg);
          },
          serviceDays: const [
            'Saturday',
            'Sunday',
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
          ],
          staffTypes: const [
            'Salesman',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          onGetStaffsByRegionAndType: (region, staffType) {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            return adminPro.getStaffsByRegionAndType(reg, staffType);
          },
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            return adminPro.getStaffsByRegionAndType(reg, staffType,
                route: route);
          },
          staffs: adminPro.cancelledDsrStaffNames,
          cancelTypes: const [
            'Customer Cancelled',
            'Customer Cancel',
            'Customer Unavailable',
            'Financial Constraints',
            'Dissatisfied with delivery time',
            'Customer On Vacation',
            'Other Reason',
            'No Need Next Week',
            'Already delivered',
            'Call Is Not Answered',
            'Switch Off',
            'Gated Community',
            'Building With No Access',
            'Shift location',
            'Not Available',
            'Wrong Number',
            'Bottle Loss',
          ],
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
        currentPage = 1;
      });

      if (result.dateRange != null) {
        adminPro.fromCustomerReportDate = result.dateRange!.start;
        adminPro.toCustomerReportDate = result.dateRange!.end;
      } else {
        adminPro.fromCustomerReportDate = null;
        adminPro.toCustomerReportDate = null;
      }
      adminPro.selectedRegionForCustomerReport =
          result.region ?? (effectiveRegion ?? 'Region');
      adminPro.setSelectedRouteForCustomerReport(result.route ?? 'Route');
      reportsPro.setSelectedServiceDayForCancelledDsr(
          result.serviceDay ?? 'Service Day');
      adminPro.setSelecteedCustomerTypeForCustomerReport(
          result.customerType ?? 'Customer Type');
      adminPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminPro.updateSelectedValue(result.staff ?? '');

      if (!context.mounted) return;
      _fetchData(page: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final reportsPro = Provider.of<ReportsProvider>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    final totalPages = reportsPro.cancelledDsrReportTotalPages > 0
        ? reportsPro.cancelledDsrReportTotalPages
        : 1;
    final currentPg =
        (reportsPro.cancelledDsrReportCurrentPageIndex + 1).clamp(1, totalPages);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                            ),
                          ),
                        ),
                      )
                    : const SizedBox(),
                const SizedBox(width: 16),
                Text_Widget(
                  text: "DSR Cancelled Report",
                  fontSize: 18,
                  fontweight: wt500,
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
                      controller: reportsPro.cancelledDsrSearchQuery,
                      width: 235,
                      onChanged: (value) {},
                    ),
                    const SizedBox(width: 10),
                    ReportFilterButton(
                      onTap: () =>
                          _openFilterDialog(context, adminPro, reportsPro),
                      hasActiveFilters: isBranchManager
                          ? (appliedFilters != null &&
                              ((appliedFilters!.region != null &&
                                      appliedFilters!.region !=
                                          (widget.branchRegion ??
                                              (adminPro.bmRegionNames.isNotEmpty
                                                  ? adminPro.bmRegionNames.first
                                                  : null))) ||
                                  appliedFilters!.dateRange != null ||
                                  appliedFilters!.route != null ||
                                  appliedFilters!.serviceDay != null ||
                                  appliedFilters!.staffType != null ||
                                  appliedFilters!.staff != null ||
                                  appliedFilters!.cancelType != null))
                          : (appliedFilters != null &&
                              appliedFilters!.hasAnyFilter),
                    ),
                    const SizedBox(width: 10),
                    ReportSearchButton(
                      onTap: () {
                        setState(() {
                          currentPage = 1;
                        });
                        _fetchData(page: 0);
                      },
                    ),
                    const Spacer(),
                    RefreshButton(
                      onTap: () {
                        final defaultRegion = isBranchManager
                            ? (widget.branchRegion ??
                                (adminPro.bmRegionNames.isNotEmpty
                                    ? adminPro.bmRegionNames.first
                                    : null))
                            : null;
                        setState(() {
                          appliedFilters = defaultRegion != null
                              ? _getTodayDefaultFilter()
                                  .copyWith(region: defaultRegion)
                              : _getTodayDefaultFilter();
                          currentPage = 1;
                        });
                        reportsPro.cancelledDsrSearchQuery.clear();
                        adminPro.selectedRegionForCustomerReport =
                            defaultRegion ?? "Region";
                        adminPro.setSelectedRouteForCustomerReport("Route");
                        adminPro.selectedCustomerTypeForReport =
                            "Customer Type";
                        adminPro.setSelectedStaffTypeReport("Staff Type");
                        adminPro.updateSelectedValue("");
                        reportsPro.setSelectedServiceDayForCancelledDsr(
                            "Service Day");
                        if (appliedFilters?.dateRange != null) {
                          adminPro.fromCustomerReportDate =
                              appliedFilters!.dateRange!.start;
                          adminPro.toCustomerReportDate =
                              appliedFilters!.dateRange!.end;
                        }
                        _fetchData(page: 0);
                      },
                    ),
                    const SizedBox(width: 10),
                    ExcelDownloadButton(
                      isLoading: reportsPro.isDownloadingCancelledDsrExcel,
                      onTap: () {
                        reportsPro.exportAllCancelledDsrExcelApi(
                          context: context,
                          queryText: reportsPro
                              .cancelledDsrSearchQuery.text
                              .trim(),
                          regionQuery: effectiveRegion ??
                              adminPro.selectedRegionForCustomerReport,
                          routeQuery: appliedFilters?.route ??
                              adminPro.selectedRouteNoForReport,
                          customerTypeQuery: appliedFilters?.customerType ??
                              adminPro.selectedCustomerTypeForReport,
                          serviceDayQuery: appliedFilters?.serviceDay ??
                              reportsPro.selectedServiceDayForCancelledDsr,
                          fromDate: appliedFilters?.dateRange?.start ??
                              adminPro.fromCustomerReportDate,
                          toDate: appliedFilters?.dateRange?.end ??
                              adminPro.toCustomerReportDate,
                          staff: appliedFilters?.staff ??
                              adminPro.selectedValueforreport,
                          staffType: appliedFilters?.staffType ??
                              adminPro.selectedStaffTypeReport,
                          cancelType: appliedFilters?.cancelType,
                        );
                      },
                    ),
                  ],
                ),
                ReportAppliedFiltersWidget(
                  appliedFilters: appliedFilters,
                ),
              ],
            ),
          ),

          // Data Table View
          Expanded(
            child: Container(
              color: clFFFFFF,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DsrCancelledReportTable(reportsPro: reportsPro),
            ),
          ),

          // Pagination Row
          reportsPro.filteredCancelledDsrReportList.isNotEmpty
              ? Container(
                  width: width,
                  color: clFFFFFF,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
                    child: Center(
                      child: _buildPaginationRow(currentPg, totalPages),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}

class DsrCancelledReportTable extends StatelessWidget {
  final ReportsProvider reportsPro;
  const DsrCancelledReportTable({super.key, required this.reportsPro});

  @override
  Widget build(BuildContext context) {
    final DateFormat fmt = DateFormat('dd/MM/yyyy hh:mm a');

    if (reportsPro.isLoadingCancelledDsrReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (reportsPro.filteredCancelledDsrReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL',
      'Cancelled Date',
      'Region',
      'Route',
      'Customer ID',
      'Customer Name',
      'Customer Phone',
      'Location',
      'Building Name',
      'Building Number',
      'Room',
      'Service Day',
      'Cancelled Type',
      'Cancelled Reason',
      'Cancelled Staff',
      'Staff Type',
      'Follow Up Staff',
      'Follow Up Remark'
    ];

    final List<double> colWidths = [
      60, // SL
      180, // Cancelled Date
      160, // Region
      100, // Route
      140, // Customer Code
      180, // Customer Name
      120, // Customer Phone
      150, // Location
      150, // Building Name
      130, // Building Number
      80, // Room
      150, // Service Day
      160, // Cancelled Type
      220, // Cancelled Reason
      150, // Cancelled Staff
      140, // Staff Type
      150, // Follow Up Staff
      220, // Follow Up Remark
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right:
                              const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(
                                  color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: reportsPro.filteredCancelledDsrReportList.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final req =
                        reportsPro.filteredCancelledDsrReportList[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                    final List<String> cellValues = [
                      '${(reportsPro.cancelledDsrReportCurrentPageIndex * reportsPro.cancelledDsrReportPageSize) + index + 1}',
                      fmt.format(req.cancelledDate.toLocal()),
                      req.region,
                      req.route,
                      (req.customerCode.trim().isNotEmpty && req.customerCode != '-')
                          ? req.customerCode
                          : req.customerId,
                      req.customerName,
                      req.customerPhone,
                      req.location,
                      req.buildingName,
                      req.buildingNumber,
                      req.room,
                      req.serviceDay.join(', '),
                      req.cancelledType,
                      req.cancelledReason,
                      req.cancelledStaff,
                      req.cancelledStaffType,
                      req.followUpStaff,
                      req.followUpRemark,
                    ];

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(cellValues.length, (colIndex) {
                          return Container(
                            width: colWidths[colIndex] + 20,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                right: const BorderSide(
                                    color: Colors.white, width: 1.5),
                                left: colIndex == 0
                                    ? const BorderSide(
                                        color: Colors.white, width: 1.5)
                                    : BorderSide.none,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              cellValues[colIndex],
                              style: _cellStyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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

  static const TextStyle _headerStyle = TextStyle(
    color: black1111,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle _cellStyle = TextStyle(
    color: Color(0xFF545454),
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}
