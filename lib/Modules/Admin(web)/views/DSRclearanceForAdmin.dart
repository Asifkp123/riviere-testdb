import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/subscriptionPrizeScreen/allContentForDSRClearance.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/report_section_widgets.dart';
import '../../../Widgets/firestore_pagination_widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

class Dsrclearanceforadmin extends StatefulWidget {
  const Dsrclearanceforadmin({Key? key}) : super(key: key);

  @override
  State<Dsrclearanceforadmin> createState() => _DsrclearanceforadminState();
}

class _DsrclearanceforadminState extends State<Dsrclearanceforadmin> {
  AdminFilterModel? appliedFilters;
  int currentPage = 1;
  int rowsPerPage = 50;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<AdminProvider>(context, listen: false).dsrClearancePageSize =
          rowsPerPage;
    });
  }

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(AdminProvider admin) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (admin.selectedRegionNameForDSR.isNotEmpty &&
            admin.selectedRegionNameForDSR != 'All') ||
        (admin.selectedRouteNoForDsr.isNotEmpty &&
            admin.selectedRouteNoForDsr != 'Route' &&
            admin.selectedRouteNoForDsr != 'All') ||
        (admin.selectedDsrStatus.isNotEmpty &&
            admin.selectedDsrStatus != 'All') ||
        admin.fromDate != null ||
        admin.toDate != null;
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(AdminProvider admin) async {
    setState(() {
      appliedFilters = null;
      currentPage = 1;
    });
    admin.clearDsrClearanceFilters();
    admin.dsrClearancePageSize = rowsPerPage;
    await admin.fetchInitialDsrClearance(
      queryText: admin.dsrClearanceSearchQuery.text,
      regionQuery: admin.selectedRegionForDSR == "All"
          ? null
          : admin.selectedRegionForDSR,
      statusQuery: admin.selectedDsrStatus,
      fromDate: admin.fromDate,
      toDate: admin.toDate,
      route: admin.selectedRouteNoForDsr,
    );
  }

  // ─── Helper: _performSearch ───
  void _performSearch(AdminProvider admin) async {
    if (mounted) {
      setState(() {
        currentPage = 1;
      });
    }
    admin.dsrClearancePageSize = rowsPerPage;
    await admin.fetchInitialDsrClearance(
      queryText: admin.dsrClearanceSearchQuery.text,
      regionQuery: admin.selectedRegionForDSR == "All"
          ? null
          : admin.selectedRegionForDSR,
      statusQuery: admin.selectedDsrStatus,
      fromDate: admin.fromDate,
      toDate: admin.toDate,
      route: admin.selectedRouteNoForDsr,
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
        details.globalPosition.dx,
        details.globalPosition.dy - 180,
        0,
        0,
      ),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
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
    ).then((selected) {
      if (selected != null && selected != rowsPerPage) {
        setState(() {
          rowsPerPage = selected;
          currentPage = 1;
        });
        final admin = Provider.of<AdminProvider>(context, listen: false);
        _performSearch(admin);
      }
    });
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider admin,
  ) async {
    final regions = [
      'All',
      ...admin.allRegionsList
          .map((e) => e.regionName ?? '')
          .where((e) => e.isNotEmpty && e != 'All')
          .toSet()
          .toList(),
    ];

    DateTimeRange? currentRange;
    if (admin.fromDate != null && admin.toDate != null) {
      currentRange = DateTimeRange(start: admin.fromDate!, end: admin.toDate!);
    }

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters ??
              AdminFilterModel(
                region: admin.selectedRegionNameForDSR == 'All'
                    ? null
                    : admin.selectedRegionNameForDSR,
                route: (admin.selectedRouteNoForDsr == 'Route' ||
                        admin.selectedRouteNoForDsr == 'All')
                    ? null
                    : admin.selectedRouteNoForDsr,
                status: (admin.selectedDsrStatus == 'All' ||
                        admin.selectedDsrStatus.isEmpty)
                    ? null
                    : admin.selectedDsrStatus,
                dateRange: currentRange,
              ),
          showDate: true,
          showRegion: true,
          showRoute: true,
          showStatus: true,
          statusList: const ['All', 'REQUESTED', 'DSR_CLEARED'],
          showLocation: false,
          showBuildingDetails: false,
          showCustomerType: false,
          showProduct: false,
          showStaffType: false,
          showStaff: false,
          showServiceDay: false,
          showFoc: false,
          showMFoc: false,
          showPetBottle: false,
          showPrice: false,
          showDsrBottles: false,
          regions: regions,
          routes: [
            'All',
            ...admin.getRoutesByRegion(
              context,
              admin.selectedRegionNameForDSR.isEmpty
                  ? 'All'
                  : admin.selectedRegionNameForDSR,
            ),
          ],
          onGetRoutesByRegion: (region) {
            final sel = (region == null || region == 'All') ? 'All' : region;
            return [
              'All',
              ...admin.getRoutesByRegion(context, sel),
            ];
          },
          onRegionChanged: (region) async {
            final sel = (region == null || region == 'All') ? 'All' : region;
            if (sel == 'All') {
              admin.setSelectedRegionForDSR('All');
              admin.setSelectedRegionNameForDSR('All');
            } else {
              final selectedRegionObj = admin.allRegionsList.firstWhere(
                (e) => e.regionName == sel,
                orElse: () => admin.allRegionsList.first,
              );
              admin.setSelectedRegionForDSR(selectedRegionObj.regionID);
              admin.setSelectedRegionNameForDSR(sel);
            }
          },
          onRouteChange: (route) async {
            final sel = (route == null || route == 'All') ? 'Route' : route;
            admin.setSelectedRouteForDsr(sel);
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
        currentPage = 1;
      });

      final selectedRegName =
          (result.region != null && result.region != 'All')
              ? result.region!
              : 'All';
      final selectedRoute =
          (result.route != null && result.route != 'All')
              ? result.route!
              : 'Route';
      final selectedStatus =
          (result.status != null && result.status != 'All')
              ? result.status!
              : 'All';

      if (selectedRegName == 'All') {
        admin.setSelectedRegionForDSR('All');
        admin.setSelectedRegionNameForDSR('All');
      } else {
        final selectedRegionObj = admin.allRegionsList.firstWhere(
          (e) => e.regionName == selectedRegName,
          orElse: () => admin.allRegionsList.first,
        );
        admin.setSelectedRegionForDSR(selectedRegionObj.regionID);
        admin.setSelectedRegionNameForDSR(selectedRegName);
      }

      admin.setSelectedRouteForDsr(selectedRoute);
      admin.selectedDsrStatus = selectedStatus;

      if (result.dateRange != null) {
        admin.fromDate = result.dateRange!.start;
        admin.toDate = result.dateRange!.end;
      } else {
        admin.fromDate = null;
        admin.toDate = null;
      }

      admin.dsrClearancePageSize = rowsPerPage;
      await admin.fetchInitialDsrClearance(
        queryText: admin.dsrClearanceSearchQuery.text,
        regionQuery: admin.selectedRegionForDSR == "All"
            ? null
            : admin.selectedRegionForDSR,
        statusQuery: selectedStatus == 'All' ? null : selectedStatus,
        fromDate: admin.fromDate,
        toDate: admin.toDate,
        route: selectedRoute == 'Route' ? null : selectedRoute,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final adminController = Provider.of<AdminProvider>(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.1),
              offset: const Offset(0, 10),
              blurRadius: 10,
              spreadRadius: -10,
            ),
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.2),
              offset: const Offset(0, 20),
              blurRadius: 20,
              spreadRadius: -20,
            ),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: cl000000.withOpacity(0.06),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text_Widget(
                          text: 'DSR Clearance',
                          fontSize: 20,
                          fontweight: FontWeight.w600,
                          color: black1111,
                        ),
                        const Spacer(),
                        CustomSearchFieldForReports(
                          controller: adminController.dsrClearanceSearchQuery,
                          width: 250,
                          hintText: 'Search here',
                          onChanged: (_) => _performSearch(adminController),
                          onSubmitted: (_) => _performSearch(adminController),
                        ),
                        const SizedBox(width: 10),
                        ReportFilterButton(
                          onTap: () => _openFilterDialog(context, adminController),
                          hasActiveFilters: _hasActiveFilters(adminController),
                        ),
                        const SizedBox(width: 10),
                        ReportSearchButton(
                          onTap: () => _performSearch(adminController),
                        ),
                        const SizedBox(width: 10),
                        ReportActionButton(
                          icon: Icons.refresh,
                          tooltip: 'Refresh',
                          onTap: () => _onRefresh(adminController),
                        ),
                        const SizedBox(width: 10),
                        ExcelDownloadButton(
                          onTap: () {
                            adminController.exportAllDsrClearanceExcelApi(
                              queryText:
                                  adminController.dsrClearanceSearchQuery.text,
                              regionQuery:
                                  adminController.selectedRegionForDSR == "All"
                                      ? null
                                      : adminController.selectedRegionForDSR,
                              statusQuery: adminController.selectedDsrStatus,
                              fromDate: adminController.fromDate,
                              toDate: adminController.toDate,
                            );
                          },
                        ),
                      ],
                    ),
                    AdminAppliedFiltersWidget(appliedFilters: appliedFilters),
                  ],
                ),
              ),
              const SizedBox(height: 8),
                    Consumer<AdminProvider>(
                      builder: (context,adminPro,child) {
                        var isAllSelected=adminPro.selectedDsrListIndex.length==adminPro.dsrClearanceDocCount;
                        if(adminPro.selectedDsrStatus=="REQUESTED"&&adminPro.filterDsrClearanceRequestsListAdmin.isNotEmpty) {
                          return Row(
                            children: [
                              adminPro.isEnableSelection?InkWell(
                                  onTap:isAllSelected?null: () {
                                    adminPro.selectAllIndex();
                                  },
                                  child: Container(
                                    height: 30,
                                    alignment: Alignment.center,
                                    // width: width / 9.14,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color:isAllSelected?blue3F9D: whiteF3F3,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text_Widget(
                                      text: "Select all",
                                      fontSize: width / 100,
                                      fontweight: wt500,
                                      color:isAllSelected?Colors.white: black5454,
                                    ),
                                  )):InkWell(
                        onTap: () {
                        adminPro.enableSelectionDsr();
                        },
                        child: Container(
                          height: 30,
                          alignment: Alignment.center,
                          // width: width / 9.14,
                          padding: EdgeInsets.symmetric(
                            horizontal: width / 106.6,
                          ),
                          decoration: BoxDecoration(
                            color: whiteF3F3,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: "Select",
                            fontSize: width / 100,
                            fontweight: wt500,
                            color: black5454,
                          ),
                        )),
                              const SizedBox(width: 8,),
                             adminPro.selectedDsrListIndex.isNotEmpty? InkWell(
                                  onTap:() {
                                    adminPro.removeAllIndex();
                                  },
                                  child: Container(
                                    height: 30,
                                    alignment: Alignment.center,
                                    // width: width / 9.14,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: whiteF3F3,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text_Widget(
                                      text: "Unselect all",
                                      fontSize: width / 100,
                                      fontweight: wt500,
                                      color: black5454,
                                    ),
                                  )):const SizedBox.shrink(),
                              Spacer(),
                              adminPro.selectedDsrListIndex.isNotEmpty?InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (dialogContext) {
                                        return AlertDialog(
                                          title: const Text("Confirm Clearance"),
                                          content: Text("Are you sure you want to clear ${adminPro.selectedDsrListIndex.length} DSR?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(dialogContext); // close dialog
                                              },
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(dialogContext);
                                                adminPro.clearAllClearence(context);

                                              },
                                              child: const Text(
                                                "Yes, Clear",
                                                style: TextStyle(color: Colors.red),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: 40,
                                    alignment: Alignment.center,
                                    width: width / 9.14,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0xFF333333),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                      ],
                                    ),
                                    child: Text_Widget(
                                      text: "Clear DSR",
                                      fontSize: width / 90,
                                      fontweight: wt500,
                                      color: whiteFFFF,
                                    ),
                                  )):const SizedBox.shrink(),
                            ],
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
              sizedBoxHT10,
              // Content area
              Expanded(
                child: SingleChildScrollView(
                  child: Center(
                    child: getContentForSelectedCategory(
                      context,
                      adminController.selectedCity,
                      adminController.selectedIndex,
                      width,
                    ),
                  ),
                ),
              ),
              Builder(
                builder: (context) {
                  final totalCount = adminController.dsrClearanceDocCount;
                  final totalPages =
                      totalCount == 0 ? 1 : (totalCount / rowsPerPage).ceil();
                  final currentPg = currentPage.clamp(1, totalPages);

                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: ReportPaginationWidget(
                      currentPage: currentPg,
                      totalPages: totalPages,
                      rowsPerPage: rowsPerPage,
                      onPageChanged: (page) {
                        setState(() {
                          currentPage = page;
                        });
                        adminController.dsrClearancePageSize = rowsPerPage;
                        adminController.fetchDsrClearanceAtPage(
                          page - 1,
                          queryText:
                              adminController.dsrClearanceSearchQuery.text,
                          regionQuery:
                              adminController.selectedRegionForDSR == "All"
                                  ? null
                                  : adminController.selectedRegionForDSR,
                          statusQuery: adminController.selectedDsrStatus,
                          fromDate: adminController.fromDate,
                          toDate: adminController.toDate,
                        );
                      },
                      onRowsPerPageTap: (details) {
                        _showRowsPerPageMenu(context, details);
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget getContentForSelectedCategory(
  BuildContext context,
  String city,
  int index,
  double width,
) {
  return otherContentForPhoneOrders(context, index);
}

Widget otherContentForPhoneOrders(BuildContext context, int index) {
  return Consumer<AdminProvider>(
    builder: (context, provider, _) {
      final list = provider.filterDsrClearanceRequestsListAdmin;
      final isLoading = provider.isLoadingDsrClearance;

      if (isLoading) {
        return  Center(
            child: Image.asset(
              // 'assets/loading.gif',
              'assets/loading-ezgif.com-gif-to-webp-converter.webp',
              scale: 6,
            ));
      }

      if (list.isEmpty) {
        return const Center(child: Text("No DSRs found."));
      }

      return index == 0
          ? allPendingContentForDSRRequest(context)
          : allClearedForDSRRequest(context);
    },
  );
}

class PaginationCustomerWidgetForDsr extends StatelessWidget {
  const PaginationCustomerWidgetForDsr({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.dsrClearanceDocCount,
          pageSize: provider.dsrClearancePageSize,
          currentPageIndex: provider.dsrClearanceCurrentPageIndex,
          isLoading: provider.isLoadingDsrClearance,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchDsrClearanceAtPage(
              pageIndex,
              queryText: provider.dsrClearanceSearchQuery.text,
              regionQuery: provider.selectedRegionForDSR == "All"
                  ? null
                  : provider.selectedRegionForDSR,
              statusQuery: provider.selectedDsrStatus,
              fromDate: provider.fromDate,
              toDate: provider.toDate,
            );
          },
          onPreviousPage: () {
            provider.fetchDsrClearanceAtPage(
              provider.dsrClearanceCurrentPageIndex - 1,
              queryText: provider.dsrClearanceSearchQuery.text,
              regionQuery: provider.selectedRegionForDSR == "All"
                  ? null
                  : provider.selectedRegionForDSR,
              statusQuery: provider.selectedDsrStatus,
              fromDate: provider.fromDate,
              toDate: provider.toDate,
            );
          },
          onNextPage: (callType) {
            provider.fetchDsrClearanceAtPage(
              provider.dsrClearanceCurrentPageIndex + 1,
              queryText: provider.dsrClearanceSearchQuery.text,
              regionQuery: provider.selectedRegionForDSR == "All"
                  ? null
                  : provider.selectedRegionForDSR,
              statusQuery: provider.selectedDsrStatus,
              fromDate: provider.fromDate,
              toDate: provider.toDate,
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
