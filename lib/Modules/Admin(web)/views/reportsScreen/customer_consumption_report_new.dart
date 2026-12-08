import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/modals.dart';

class ReportFileScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const ReportFileScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<ReportFileScreen> createState() => _ReportFileScreenState();
}

class _ReportFileScreenState extends State<ReportFileScreen> {
  final TextEditingController searchController = TextEditingController();

  ReportFilterModel? appliedFilters;
  bool isIndividualMode = false;
  bool isProductReportMode = false;

  int currentPage = 1;
  int rowsPerPage = 50;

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
          (adminPro.bmRegionNames.isNotEmpty ? adminPro.bmRegionNames.first : null);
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
      appliedFilters = appliedFilters?.copyWith(region: widget.branchRegion) ??
          ReportFilterModel(region: widget.branchRegion);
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
                appliedFilters = (appliedFilters ?? _getTodayDefaultFilter())
                    .copyWith(region: defaultReg);
              });
            }
          }
        }
      }
      _fetchData(page: 0);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _fetchData({int page = 0}) {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;
    DateTime? createdStartDate = appliedFilters?.createdDateRange?.start;
    DateTime? createdEndDate = appliedFilters?.createdDateRange?.end;
    DateTime? purchaseStartDate = appliedFilters?.purchaseDateRange?.start;
    DateTime? purchaseEndDate = appliedFilters?.purchaseDateRange?.end;

    adminPro.fetchCustomerConsumptionFromBigQuery(
      page: page,
      pageSize: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerCategoryQuery: appliedFilters?.customerCategory,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDay: appliedFilters?.serviceDay,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      addedByStaffType: appliedFilters?.addedByStaffType,
      addedByStaff: appliedFilters?.addedByStaff,
      productCategory: appliedFilters?.product,
      location: appliedFilters?.location,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
      consumptionBottle: appliedFilters?.consumptionBottle,
      dsrBottles: appliedFilters?.dsrBottles,
      price: appliedFilters?.price,
      fromPetBottle: appliedFilters?.customerType == 'Pet Bottle Customer' ||
          (appliedFilters?.isPetBottleCustomer ?? false) ? "Yes" : null,
      fromPetBottleFoc:
          (appliedFilters?.isPetBottleFoc ?? false) ? "Yes" : null,
      petBottleFocQty: appliedFilters?.petBottleFocQty,
      foc: (appliedFilters?.isFoc ?? false)
          ? (appliedFilters?.focQty?.isNotEmpty == true
              ? appliedFilters!.focQty
              : "FOC")
          : null,
      focQty: appliedFilters?.focQty,
      mFoc: (appliedFilters?.isMfoc ?? false)
          ? (appliedFilters?.mfocQty?.isNotEmpty == true
              ? appliedFilters!.mfocQty
              : "MFOC")
          : null,
      mFocQty: appliedFilters?.mfocQty,
      fromDate: fromDate,
      toDate: toDate,
      createdStartDate: createdStartDate,
      createdEndDate: createdEndDate,
      purchaseStartDate: purchaseStartDate,
      purchaseEndDate: purchaseEndDate,
      isIndividual: isIndividualMode,
      exactMatch: isIndividualMode,
    );
  }

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.regionListForRepost.length <= 1) {
      await adminPro.fetchRegionsFromFirestore();
    }
    if (!mounted) return;

    final staffNames = {
      ...adminPro.salesManNames.where((n) => n != 'Salesman' && n != 'All'),
      ...adminPro.salesExecutiveNames
          .where((n) => n != 'Sales Executive' && n != 'All'),
      ...adminPro.phoneOrderStaffList.map((e) => e.staffName.trim()),
      ...adminPro.filterCustomerConsumptionReportList
          .map((e) => e.addedByName.trim()),
    }.where((name) => name.isNotEmpty).toList()
      ..sort();

    final addedByStaffNames = {
      ...adminPro.salesManNames.where((n) => n != 'Salesman' && n != 'All'),
      ...adminPro.salesExecutiveNames
          .where((n) => n != 'Sales Executive' && n != 'All'),
      ...adminPro.phoneOrderStaffList.map((e) => e.staffName.trim()),
      ...adminPro.filterCustomerConsumptionReportList
          .map((e) => e.referralByName.trim()),
      ...adminPro.filterCustomerConsumptionReportList
          .map((e) => e.addedByName.trim()),
    }.where((name) => name.isNotEmpty).toList()
      ..sort();

    final bldgNames = adminPro.filterCustomerConsumptionReportList
        .map((e) => e.buildingName.trim())
        .where((name) => name.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final bldgNumbers = adminPro.filterCustomerConsumptionReportList
        .map((e) => e.buildingNumber.trim())
        .where((no) => no.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final ReportFilterModel? result = await showDialog<ReportFilterModel>(
      context: context,
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: isBranchManager
              ? (appliedFilters ??
                  (effectiveRegion != null
                      ? ReportFilterModel(region: effectiveRegion)
                      : null))
              : appliedFilters,
          showRegion: true,
          showCustomerCategory: true,
          showCustomerType: true,
          showLocation: true,
          showCreatedDate: true,
          showPurchaseDate: false,
          showPetBottleCustomer: false,
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          onLoadRoutesByRegion: (region) {
            return adminPro.fetchRoutesByRegionFromFirestore(
                region ?? (appliedFilters?.region ?? effectiveRegion));
          },
          onLoadProducts: () => adminPro.loadExistingCustomersProducts(),
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              staffType,
              route: route,
            );
          },
          onGetStaffsByRegionAndType: (region, staffType) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              staffType,
            );
          },
          onGetAddedByStaffsByRegionRouteAndType: (region, route, type) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              type,
              route: route,
            );
          },
          onGetAddedByStaffsByRegionAndType: (region, type) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              type,
            );
          },
          onGetLocationsByRegionAndRoute: (region, route) {
            return adminPro.getLocationsByRegionAndRoute(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              route,
            );
          },
          onGetBuildingNamesByRegionAndRoute: (region, route) {
            return adminPro.getBuildingNamesByRegionAndRoute(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              route,
            );
          },
          onGetBuildingNumbersByRegionAndRoute: (region, route) {
            return adminPro.getBuildingNumbersByRegionAndRoute(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              route,
            );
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
          customerCategories: const [
            'Residence Customer',
            'Corporate Customer',
            'Camp Customer',
            'Watchman',
            'Shop',
          ],
          customerTypes: const [
            'Credit Customer',
            'One - time Customer',
            'Pet Bottle Customer',
          ],
          staffTypes: const [
            'SALES MAN',
            'SALES EXECUTIVE',
            'DRIVER',
            'CUSTOMER CARE',
          ],
          staffs: staffNames,
          showAddedByStaffType: true,
          showAddedByStaff: true,
          addedByStaffTypes: const [
            'SALES MAN',
            'SALES EXECUTIVE',
            'DRIVER',
            'CUSTOMER CARE',
          ],
          addedByStaffs: addedByStaffNames,
          buildingNames: bldgNames,
          buildingNumbers: bldgNumbers,
          products: adminPro.existingCustomersProductList,
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result;
        currentPage = 1;
      });
      _fetchData(page: 0);
    }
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

  void _exportExcel() {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;
    DateTime? createdStartDate = appliedFilters?.createdDateRange?.start;
    DateTime? createdEndDate = appliedFilters?.createdDateRange?.end;
    DateTime? purchaseStartDate = appliedFilters?.purchaseDateRange?.start;
    DateTime? purchaseEndDate = appliedFilters?.purchaseDateRange?.end;

    adminPro.downloadCustomerConsumptionReportBigQueryAsExcel(
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerCategoryQuery: appliedFilters?.customerCategory,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDay: appliedFilters?.serviceDay,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      addedByStaffType: appliedFilters?.addedByStaffType,
      addedByStaff: appliedFilters?.addedByStaff,
      productCategory: appliedFilters?.product,
      location: appliedFilters?.location,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
      consumptionBottle: appliedFilters?.consumptionBottle,
      dsrBottles: appliedFilters?.dsrBottles,
      price: appliedFilters?.price,
      fromPetBottle: appliedFilters?.customerType == 'Pet Bottle Customer' ||
          (appliedFilters?.isPetBottleCustomer ?? false) ? "Yes" : null,
      fromPetBottleFoc:
          (appliedFilters?.isPetBottleFoc ?? false) ? "Yes" : null,
      petBottleFocQty: appliedFilters?.petBottleFocQty,
      foc: (appliedFilters?.isFoc ?? false)
          ? (appliedFilters?.focQty?.isNotEmpty == true
              ? appliedFilters!.focQty
              : "FOC")
          : null,
      focQty: appliedFilters?.focQty,
      mFoc: (appliedFilters?.isMfoc ?? false)
          ? (appliedFilters?.mfocQty?.isNotEmpty == true
              ? appliedFilters!.mfocQty
              : "MFOC")
          : null,
      mFocQty: appliedFilters?.mfocQty,
      fromDate: fromDate,
      toDate: toDate,
      createdStartDate: createdStartDate,
      createdEndDate: createdEndDate,
      purchaseStartDate: purchaseStartDate,
      purchaseEndDate: purchaseEndDate,
      isIndividual: isIndividualMode,
      exactMatch: isIndividualMode,
      isProductReport: isProductReportMode,
    );
    if (adminPro.exportErrorMessage != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Export failed: ${adminPro.exportErrorMessage}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    final totalPages = adminPro.customerConsumptionReportTotalPages > 0
        ? adminPro.customerConsumptionReportTotalPages
        : 1;
    final currentPg = (adminPro.customerConsumptionReportCurrentPageIndex + 1)
        .clamp(1, totalPages);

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
                    title: 'Customer Consumption Report',
                    isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                    onToggleSidebar: () {
                      sidebarProvider.toggleReportSidebarVisibility();
                    },
                  ),

                  // MAIN REPORT CONTENT
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // SEARCH + FILTER + ACTION BUTTONS
                          Row(
                            children: [
                              CustomSearchFieldForReports(
                                controller: searchController,
                                width: 235,
                                hintText: isIndividualMode
                                    ? 'Search Customer ID, Name...'
                                    : 'Search here...',
                                onChanged: (value) {
                                  if (value.isEmpty) {
                                    setState(() {
                                      currentPage = 1;
                                    });
                                    _fetchData(page: 0);
                                  }
                                },
                              ),
                              const SizedBox(width: 10),
                              ReportFilterButton(
                                onTap: _openFilterDialog,
                                hasActiveFilters: isBranchManager
                                    ? (appliedFilters != null &&
                                        ((appliedFilters!.region != null &&
                                                appliedFilters!.region !=
                                                    (widget.branchRegion ??
                                                        (adminPro.bmRegionNames.isNotEmpty
                                                            ? adminPro.bmRegionNames.first
                                                            : null))) ||
                                            appliedFilters!.route != null ||
                                            appliedFilters!.serviceDay !=
                                                null ||
                                            appliedFilters!.location != null ||
                                            appliedFilters!.staff != null ||
                                            appliedFilters!.product != null ||
                                            appliedFilters!.customerCategory !=
                                                null ||
                                            appliedFilters!.customerType !=
                                                null ||
                                            appliedFilters!.staffType != null ||
                                            appliedFilters!.addedByStaffType !=
                                                null ||
                                            appliedFilters!.addedByStaff !=
                                                null ||
                                            appliedFilters!.buildingName !=
                                                null ||
                                            appliedFilters!.buildingNumber !=
                                                null ||
                                            (appliedFilters!.dateRange != null &&
                                                (appliedFilters!.dateRange!.start !=
                                                        _getTodayDefaultFilter().dateRange!.start ||
                                                    appliedFilters!.dateRange!.end !=
                                                        _getTodayDefaultFilter().dateRange!.end)) ||
                                            appliedFilters!.isFoc ||
                                            appliedFilters!.isMfoc ||
                                            appliedFilters!
                                                .isPetBottleCustomer ||
                                            appliedFilters!.isPetBottleFoc ||
                                            appliedFilters!.consumptionBottle !=
                                                null ||
                                            appliedFilters!.dsrBottles !=
                                                null ||
                                            appliedFilters!.price != null))
                                    : appliedFilters != null,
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
                              const SizedBox(width: 10),
                              // INDIVIDUAL TOGGLE BUTTON
                              InkWell(
                                borderRadius: BorderRadius.circular(18),
                                onTap: () {
                                  setState(() {
                                    isIndividualMode = !isIndividualMode;
                                    if (isIndividualMode) {
                                      isProductReportMode = false;
                                    }
                                    currentPage = 1;
                                    if (isIndividualMode) {
                                      appliedFilters = null;
                                    } else {
                                      appliedFilters = _getTodayDefaultFilter();
                                      final defaultRegion = isBranchManager
                                          ? (widget.branchRegion ??
                                              (adminPro.bmRegionNames.isNotEmpty
                                                  ? adminPro.bmRegionNames.first
                                                  : null))
                                          : null;
                                      if (defaultRegion != null) {
                                        appliedFilters = appliedFilters?.copyWith(
                                            region: defaultRegion);
                                      }
                                    }
                                  });
                                  _fetchData(page: 0);
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: 36,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  decoration: BoxDecoration(
                                    color: isIndividualMode
                                        ? const Color(0xFF3150A8)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: isIndividualMode
                                          ? const Color(0xFF3150A8)
                                          : const Color(0xFF3150A8),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        isIndividualMode
                                            ? Icons.person
                                            : Icons.person_outline,
                                        size: 16,
                                        color: isIndividualMode
                                            ? Colors.white
                                            : const Color(0xFF3150A8),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Individual',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: isIndividualMode
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                          color: isIndividualMode
                                              ? Colors.white
                                              : const Color(0xFF3150A8),
                                        ),
                                      ),
                                      ],
                                    ),
                                  ),
                                ),
                              const SizedBox(width: 10),
                              // PRODUCT REPORT TOGGLE BUTTON
                              InkWell(
                                borderRadius: BorderRadius.circular(18),
                                onTap: () {
                                  final wasIndividual = isIndividualMode;
                                  setState(() {
                                    isProductReportMode = !isProductReportMode;
                                    if (isProductReportMode &&
                                        isIndividualMode) {
                                      isIndividualMode = false;
                                      appliedFilters = _getTodayDefaultFilter();
                                      final defaultRegion = isBranchManager
                                          ? (widget.branchRegion ??
                                              (adminPro.bmRegionNames.isNotEmpty
                                                  ? adminPro.bmRegionNames.first
                                                  : null))
                                          : null;
                                      if (defaultRegion != null) {
                                        appliedFilters = appliedFilters?.copyWith(
                                            region: defaultRegion);
                                      }
                                      currentPage = 1;
                                    }
                                  });
                                  if (wasIndividual && !isIndividualMode) {
                                    _fetchData(page: 0);
                                  }
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: 36,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  decoration: BoxDecoration(
                                    color: isProductReportMode
                                        ? const Color(0xFF3150A8)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: const Color(0xFF3150A8),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        isProductReportMode
                                            ? Icons.inventory_2
                                            : Icons.inventory_2_outlined,
                                        size: 16,
                                        color: isProductReportMode
                                            ? Colors.white
                                            : const Color(0xFF3150A8),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Product Report',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: isProductReportMode
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                          color: isProductReportMode
                                              ? Colors.white
                                              : const Color(0xFF3150A8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Spacer(),
                              // REFRESH BUTTON
                              RefreshButton(
                                onTap: () {
                                  final defaultRegion = isBranchManager
                                      ? (widget.branchRegion ??
                                          (adminPro.bmRegionNames.isNotEmpty
                                              ? adminPro.bmRegionNames.first
                                              : null))
                                      : null;
                                  setState(() {
                                    isIndividualMode = false;
                                    isProductReportMode = false;
                                    appliedFilters = _getTodayDefaultFilter();
                                    if (defaultRegion != null) {
                                      appliedFilters = appliedFilters?.copyWith(
                                          region: defaultRegion);
                                    }
                                    searchController.clear();
                                    currentPage = 1;
                                  });
                                  _fetchData(page: 0);
                                },
                              ),
                              const SizedBox(width: 10),
                              // EXCEL BUTTON
                              Consumer<AdminProvider>(
                                builder: (context, adminProvider, _) {
                                  return ExcelDownloadButton(
                                    isLoading: adminProvider
                                        .isDownlodeCunsumptionExcel,
                                    onTap: _exportExcel,
                                  );
                                },
                              ),
                            ],
                          ),

                          // APPLIED FILTER PILLS
                          if (isIndividualMode)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8EEFA),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.info_outline,
                                        size: 14, color: Color(0xFF3150A8)),
                                    const SizedBox(width: 6),
                                    Text(
                                      searchController.text.trim().isNotEmpty
                                          ? 'Individual mode active for: "${searchController.text.trim()}"'
                                          : 'Individual mode active',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF3150A8),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ReportAppliedFiltersWidget(
                            appliedFilters: appliedFilters,
                          ),

                          const SizedBox(height: 12),

                          // CUSTOMERS TABLE WITH EXACT FIELDS
                          Expanded(
                            child: _buildConsumptionDataTable(
                              adminPro.filterCustomerConsumptionReportList,
                              adminPro.isLoadingCustomerConsumptionReport,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // PAGINATION
                          _buildPaginationRow(currentPg, totalPages),
                        ],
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

  Widget _buildConsumptionDataTable(
    List<CustomerConsumptionReportModel> rows,
    bool isLoading,
  ) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
      );
    }

    if (rows.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              'No data available',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ),
      );
    }

    String formatServiceDay(String day) {
      if (day.trim().isEmpty) return '-';
      final parts =
          day.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty);
      final shortParts = parts.map((d) {
        if (d.length <= 3) return d;
        return d.substring(0, 3);
      });
      return shortParts.join(', ');
    }

    final columns = [
      'SL',
      'Date',
      'Region',
      'Route',
      'Staff Type',
      'Staff Name',
      'Added By Staff Type',
      'Added By Staff Name',
      'Total Consumption',
      'Joined Date',
      'Customer Category',
      'Customer Type',
      'Customer Name',
      'Customer Code',
      'Phone Number',
      'Service Day',
      'Customer Price',
      'DSR Bottles',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Products',
      'Quantity',
      if (isProductReportMode) ...[
        'Price',
        'VAT',
      ] else ...[
        'MFOC',
        'FOC',
      ],
    ];

    final List<double> colWidths = [
      60, // SL
      120, // Date
      120, // Region
      100, // Route
      130, // Staff Type
      160, // Staff Name
      150, // Added By Staff Type
      160, // Added By Staff Name
      150, // Total Consumption
      150, // Joined Date
      140, // Customer Category
      140, // Customer Type
      180, // Customer Name
      140, // Customer Code
      140, // Phone Number
      100, // Service Day
      120, // Customer Price
      100, // DSR Bottles
      180, // Building Name
      130, // Building Number
      100, // Floor
      110, // Room Number
      220, // Products
      140, // Quantity
      if (isProductReportMode) ...[
        100, // Price
        140, // VAT
      ] else ...[
        100, // MFOC
        100, // FOC
      ],
    ];

    final double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 13,
      fontWeight: FontWeight.w500,
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TABLE HEADER
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F6FC),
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
                          horizontal: 12, vertical: 12),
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
                        style: const TextStyle(
                          color: Color(0xFF111111),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // TABLE ROWS
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, index) {
                    final model = rows[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF9F9F9);
                    final String displayCode =
                        model.customerCode.trim().isNotEmpty
                            ? model.customerCode.trim()
                            : (model.customerID.trim().isNotEmpty
                                ? model.customerID.trim()
                                : '-');

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: Border(
                            bottom: BorderSide(
                                color: Colors.grey.shade200, width: 1),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildCell(
                                colWidths[0],
                                0,
                                Text(model.serialNumber?.toString() ?? '',
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[1],
                                1,
                                Text(model.activeDate ?? '',
                                    style: tableTextStyle)),
                            _buildCell(colWidths[2], 2,
                                Text(model.region, style: tableTextStyle)),
                            _buildCell(colWidths[3], 3,
                                Text(model.route, style: tableTextStyle)),
                            _buildCell(
                                colWidths[4],
                                4,
                                Text(model.addedByDesignation,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[5], 5,
                                Text(model.addedByName, style: tableTextStyle)),
                            _buildCell(
                                colWidths[6],
                                6,
                                Text(
                                    model.referralByStaffType.isNotEmpty
                                        ? model.referralByStaffType
                                        : (model.addedByDesignation.isNotEmpty
                                            ? model.addedByDesignation
                                            : '-'),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[7],
                                7,
                                Text(
                                    model.referralByName.isNotEmpty
                                        ? model.referralByName
                                        : (model.addedByName.isNotEmpty
                                            ? model.addedByName
                                            : '-'),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[8],
                                8,
                                Text(model.totalConsumption.toString(),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[9],
                                9,
                                Text(model.customerJoinedDate ?? '',
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[10],
                                10,
                                Text(model.displayCustomerCategory,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[11],
                                11,
                                Text(model.displayCustomerType,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[12],
                                12,
                                Text(model.customerName,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[13], 13,
                                Text(displayCode, style: tableTextStyle)),
                            _buildCell(
                                colWidths[14],
                                14,
                                Text(model.customerPhone,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[15],
                                15,
                                Text(formatServiceDay(model.serviceDay),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[16],
                                16,
                                Text(model.customerPrice.toStringAsFixed(2),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[17],
                                17,
                                Text(model.dsrBottles.toString(),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[18],
                                18,
                                Text(model.buildingName,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[19],
                                19,
                                Text(model.buildingNumber,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[20], 20,
                                Text(model.floor, style: tableTextStyle)),
                            _buildCell(colWidths[21], 21,
                                Text(model.roomNumber, style: tableTextStyle)),
                            _buildCell(colWidths[22], 22,
                                _buildProductsColumn(model, tableTextStyle)),
                            _buildCell(colWidths[23], 23,
                                _buildQuantityColumn(model, tableTextStyle)),
                            if (isProductReportMode) ...[
                              _buildCell(
                                  colWidths[24],
                                  24,
                                  _buildPriceColumn(model, tableTextStyle)),
                              _buildCell(
                                  colWidths[25],
                                  25,
                                  _buildVatColumn(model, tableTextStyle)),
                            ] else ...[
                              _buildCell(
                                  colWidths[24],
                                  24,
                                  Text(model.mFocBottles.toString(),
                                      style: tableTextStyle)),
                              _buildCell(
                                  colWidths[25],
                                  25,
                                  Text(model.focBottles.toString(),
                                      style: tableTextStyle)),
                            ],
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

  Widget _buildCell(double width, int index, Widget child) {
    return Container(
      width: width + 20,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

  Widget _buildProductsColumn(
      CustomerConsumptionReportModel model, TextStyle tableTextStyle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (model.filledFiveGallonBottle > 0) ...[
          Text("Five Gallon", style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        if (model.focBottles > 0) ...[
          Text("Foc", style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        if (model.mFocBottles > 0) ...[
          Text("M Foc", style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        ...model.products.where((p) => p.foc == 0).expand((p) => [
              Text(p.name.trim(), style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.products.where((p) => p.foc > 0).expand((p) => [
              Text("${p.name.trim()} (FOC)",
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.coupons.expand((c) => [
              Text(c.name.trim(), style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
      ],
    );
  }

  Widget _buildQuantityColumn(
      CustomerConsumptionReportModel model, TextStyle tableTextStyle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (model.filledFiveGallonBottle > 0) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(model.filledFiveGallonBottle.toString(),
                style: tableTextStyle.copyWith(height: 1.2)),
          ),
        ],
        if (model.focBottles > 0) ...[
          Text(model.focBottles.toString(),
              style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        if (model.mFocBottles > 0) ...[
          Text(model.mFocBottles.toString(),
              style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        ...model.products.where((p) => p.foc == 0).expand((p) => [
              Text(p.quantity.toString(),
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.products.where((p) => p.foc > 0).expand((p) => [
              Text(p.foc.toString(),
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.coupons.expand((c) => [
              Text(c.quantity.toString(),
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
      ],
    );
  }

  String _formatPrice(double price) {
    if (price == price.truncateToDouble()) {
      return price.toInt().toString();
    }
    return price.toStringAsFixed(2);
  }

  Widget _buildPriceColumn(
      CustomerConsumptionReportModel model, TextStyle tableTextStyle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (model.filledFiveGallonBottle > 0) ...[
          Text(_formatPrice(model.customerPrice),
              style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        if (model.focBottles > 0) ...[
          Text('0', style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        if (model.mFocBottles > 0) ...[
          Text('0', style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        ...model.products.where((p) => p.foc == 0).expand((p) => [
              Text(_formatPrice(p.unitPrice),
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.products.where((p) => p.foc > 0).expand((p) => [
              Text(_formatPrice(p.unitPrice),
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.coupons.expand((c) => [
              Text(c.price.toString(),
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
      ],
    );
  }

  Widget _buildVatColumn(
      CustomerConsumptionReportModel model, TextStyle tableTextStyle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (model.filledFiveGallonBottle > 0) ...[
          Text(model.taxCategory.isNotEmpty ? model.taxCategory : '-',
              style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        if (model.focBottles > 0) ...[
          Text('-', style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        if (model.mFocBottles > 0) ...[
          Text('-', style: tableTextStyle.copyWith(height: 1.2)),
          const SizedBox(height: 4),
        ],
        ...model.products.where((p) => p.foc == 0).expand((p) => [
              Text(p.vatCategory.isNotEmpty ? p.vatCategory : '-',
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.products.where((p) => p.foc > 0).expand((p) => [
              Text(p.vatCategory.isNotEmpty ? p.vatCategory : '-',
                  style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
        ...model.coupons.expand((c) => [
              Text('-', style: tableTextStyle.copyWith(height: 1.2)),
              const SizedBox(height: 4),
            ]),
      ],
    );
  }
}
