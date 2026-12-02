import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/utils/extention.dart';

import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Customer Care (Web)/modalClass/modals.dart';

class ServiceAgreementReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const ServiceAgreementReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<ServiceAgreementReportScreen> createState() =>
      _ServiceAgreementReportScreenState();
}

class _ServiceAgreementReportScreenState
    extends State<ServiceAgreementReportScreen> {
  final ValueNotifier<ReportFilterModel?> _appliedFiltersNotifier =
      ValueNotifier<ReportFilterModel?>(null);

  bool get isBranchManager =>
      widget.userRole == 'Branch Manager' ||
      (widget.branchRegion != null && widget.branchRegion!.isNotEmpty);

  String? get effectiveRegion {
    if (_appliedFiltersNotifier.value?.region != null &&
        _appliedFiltersNotifier.value!.region!.isNotEmpty) {
      return _appliedFiltersNotifier.value!.region;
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
    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      _appliedFiltersNotifier.value =
          ReportFilterModel(region: widget.branchRegion);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      if (isBranchManager) {
        final regions = await adminPro.loadBmAssignedRegions(
          branchRegion: widget.branchRegion,
          branchRegionId: widget.branchRegionId,
        );
        if (_appliedFiltersNotifier.value?.region == null ||
            _appliedFiltersNotifier.value!.region!.isEmpty) {
          final defaultReg = widget.branchRegion ??
              (regions.isNotEmpty ? regions.first : null);
          if (defaultReg != null && defaultReg.isNotEmpty) {
            _appliedFiltersNotifier.value =
                (_appliedFiltersNotifier.value ?? const ReportFilterModel())
                    .copyWith(region: defaultReg);
          }
        }

        if (effectiveRegion != null && effectiveRegion!.isNotEmpty) {
          adminPro.selectedRegionForCustomerReport = effectiveRegion!;
        }

        if (adminPro.filterServiceAgreementReportList.isEmpty &&
            !adminPro.isLoadingServiceAgreements) {
          final now = DateTime.now();
          if (!mounted) return;
          adminPro.setSelectedServiceAgreementFilter("NEW", context);
          await adminPro.fetchServiceAgreementsFromBigQuery(
            regionQuery: effectiveRegion,
            serviceAgreementType: "NEW",
            fromDate: DateTime(now.year, now.month, now.day),
            toDate: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
          );
        }
      }
    });
  }

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
    CustomerCareWebMainProvider custCare,
  ) async {
    if (adminPro.regionListForRepost.length <= 1) {
      await adminPro.fetchRegionsFromFirestore();
    }
    if (adminPro.phoneOrderStaffList.isEmpty) {
      await adminPro.fetchStaffForPhoneOrderFilter(
        regionId: isBranchManager ? effectiveRegion : null,
      );
    }
    if (!mounted) return;

    final isSummary = adminPro.selectedServiceAgreementFilter == 'SUMMARY';

    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: isBranchManager
              ? (_appliedFiltersNotifier.value ??
                  (effectiveRegion != null
                      ? ReportFilterModel(region: effectiveRegion)
                      : null))
              : _appliedFiltersNotifier.value,
          // Enabled filters for Service Agreement Report
          showDate: true,
          showRegion: true,
          showRoute: !isSummary,
          showProduct: !isSummary,
          showCustomerCategory: !isSummary,
          showCustomerType: !isSummary,
          showServiceDay: !isSummary,
          showStaffType: !isSummary,
          showStaff: !isSummary,
          showAddedByStaffType: true,
          showAddedByStaff: true,
          // Disabled unused filters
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
          onLoadRoutesByRegion: (region) {
            final activeRegion = region ??
                (_appliedFiltersNotifier.value?.region ?? effectiveRegion);
            return adminPro.fetchRoutesByRegionFromFirestore(
              (activeRegion == null ||
                      activeRegion == 'All' ||
                      activeRegion == 'Region') &&
                  isBranchManager
                  ? effectiveRegion
                  : activeRegion,
            );
          },
          products: adminPro.existingCustomersProductList,
          onLoadProducts: () => adminPro.loadExistingCustomersProducts(),
          customerCategories: const [
            'Residence Customer',
            'Corporate Customer',
            'Camp Customer',
            'Watchman',
            'Shop',
          ],
          customerTypes: const [
            'Pet Customer',
            'Credit Customer',
            'One Time Customer',
          ],
          serviceDays: const [
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Saturday',
            'Sunday',
          ],
          staffTypes: const [
            'SALESMAN',
            'SALES EXECUTIVE',
            'DRIVER',
          ],
          staffs: adminPro.filterServiceAgreementReportList
              .map((e) => e.addedByName)
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          addedByStaffTypes: const [
            'SALESMAN',
            'SALES EXECUTIVE',
            'DRIVER',
            'CUSTOMER CARE',
          ],
          addedByStaffs: {
            ...adminPro.filterServiceAgreementReportList
                .map((e) => e.referralByName)
                .where((name) => name.isNotEmpty),
            ...adminPro.salesManNames.where((n) => n != 'Salesman' && n != 'All'),
            ...adminPro.salesExecutiveNames.where((n) => n != 'Sales Executive' && n != 'All'),
          }.toList()..sort(),
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            final activeRegion = region ??
                (_appliedFiltersNotifier.value?.region ?? effectiveRegion);
            return adminPro.getStaffsByRegionAndType(
              activeRegion ?? 'Region',
              staffType,
              route: route,
            );
          },
          onGetStaffsByRegionAndType: (region, staffType) {
            final activeRegion = region ??
                (_appliedFiltersNotifier.value?.region ?? effectiveRegion);
            return adminPro.getStaffsByRegionAndType(
              activeRegion ?? 'Region',
              staffType,
            );
          },
          onGetAddedByStaffsByRegionRouteAndType: (region, route, staffType) {
            final activeRegion = region ??
                (_appliedFiltersNotifier.value?.region ?? effectiveRegion);
            return adminPro.getStaffsByRegionAndType(
              activeRegion ?? 'Region',
              staffType,
              route: route,
            );
          },
          onGetAddedByStaffsByRegionAndType: (region, staffType) {
            final activeRegion = region ??
                (_appliedFiltersNotifier.value?.region ?? effectiveRegion);
            return adminPro.getStaffsByRegionAndType(
              activeRegion ?? 'Region',
              staffType,
            );
          },
        );
      },
    );

    if (result != null) {
      _appliedFiltersNotifier.value = result.hasAnyFilter ? result : null;

      if (result.dateRange != null) {
        adminPro.fromCustomerReportDate = result.dateRange!.start;
        adminPro.toCustomerReportDate = result.dateRange!.end;
      } else {
        adminPro.fromCustomerReportDate = null;
        adminPro.toCustomerReportDate = null;
      }
      adminPro.selectedRegionForCustomerReport =
          result.region ?? (isBranchManager ? (effectiveRegion ?? 'Region') : 'Region');
      adminPro.setSelectedRouteForCustomerReport(result.route ?? 'Route');
      if (result.product != null && result.product != 'Product') {
        try {
          custCare.selectedProductName.value = custCare.allProductNames
              .firstWhere((p) => p.productName == result.product);
        } catch (_) {
          custCare.selectedProductName.value = null;
        }
      } else {
        custCare.selectedProductName.value = null;
      }
      adminPro.setSelectedCustomerCategoryForCustomerReport(
          result.customerCategory ?? 'Customer Category');
      adminPro.setSelecteedCustomerTypeForCustomerReport(
          result.customerType ?? 'Customer Type');
      adminPro.setSelectedServiceDayForCustomerReport(
          result.serviceDay ?? 'Service Day');
      adminPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminPro.updateSelectedSalesManValue(result.staff ?? '');
      adminPro.setSelectedAddedByStaffTypeReport(
          result.addedByStaffType ?? 'Staff Type');
      adminPro.updateSelectedAddedByStaffReport(result.addedByStaff ?? '');

      if (adminPro.selectedServiceAgreementFilter != 'SUMMARY') {
        await adminPro.fetchServiceAgreementsFromBigQuery(
          customerTypeQuery: adminPro.selectedCustomerTypeForReport,
          customerCategoryQuery: adminPro.selectedCustomerCategoryForReport,
          searchText: adminPro.agreementSearchController.text.trim(),
          regionQuery: isBranchManager
              ? effectiveRegion
              : adminPro.selectedRegionForCustomerReport,
          routeNumber: adminPro.selectedRouteNoForReport,
          serviceDayQuery: adminPro.selectedServiceDayForReport,
          staffType: adminPro.selectedStaffTypeReport,
          salesManQuery: adminPro.selectedSalesMan,
          addedByStaffType: adminPro.selectedAddedByStaffTypeReport,
          addedByStaff: adminPro.selectedAddedByStaffReport,
          productName: custCare.selectedProductName.value?.productId,
          fromDate: adminPro.fromCustomerReportDate,
          toDate: adminPro.toCustomerReportDate,
          serviceAgreementType: adminPro.selectedServiceAgreementFilter,
        );
      } else {
        await adminPro.fetchServiceAgreementSummaryFromBigQuery(
          regionQuery: isBranchManager
              ? effectiveRegion
              : adminPro.selectedRegionForCustomerReport,
          addedByStaffType: adminPro.selectedAddedByStaffTypeReport,
          addedByStaff: adminPro.selectedAddedByStaffReport,
          startDate: adminPro.fromCustomerReportDate,
          endDate: adminPro.toCustomerReportDate,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final custCare = Provider.of<CustomerCareWebMainProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer<AdminProvider>(
        builder: (context, filterProvider, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header section
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                      text: "Service Agreement Report",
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
                child: ValueListenableBuilder<ReportFilterModel?>(
                  valueListenable: _appliedFiltersNotifier,
                  builder: (context, appliedFilters, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller:
                                  filterProvider.agreementSearchController,
                              width: 235,
                              onChanged: (value) {},
                            ),
                            const SizedBox(width: 10),
                            ReportFilterButton(
                              onTap: () => _openFilterDialog(
                                  context, filterProvider, custCare),
                              hasActiveFilters: isBranchManager
                                  ? (appliedFilters != null &&
                                      ((appliedFilters.region != null &&
                                              appliedFilters.region !=
                                                  (widget.branchRegion ??
                                                      (filterProvider.bmRegionNames.isNotEmpty
                                                          ? filterProvider.bmRegionNames.first
                                                          : null))) ||
                                          appliedFilters.dateRange != null ||
                                          appliedFilters.route != null ||
                                          appliedFilters.product != null ||
                                          appliedFilters.customerCategory != null ||
                                          appliedFilters.customerType != null ||
                                          appliedFilters.serviceDay != null ||
                                          appliedFilters.staffType != null ||
                                          appliedFilters.staff != null ||
                                          appliedFilters.addedByStaffType != null ||
                                          appliedFilters.addedByStaff != null))
                                  : (appliedFilters != null),
                            ),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                if (filterProvider.selectedServiceAgreementFilter != 'SUMMARY') {
                                  filterProvider.fetchServiceAgreementsFromBigQuery(
                                    customerTypeQuery:
                                        filterProvider.selectedCustomerTypeForReport,
                                    customerCategoryQuery: filterProvider
                                        .selectedCustomerCategoryForReport,
                                    searchText: filterProvider
                                        .agreementSearchController.text
                                        .trim(),
                                    regionQuery: isBranchManager
                                        ? effectiveRegion
                                        : filterProvider
                                            .selectedRegionForCustomerReport,
                                    routeNumber:
                                        filterProvider.selectedRouteNoForReport,
                                    serviceDayQuery: filterProvider
                                        .selectedServiceDayForReport,
                                    staffType:
                                        filterProvider.selectedStaffTypeReport,
                                    salesManQuery:
                                        filterProvider.selectedSalesMan,
                                    addedByStaffType:
                                        filterProvider.selectedAddedByStaffTypeReport,
                                    addedByStaff:
                                        filterProvider.selectedAddedByStaffReport,
                                    productName: custCare
                                        .selectedProductName.value?.productId,
                                    fromDate:
                                        filterProvider.fromCustomerReportDate,
                                    toDate: filterProvider.toCustomerReportDate,
                                    serviceAgreementType: filterProvider
                                        .selectedServiceAgreementFilter,
                                  );
                                } else {
                                  filterProvider.fetchServiceAgreementSummaryFromBigQuery(
                                    regionQuery: isBranchManager
                                        ? effectiveRegion
                                        : filterProvider
                                            .selectedRegionForCustomerReport,
                                    addedByStaffType: filterProvider
                                        .selectedAddedByStaffTypeReport,
                                    addedByStaff: filterProvider
                                        .selectedAddedByStaffReport,
                                    startDate:
                                        filterProvider.fromCustomerReportDate,
                                    endDate: filterProvider.toCustomerReportDate,
                                  );
                                }
                              },
                            ),
                            const Spacer(),
                            RefreshButton(
                              onTap: () {
                                final defaultRegion = isBranchManager
                                    ? (widget.branchRegion ??
                                        (filterProvider.bmRegionNames.isNotEmpty
                                            ? filterProvider.bmRegionNames.first
                                            : null))
                                    : null;
                                _appliedFiltersNotifier.value =
                                    defaultRegion != null
                                        ? ReportFilterModel(region: defaultRegion)
                                        : null;
                                filterProvider.clearServiceAgreementReports();
                                custCare.selectedProductName.value = null;
                                filterProvider.selectedRegionForCustomerReport =
                                    defaultRegion ?? 'Region';
                                filterProvider
                                    .setSelectedRouteForCustomerReport('Route');
                                filterProvider
                                    .setSelectedCustomerCategoryForCustomerReport(
                                        'Customer Category');
                                filterProvider
                                    .setSelecteedCustomerTypeForCustomerReport(
                                        'Customer Type');
                                filterProvider
                                    .setSelectedServiceDayForCustomerReport(
                                        'Service Day');
                                filterProvider
                                    .setSelectedStaffTypeReport('Staff Type');
                                filterProvider.updateSelectedSalesManValue('');
                                filterProvider
                                    .setSelectedAddedByStaffTypeReport('Staff Type');
                                filterProvider.updateSelectedAddedByStaffReport('');
                                filterProvider.agreementSearchController.clear();
                                final now = DateTime.now();
                                if (filterProvider.selectedServiceAgreementFilter != 'SUMMARY') {
                                  filterProvider.fetchServiceAgreementsFromBigQuery(
                                    serviceAgreementType: filterProvider
                                        .selectedServiceAgreementFilter,
                                    regionQuery: defaultRegion,
                                    fromDate: DateTime(now.year, now.month, now.day),
                                    toDate: DateTime(
                                        now.year, now.month, now.day, 23, 59, 59, 999),
                                  );
                                } else {
                                  filterProvider.fetchServiceAgreementSummaryFromBigQuery(
                                    regionQuery: defaultRegion,
                                    startDate: DateTime(now.year, now.month, now.day),
                                    endDate: DateTime(
                                        now.year, now.month, now.day, 23, 59, 59, 999),
                                  );
                                }
                              },
                            ),
                            const SizedBox(width: 10),
                            ExcelDownloadButton(
                              isLoading: filterProvider
                                  .isDownlodeServiceAgreementExcel,
                              progress: filterProvider
                                  .serviceAgreementExcelProgress,
                              onTap: () {
                                if (isBranchManager && effectiveRegion != null) {
                                  filterProvider
                                      .selectedRegionForCustomerReport = effectiveRegion!;
                                }
                                filterProvider.getDownLoadExcelForFilter(
                                    filterProvider
                                        .selectedServiceAgreementFilter,
                                    context);
                              },
                            ),
                          ],
                        ),
                        ReportAppliedFiltersWidget(
                          appliedFilters: appliedFilters,
                        ),
                        const SizedBox(height: 12),

                        // Status Tabs (New, Extra, Return, Lost, Cancel)
                        Row(
                          children: [
                            'New',
                            'Extra',
                            'Return',
                            'Lost',
                            'Cancel',
                            'Summary',
                          ].map((filter) {
                            final agreementType = filter == 'New'
                                ? 'NEW'
                                : filter == 'Extra'
                                    ? 'EXTRA'
                                    : filter == 'Return'
                                        ? 'RETURN'
                                        : filter == 'Lost'
                                            ? 'LOST'
                                            : filter == 'Cancel'
                                                ? 'CANCEL'
                                                : 'SUMMARY';
                            final isSelected = filterProvider
                                    .selectedServiceAgreementFilter ==
                                agreementType;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: InkWell(
                                onTap: () {
                                  filterProvider
                                      .setSelectedServiceAgreementFilter(
                                          agreementType, context);
                                  if (agreementType != 'SUMMARY') {
                                    filterProvider
                                        .fetchServiceAgreementsFromBigQuery(
                                      customerTypeQuery: filterProvider
                                          .selectedCustomerTypeForReport,
                                      customerCategoryQuery: filterProvider
                                          .selectedCustomerCategoryForReport,
                                      searchText: filterProvider
                                          .agreementSearchController.text
                                          .trim(),
                                      regionQuery: isBranchManager
                                          ? effectiveRegion
                                          : filterProvider
                                              .selectedRegionForCustomerReport,
                                      routeNumber: filterProvider
                                          .selectedRouteNoForReport,
                                      serviceDayQuery: filterProvider
                                          .selectedServiceDayForReport,
                                      staffType: filterProvider
                                          .selectedStaffTypeReport,
                                      salesManQuery: filterProvider
                                          .selectedSalesMan,
                                      addedByStaffType: filterProvider
                                          .selectedAddedByStaffTypeReport,
                                      addedByStaff: filterProvider
                                          .selectedAddedByStaffReport,
                                      productName: custCare
                                          .selectedProductName.value?.productId,
                                      fromDate: filterProvider
                                          .fromCustomerReportDate,
                                      toDate:
                                          filterProvider.toCustomerReportDate,
                                      serviceAgreementType:
                                          filterProvider
                                              .selectedServiceAgreementFilter,
                                    );
                                  } else {
                                    filterProvider
                                        .fetchServiceAgreementSummaryFromBigQuery(
                                      regionQuery: isBranchManager
                                          ? effectiveRegion
                                          : filterProvider
                                              .selectedRegionForCustomerReport,
                                      addedByStaffType: filterProvider
                                          .selectedAddedByStaffTypeReport,
                                      addedByStaff: filterProvider
                                          .selectedAddedByStaffReport,
                                      startDate: filterProvider
                                          .fromCustomerReportDate,
                                      endDate:
                                          filterProvider.toCustomerReportDate,
                                    );
                                  }
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: 40,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFF3F9DE0)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.15),
                                        blurRadius: 5,
                                        spreadRadius: -0.25,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      filter,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.black,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Data Table Area
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    color: clFFFFFF,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _getTableForFilter(
                      filterProvider.selectedServiceAgreementFilter,
                      context,
                    ),
                  ),
                ),
              ),

              // Pagination Row
              Container(
                width: width,
                color: clFFFFFF,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
                  child: Center(
                      child: paginationWidget(
                    effectiveRegion: isBranchManager
                        ? effectiveRegion
                        : filterProvider.selectedRegionForCustomerReport,
                  )),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ==================== NEW AGREEMENT TABLE ====================
class NewAgreementTable extends StatelessWidget {
  const NewAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF3F9DFF),
          ),
        ),
      );
    }

    final displayList =
        agreementProvider.filterServiceAgreementReportList.where((e) {
      if (agreementProvider.selectedSalesMan.isNotEmpty &&
          e.addedByName != agreementProvider.selectedSalesMan) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffReport.isNotEmpty &&
          e.referralByName != agreementProvider.selectedAddedByStaffReport) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffTypeReport != 'Staff Type' &&
          agreementProvider.selectedAddedByStaffTypeReport.isNotEmpty &&
          e.referralByStaffType.toLowerCase() !=
              agreementProvider.selectedAddedByStaffTypeReport.toLowerCase()) {
        return false;
      }
      return true;
    }).toList();

    if (displayList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    // List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
    //     agreementProvider.filterServiceAgreementReportList
    // );
    final startIndex =
        (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: WidgetStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(
                label: Text(
              'SL',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Region',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Route',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Date&Time',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Category',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Code/ID',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Phone Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Email',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Service Day',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'DSR Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Location',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Floor',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Room Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Products & Quantity',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];
            print("hbvhrbvjhrtbv ${model.addedByType}");
            print("jhfbdevjwrhbhjrt ${model.addedByName}");
            print("jhfbdevjwrhbhjrt ${model.agreementId}");

            return DataRow(
              color: WidgetStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text(model.serialNumber.toString())),
                DataCell(Text(
                  model.region,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.route,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByDateString,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByStaffType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCategory.isNotEmpty
                      ? model.customerCategory
                      : model.customerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.determinedCustomerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCodeOrId,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerPhone,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerEmail,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.serviceDay.toShortDays(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.dsrBottle.toString(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.streetName ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingNumber,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.floorNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.roomNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

int getTotalBottleCount(ServiceAgreementModel model) {
  int totalCount = 0; // 👈 non-nullable int

  /// Five Gallon (Deposit / Facility)
  totalCount += (model.fiveGallonBottle?['DEPOSIT'] as int?) ?? 0;
  totalCount += (model.fiveGallonBottle?['FACILITY'] as int?) ?? 0;

  /// Products
  if (model.products != null) {
    model.products!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        totalCount += (value['QUANTITY'] as int?) ?? 0;
      }
    });
  }

  return totalCount;
}

Widget _buildProductAndQuantityCell(ServiceAgreementModel model) {
  final List<String> productNames = [];

  /// Five Gallon (Deposit / Facility / Sales)
  if ((model.fiveGallonBottle?['DEPOSIT'] ?? 0) > 0) {
    productNames
        .add("Five Gallon - Deposit (${model.fiveGallonBottle?['DEPOSIT']})");
  }
  if ((model.fiveGallonBottle?['FACILITY'] ?? 0) > 0) {
    productNames
        .add("Five Gallon - Facility (${model.fiveGallonBottle?['FACILITY']})");
  }

  /// Products
  if (model.products != null) {
    model.products!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        final String name = value['NAME']?.toString() ?? key;
        final int quantity = value['QUANTITY'] ?? 0;
        if (quantity > 0) {
          productNames.add("$name ($quantity)");
        }
      }
    });
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: productNames.isEmpty
          ? [const Text("")]
          : productNames
              .map((e) => Text(
                    e,
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ))
              .toList(),
    ),
  );
}

Widget _buildInhandProductsCell(ServiceAgreementModel model) {
  final List<String> lines = [];
  final inHand = model.inHandProducts;

  if (inHand != null) {
    final fiveGallonData = inHand['fiveGallonBottle'];
    if (fiveGallonData is Map) {
      final depositData = fiveGallonData['deposit'];
      final facilityData = fiveGallonData['facility'];
      final double depositNet =
          (depositData is Map && depositData.containsKey('net'))
              ? ((depositData['net'] ?? 0.0) as num).toDouble()
              : 0.0;
      final double facilityNet =
          (facilityData is Map && facilityData.containsKey('net'))
              ? ((facilityData['net'] ?? 0.0) as num).toDouble()
              : 0.0;
      final int totalCount = (depositNet + facilityNet).toInt();
      if (totalCount > 0) {
        lines.add('Five Gallon ($totalCount)');
      }
    }

    final productsMap = inHand['products'];
    if (productsMap is Map) {
      productsMap.forEach((_, productData) {
        if (productData is Map) {
          final String productName =
              productData['name']?.toString().trim() ?? '';
          final int totalCount =
              ((productData['totalCount'] ?? 0.0) as num).toInt();
          if (productName.isNotEmpty && totalCount > 0) {
            lines.add('$productName ($totalCount)');
          }
        }
      });
    }
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines.isEmpty
          ? [
              const Text(
                '-',
                style: TextStyle(
                  color: Color(0xFF545454),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              )
            ]
          : lines
              .map((e) => Text(
                    e,
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ))
              .toList(),
    ),
  );
}

// ==================== EXTRA AGREEMENT TABLE ====================
class ExtraAgreementTable extends StatelessWidget {
  const ExtraAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(
              child: CircularProgressIndicator(
            color: Color(0xFF3F9DFF),
          )));
    }

    final displayList =
        agreementProvider.filterServiceAgreementReportList.where((e) {
      if (agreementProvider.selectedSalesMan.isNotEmpty &&
          e.addedByName != agreementProvider.selectedSalesMan) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffReport.isNotEmpty &&
          e.referralByName != agreementProvider.selectedAddedByStaffReport) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffTypeReport != 'Staff Type' &&
          agreementProvider.selectedAddedByStaffTypeReport.isNotEmpty &&
          e.referralByStaffType.toLowerCase() !=
              agreementProvider.selectedAddedByStaffTypeReport.toLowerCase()) {
        return false;
      }
      return true;
    }).toList();

    if (displayList.isEmpty) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(child: Text('No data available')));
    }

    final startIndex =
        (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: WidgetStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(
                label: Text(
              'SL',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Region',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Route',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Date&Time',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Extra Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Category',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Code/ID',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Phone Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Email',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Service Day',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'DSR Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Location',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Floor',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Room Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Products & Quantity',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Inhand Products',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: WidgetStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(
                  Text(
                    model.region,
                    style: const TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                DataCell(Text(
                  model.route,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByDateString,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                    (model.extraDeposit + model.extraFacility).toString())),
                DataCell(Text(
                  model.addedByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByStaffType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCategory.isNotEmpty
                      ? model.customerCategory
                      : model.customerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.determinedCustomerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCodeOrId,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerPhone,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerEmail,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.serviceDay.toShortDays(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.dsrBottle.toString(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.streetName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingNumber,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.floorNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.roomNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(_buildProductAndQuantityCell(model)),
                DataCell(_buildInhandProductsCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ==================== RETURN AGREEMENT TABLE ====================
class ReturnAgreementTable extends StatelessWidget {
  const ReturnAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(
              child: CircularProgressIndicator(
            color: Color(0xFF3F9DFF),
          )));
    }

    final displayList =
        agreementProvider.filterServiceAgreementReportList.where((e) {
      if (agreementProvider.selectedSalesMan.isNotEmpty &&
          e.addedByName != agreementProvider.selectedSalesMan) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffReport.isNotEmpty &&
          e.referralByName != agreementProvider.selectedAddedByStaffReport) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffTypeReport != 'Staff Type' &&
          agreementProvider.selectedAddedByStaffTypeReport.isNotEmpty &&
          e.referralByStaffType.toLowerCase() !=
              agreementProvider.selectedAddedByStaffTypeReport.toLowerCase()) {
        return false;
      }
      return true;
    }).toList();

    if (displayList.isEmpty) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(child: Text('No data available')));
    }

    final startIndex =
        (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: WidgetStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(
                label: Text(
              'SL',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Region',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Route',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Date&Time',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Returned Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Remarks',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Category',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Code/ID',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Phone Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Email',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Service Day',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'DSR Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Return Amount',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Location',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Floor',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Room Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Products & Quantity',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Inhand Products',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: WidgetStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(
                  model.region,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.route,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByDateString,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.requiredBottle.toString(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.remark,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByStaffType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCategory.isNotEmpty
                      ? model.customerCategory
                      : model.customerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.determinedCustomerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCodeOrId,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerPhone,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerEmail,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.serviceDay.toShortDays(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.dsrBottle.toString(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.returnAmount.toStringAsFixed(2),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.streetName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingNumber,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.floorNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.roomNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(_buildProductAndQuantityCell(model)),
                DataCell(_buildInhandProductsCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ==================== LOST AGREEMENT TABLE ====================
class LostAgreementTable extends StatelessWidget {
  const LostAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(
              child: CircularProgressIndicator(
            color: Color(0xFF3F9DFF),
          )));
    }

    final displayList =
        agreementProvider.filterServiceAgreementReportList.where((e) {
      if (agreementProvider.selectedSalesMan.isNotEmpty &&
          e.addedByName != agreementProvider.selectedSalesMan) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffReport.isNotEmpty &&
          e.referralByName != agreementProvider.selectedAddedByStaffReport) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffTypeReport != 'Staff Type' &&
          agreementProvider.selectedAddedByStaffTypeReport.isNotEmpty &&
          e.referralByStaffType.toLowerCase() !=
              agreementProvider.selectedAddedByStaffTypeReport.toLowerCase()) {
        return false;
      }
      return true;
    }).toList();

    if (displayList.isEmpty) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(child: Text('No data available')));
    }

    // List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
    //     agreementProvider.filterServiceAgreementReportList
    // );
    final startIndex =
        (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: WidgetStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(
                label: Text(
              'SL',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Region',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Route',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Date&Time',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Lost Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Remarks',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Category',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Code/ID',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Phone Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Email',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Service Day',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'DSR Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Location',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Floor',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Room Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Products & Quantity',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Inhand Products',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: WidgetStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(
                  model.region,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.route,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByDateString,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(
                  Text(
                    getTotalBottleCount(model).toString(),
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                DataCell(Text(
                  model.remark,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByStaffType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCategory.isNotEmpty
                      ? model.customerCategory
                      : model.customerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.determinedCustomerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCodeOrId,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerPhone,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerEmail,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.serviceDay.toShortDays(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.dsrBottle.toString(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.streetName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingNumber,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.floorNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.roomNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(_buildProductAndQuantityCell(model)),
                DataCell(_buildInhandProductsCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ==================== CANCEL AGREEMENT TABLE ====================
class CancelAgreementTable extends StatelessWidget {
  const CancelAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(
              child: CircularProgressIndicator(
            color: Color(0xFF3F9DFF),
          )));
    }

    final displayList =
        agreementProvider.filterServiceAgreementReportList.where((e) {
      if (agreementProvider.selectedSalesMan.isNotEmpty &&
          e.addedByName != agreementProvider.selectedSalesMan) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffReport.isNotEmpty &&
          e.referralByName != agreementProvider.selectedAddedByStaffReport) {
        return false;
      }
      if (agreementProvider.selectedAddedByStaffTypeReport != 'Staff Type' &&
          agreementProvider.selectedAddedByStaffTypeReport.isNotEmpty &&
          e.referralByStaffType.toLowerCase() !=
              agreementProvider.selectedAddedByStaffTypeReport.toLowerCase()) {
        return false;
      }
      return true;
    }).toList();

    if (displayList.isEmpty) {
      return const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(child: Text('No data available')));
    }

    final startIndex =
        (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: WidgetStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(
                label: Text(
              'SL',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Region',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Route',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Date&Time',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Cancelled Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Staff Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Added By Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Category',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Type',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Customer Code/ID',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Phone Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Email',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            // DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(
                label: Text(
              'DSR Bottles',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Location',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Name',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Building Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Floor',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Room Number',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Products & Quantity',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
            DataColumn(
                label: Text(
              'Remarks',
              style: TextStyle(
                  color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
            )),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: WidgetStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(
                  model.region,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.route,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByDateString,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(
                  Text(
                    getTotalBottleCount(model).toString(),
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                DataCell(Text(
                  model.addedByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.addedByType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.referralByStaffType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCategory.isNotEmpty
                      ? model.customerCategory
                      : model.customerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.determinedCustomerType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerCodeOrId,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerPhone,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.customerEmail,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                // DataCell(Text(model.serviceDay,style: const TextStyle(
                //     color: Color(0xFF545454),
                //     fontSize: 14,
                //     fontWeight: FontWeight.w600),)),
                DataCell(Text(
                  model.dsrBottle.toString(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.streetName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.buildingNumber,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.floorNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  model.roomNumber ?? '',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(_buildProductAndQuantityCell(model)),
                DataCell(Text(
                  model.remark,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
              ],
            );
          }),
        ),
      ),
    );
  }
}

Widget _getTableForFilter(String filter, BuildContext context) {
  switch (filter) {
    case 'NEW':
      return const NewAgreementTable();
    case 'EXTRA':
      return const ExtraAgreementTable();
    case 'RETURN':
      return const ReturnAgreementTable();
    case 'LOST':
      return const LostAgreementTable();
    case 'CANCEL':
      return const CancelAgreementTable();
    case 'SUMMARY':
      return const SummaryAgreementTable();
    default:
      return const NewAgreementTable();
  }
}


// ==================== SUMMARY AGREEMENT TABLE ====================
class SummaryAgreementTable extends StatelessWidget {
  const SummaryAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);

    if (agreementProvider.isLoadingServiceAgreementSummary) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF3F9DFF),
          ),
        ),
      );
    }

    final summaryList = agreementProvider.serviceAgreementSummaryList;

    if (summaryList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: WidgetStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(
              label: Text(
                'SL',
                style: TextStyle(
                    color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Region',
                style: TextStyle(
                    color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Added By Staff Type',
                style: TextStyle(
                    color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Added By Staff Name',
                style: TextStyle(
                    color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'New Count',
                style: TextStyle(
                    color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Cancel Count',
                style: TextStyle(
                    color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'New Register Cancel',
                style: TextStyle(
                    color: black1111, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ],
          rows: List.generate(summaryList.length, (index) {
            final item = summaryList[index];
            return DataRow(
              color: WidgetStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text(
                  item.serialNumber.toString(),
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  item.region,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  item.addedByStaffType,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  item.addedByStaffName,
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  '${item.newCount}',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  '${item.cancelCount}',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
                DataCell(Text(
                  '${item.newRegisterCancel}',
                  style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                )),
              ],
            );
          }),
        ),
      ),
    );
  }
}

class FirestorePaginationWidget extends StatelessWidget {
  final int totalDocCount;
  final int pageSize;
  final int currentPageIndex;
  final bool isLoading;
  final String callType;
  final Function(int pageIndex, String callType) onPageSelected;
  final Function() onPreviousPage;
  final Function(String callType) onNextPage;
  final Color selectedColor;
  final Color unselectedColor;
  final Color borderColor;
  final Color textColor;
  final Color selectedTextColor;

  const FirestorePaginationWidget({
    super.key,
    required this.totalDocCount,
    required this.pageSize,
    required this.currentPageIndex,
    required this.isLoading,
    required this.callType,
    required this.onPageSelected,
    required this.onPreviousPage,
    required this.onNextPage,
    this.selectedColor = const Color(0xFF3F9DFF),
    this.unselectedColor = Colors.white,
    this.borderColor = const Color(0xFF9B9B9B),
    this.textColor = const Color(0xFF111111),
    this.selectedTextColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final int totalPages = (totalDocCount / pageSize).ceil();
    final int displayPage =
        currentPageIndex + 1; // Convert 0-based to 1-based for display

    print('Pagination Widget: totalDocs=$totalDocCount, pageSize=$pageSize, '
        'totalPages=$totalPages, currentIndex=$currentPageIndex, displayPage=$displayPage');

    if (totalPages <= 0) {
      return const SizedBox.shrink();
    }

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Previous Button
            _buildPageButton(
              icon: Icons.chevron_left,
              onPressed: currentPageIndex > 0 && !isLoading
                  ? () {
                      print(
                          'Previous button pressed, currentIndex: $currentPageIndex');
                      onPreviousPage();
                    }
                  : null,
            ),

            // Page Number Buttons
            ...List.generate(
              totalPages > 5 ? 5 : totalPages,
              (index) {
                // Calculate which page numbers to show
                int startPage = displayPage > 3 ? displayPage - 2 : 1;
                if (startPage + 4 > totalPages) {
                  startPage = (totalPages - 4).clamp(1, totalPages);
                }
                final pageNumber = startPage + index;
                final pageIndex =
                    pageNumber - 1; // Convert back to 0-based index

                return _buildPageButton(
                  text: pageNumber.toString(),
                  isSelected: pageIndex == currentPageIndex,
                  onPressed: !isLoading
                      ? () {
                          print(
                              'Selecting page: $pageNumber (index: $pageIndex)');
                          onPageSelected(pageIndex, callType);
                        }
                      : null,
                );
              },
            ),

            // Next Button
            _buildPageButton(
              icon: Icons.chevron_right,
              onPressed: currentPageIndex < totalPages - 1 && !isLoading
                  ? () {
                      print(
                          'Next button pressed, currentIndex: $currentPageIndex, totalPages: $totalPages');
                      onNextPage(callType);
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : unselectedColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: onPressed == null
                  ? borderColor.withOpacity(0.3)
                  : borderColor,
            ),
          ),
          child: Center(
            child: text != null
                ? Text(
                    text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? selectedTextColor : textColor,
                    ),
                  )
                : Icon(
                    icon,
                    color: onPressed == null
                        ? (isSelected ? selectedTextColor : textColor)
                            .withOpacity(0.3)
                        : (isSelected ? selectedTextColor : textColor),
                    size: 24,
                  ),
          ),
        ),
      ),
    );
  }
}

class paginationWidget extends StatelessWidget {
  final String? effectiveRegion;
  const paginationWidget({super.key, this.effectiveRegion});

  @override
  Widget build(BuildContext context) {
    // Replace YourProvider with your actual provider name
    return Consumer2<AdminProvider, CustomerCareWebMainProvider>(
      builder: (context, provider, cust, child) {
        final isSummary = provider.selectedServiceAgreementFilter == 'SUMMARY';

        if (isSummary) {
          return FirestorePaginationWidget(
            totalDocCount: provider.serviceAgreementSummaryDocCount,
            pageSize: provider.serviceAgreementSummaryPageSize,
            currentPageIndex: provider.serviceAgreementSummaryCurrentPageIndex,
            isLoading: provider.isLoadingServiceAgreementSummary,
            callType: provider.selectedServiceAgreementFilter,
            onPageSelected: (pageIndex, callType) {
              provider.fetchServiceAgreementSummaryFromBigQuery(
                page: pageIndex,
                regionQuery: effectiveRegion ??
                    provider.selectedRegionForCustomerReport,
                addedByStaffType: provider.selectedAddedByStaffTypeReport,
                addedByStaff: provider.selectedAddedByStaffReport,
                startDate: provider.fromCustomerReportDate,
                endDate: provider.toCustomerReportDate,
              );
            },
            onPreviousPage: () {
              provider.fetchServiceAgreementSummaryFromBigQuery(
                page: provider.serviceAgreementSummaryCurrentPageIndex - 1,
                regionQuery: effectiveRegion ??
                    provider.selectedRegionForCustomerReport,
                addedByStaffType: provider.selectedAddedByStaffTypeReport,
                addedByStaff: provider.selectedAddedByStaffReport,
                startDate: provider.fromCustomerReportDate,
                endDate: provider.toCustomerReportDate,
              );
            },
            onNextPage: (callType) {
              provider.fetchServiceAgreementSummaryFromBigQuery(
                page: provider.serviceAgreementSummaryCurrentPageIndex + 1,
                regionQuery: effectiveRegion ??
                    provider.selectedRegionForCustomerReport,
                addedByStaffType: provider.selectedAddedByStaffTypeReport,
                addedByStaff: provider.selectedAddedByStaffReport,
                startDate: provider.fromCustomerReportDate,
                endDate: provider.toCustomerReportDate,
              );
            },
            selectedColor: const Color(0xFF3F9DFF),
            unselectedColor: Colors.white,
            borderColor: const Color(0xFF9B9B9B),
            textColor: const Color(0xFF111111),
            selectedTextColor: Colors.white,
          );
        }

        return FirestorePaginationWidget(
          totalDocCount: provider.serviceAgreementDocCount,
          pageSize: provider.serviceAgreementPageSize,
          currentPageIndex: provider.serviceAgreementCurrentPageIndex,
          isLoading: provider.isLoadingServiceAgreements,
          callType: provider.selectedServiceAgreementFilter,
          onPageSelected: (pageIndex, callType) {
            provider.fetchServiceAgreementsFromBigQuery(
              page: pageIndex,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              customerCategoryQuery: provider.selectedCustomerCategoryForReport,
              searchText: provider.agreementSearchController.text,
              regionQuery: effectiveRegion ??
                  provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              staffType: provider.selectedStaffTypeReport,
              salesManQuery: provider.selectedSalesMan,
              addedByStaffType: provider.selectedAddedByStaffTypeReport,
              addedByStaff: provider.selectedAddedByStaffReport,
              productName: cust.selectedProductName.value?.productId,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              serviceAgreementType: provider.selectedServiceAgreementFilter,
            );
          },
          onPreviousPage: () {
            provider.fetchServiceAgreementsFromBigQuery(
              page: provider.serviceAgreementCurrentPageIndex - 1,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              customerCategoryQuery: provider.selectedCustomerCategoryForReport,
              searchText: provider.agreementSearchController.text,
              regionQuery: effectiveRegion ??
                  provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              staffType: provider.selectedStaffTypeReport,
              salesManQuery: provider.selectedSalesMan,
              addedByStaffType: provider.selectedAddedByStaffTypeReport,
              addedByStaff: provider.selectedAddedByStaffReport,
              productName: cust.selectedProductName.value?.productId,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              serviceAgreementType: provider.selectedServiceAgreementFilter,
            );
          },
          onNextPage: (callType) {
            provider.fetchServiceAgreementsFromBigQuery(
              page: provider.serviceAgreementCurrentPageIndex + 1,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              customerCategoryQuery: provider.selectedCustomerCategoryForReport,
              searchText: provider.agreementSearchController.text,
              regionQuery: effectiveRegion ??
                  provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              staffType: provider.selectedStaffTypeReport,
              salesManQuery: provider.selectedSalesMan,
              addedByStaffType: provider.selectedAddedByStaffTypeReport,
              addedByStaff: provider.selectedAddedByStaffReport,
              productName: cust.selectedProductName.value?.productId,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              serviceAgreementType: provider.selectedServiceAgreementFilter,
            );
          },
          // Optional: Customize colors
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

class DropdownButtonReportSalesMan extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonReportSalesMan({
    super.key,
    required this.initialValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        return Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: grey9B9B),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButton<String>(
            dropdownColor: whiteFFFF,
            value: getValidDropdownValue(
              dropdownProvider.salesManNames,
              dropdownProvider.selectedSalesMan.isEmpty
                  ? initialValue
                  : dropdownProvider.selectedSalesMan,
              initialValue,
            ),
            onChanged: (String? value) {
              if (value != null) {
                dropdownProvider.updateSelectedSalesManValue(value);
                if (onChanged != null) {
                  onChanged!(value);
                }
              }
            },
            underline: const SizedBox(),
            isExpanded: true,
            style: const TextStyle(color: Colors.black),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            selectedItemBuilder: (BuildContext context) {
              return dropdownProvider.salesManNames.map((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    dropdownProvider.selectedSalesMan.isEmpty
                        ? initialValue
                        : dropdownProvider.selectedSalesMan,
                  ),
                );
              }).toList();
            },
            items: dropdownProvider.salesManNames
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

String getValidDropdownValue(List<String> list, String value, String fallback) {
  return list.contains(value) ? value : fallback;
}

class DropdownServiceAgreement extends StatelessWidget {
  final List<String> options;
  final String value;
  final ValueChanged<String?> onChanged;
  const DropdownServiceAgreement({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButton<String>(
        value: getValidDropdownValue(
            options, value, options.isNotEmpty ? options.first : ''),
        isExpanded: true,
        underline: const SizedBox(),
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        items: options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(option),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
