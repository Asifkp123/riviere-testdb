import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/all_new_enquiry_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';

class NewEnquiresForAdmin extends StatefulWidget {
  final String? from;
  const NewEnquiresForAdmin({super.key, this.from});

  @override
  State<NewEnquiresForAdmin> createState() => _NewEnquiresForAdminState();
}

class _NewEnquiresForAdminState extends State<NewEnquiresForAdmin> {
  AdminFilterModel? appliedFilters;
  final TextEditingController searchController = TextEditingController();
  int currentPage = 1;
  int rowsPerPage = 50;

  final List<String> enquiryBy = const [
    'Sales Executive',
    'Customer Care',
    'Salesman',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);
      final adminPro = Provider.of<AdminProvider>(context, listen: false);

      // Only fetch regions on init — it's lightweight and needed for the
      // region dropdown in the filter dialog.
      // Routes and staff are fetched lazily when the filter dialog opens,
      // avoiding unnecessary full-collection reads that can cause lag.
      adminPro.fetchRegions();

      if (adminWebPro.fromEnquiryDate == null ||
          adminWebPro.toEnquiryDate == null) {
        final now = DateTime.now();
        final start = DateTime(now.year, now.month, now.day);
        final end = DateTime(now.year, now.month, now.day, 23, 59, 59);
        adminWebPro.fromEnquiryDate = start;
        adminWebPro.toEnquiryDate = end;
        adminWebPro.selectedEnquiryPeriod = 'Today';
        appliedFilters = AdminFilterModel(
          dateRange: DateTimeRange(start: start, end: end),
        );
      } else {
        appliedFilters = AdminFilterModel(
          dateRange: DateTimeRange(
            start: adminWebPro.fromEnquiryDate!,
            end: adminWebPro.toEnquiryDate!,
          ),
          region: (adminWebPro.selectedCityRegion != 'All' &&
                  adminWebPro.selectedCityRegion.isNotEmpty)
              ? adminWebPro.selectedCityRegion
              : null,
          route: (adminWebPro.selectedRoute != null &&
                  adminWebPro.selectedRoute!.isNotEmpty &&
                  adminWebPro.selectedRoute != 'All')
              ? adminWebPro.selectedRoute
              : null,
          staffType: (adminWebPro.selectedEnquiryBy != null &&
                  adminWebPro.selectedEnquiryBy!.isNotEmpty &&
                  adminWebPro.selectedEnquiryBy != 'All')
              ? adminWebPro.selectedEnquiryBy
              : null,
          staff: (adminWebPro.selectedExecutive != null &&
                  adminWebPro.selectedExecutive!.isNotEmpty &&
                  adminWebPro.selectedExecutive != 'All' &&
                  adminWebPro.selectedExecutive != 'No staff found')
              ? adminWebPro.selectedExecutive
              : null,
          buildingName: adminWebPro.selectedEnquiryBuildingName,
          buildingNumber: adminWebPro.selectedEnquiryBuildingNumber,
          location: adminWebPro.selectedEnquiryLocation,
        );
      }

      if (adminWebPro.filteradminEnquiriesList.isEmpty &&
          !adminWebPro.isLoadingEnquiries) {
        _fetchDataFromBigQuery();
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
  // Old Algolia/Firestore fetching function
  /*
  void _fetchData() {
    final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);

    final query = searchController.text.trim();
    final fromDate = appliedFilters?.dateRange?.start;
    final toDate = appliedFilters?.dateRange?.end;
    final region = appliedFilters?.region;
    final route = appliedFilters?.route;
    final addedByType = appliedFilters?.staffType;
    final salesExecutive = appliedFilters?.staff;
    final buildingName = appliedFilters?.buildingName;
    final buildingNumber = appliedFilters?.buildingNumber;
    final location = appliedFilters?.location;

    adminWebPro.searchController.text = query;
    adminWebPro.fromEnquiryDate = fromDate;
    adminWebPro.toEnquiryDate = toDate;
    adminWebPro.selectedCityRegion = region ?? 'All';
    adminWebPro.selectedRoute = route ?? '';
    adminWebPro.selectedEnquiryBy = addedByType;
    adminWebPro.selectedExecutive = salesExecutive;
    adminWebPro.selectedEnquiryBuildingName = buildingName;
    adminWebPro.selectedEnquiryBuildingNumber = buildingNumber;
    adminWebPro.selectedEnquiryLocation = location;

    adminWebPro.fetchInitialEnquiriesAlgolia(
      queryText: query,
      fromDate: fromDate,
      toDate: toDate,
      regionQuery: region,
      routeQuery: route,
      addedByType: addedByType,
      statusQuery: 'All',
      salesExecutive: salesExecutive,
      buildingNameQuery: buildingName,
      buildingNumberQuery: buildingNumber,
      locationQuery: location,
    );
  }
  */

  void _fetchDataFromBigQuery({int page = 0}) {
    // Dummy function for BigQuery fetching.
    // The real URL and function are not made yet, so this acts as a placeholder.
    // The filter variables are identical to the current screen variables.
    final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);
    final query = searchController.text.trim();
    final fromDate = appliedFilters?.dateRange?.start;
    final toDate = appliedFilters?.dateRange?.end;
    final region = appliedFilters?.region;
    final route = appliedFilters?.route;
    final addedByType = appliedFilters?.staffType; // Enquiry by
    final salesExecutive = appliedFilters?.staff;
    final buildingName = appliedFilters?.buildingName;
    final buildingNumber = appliedFilters?.buildingNumber;
    final location = appliedFilters?.location;

    // Reset currentPage on fresh fetch
    if (page == 0) {
      setState(() {
        currentPage = 1;
      });
    }

    adminWebPro.searchController.text = query;
    adminWebPro.fromEnquiryDate = fromDate;
    adminWebPro.toEnquiryDate = toDate;
    adminWebPro.selectedCityRegion = region ?? 'All';
    adminWebPro.selectedRoute = route ?? '';
    adminWebPro.selectedEnquiryBy = addedByType;
    adminWebPro.selectedExecutive = salesExecutive;
    adminWebPro.selectedEnquiryBuildingName = buildingName;
    adminWebPro.selectedEnquiryBuildingNumber = buildingNumber;
    adminWebPro.selectedEnquiryLocation = location;

    adminWebPro.fetchNewEnquiriesFromBigQuery(
      page: page,
      pageSize: rowsPerPage,
      queryText: query,
      fromDate: fromDate,
      toDate: toDate,
      regionQuery: region,
      routeQuery: route,
      addedByType: addedByType,
      salesExecutive: salesExecutive,
      buildingNameQuery: buildingName,
      buildingNumberQuery: buildingNumber,
      locationQuery: location,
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
        _fetchDataFromBigQuery(page: 0);
      }
    });
  }

  Widget _buildPaginationRow(AdminWebProvider adminWebPro) {
    final int totalPages = adminWebPro.enquiryTotalPages > 0
        ? adminWebPro.enquiryTotalPages
        : (adminWebPro.enquiryDocCount / rowsPerPage).ceil().clamp(1, 1 << 31);
    final int currentPg =
        (adminWebPro.enquiryCurrentPageIndex + 1).clamp(1, totalPages);

    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        setState(() {
          currentPage = page;
        });
        _fetchDataFromBigQuery(page: page - 1);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);

    // Lazily load routes the first time the filter dialog is opened,
    // instead of fetching all routes at startup.
    if (adminPro.routeDetailsList.isEmpty) {
      await adminPro.getRouteDetails();
    }

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          initialFilter: appliedFilters,
          regions: adminPro.regionListForRepost.isNotEmpty
              ? adminPro.regionListForRepost
              : adminPro.regionsList
                  .map((e) => e.regionName)
                  .where((r) => r.isNotEmpty)
                  .toList(),
          routes: adminPro.routeDetailsList
              .map((e) => e.routeNo)
              .where((no) => no.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          onGetRoutesByRegion: (region) {
            if (region == null || region == 'All' || region.isEmpty) {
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
          staffTypes: const [
            'Sales Executive',
            'Customer Care',
            'Salesman',
          ],
          staffs: adminPro.salesExecutiveNames.isNotEmpty
              ? adminPro.salesExecutiveNames
              : (adminWebPro.executiveList.isNotEmpty
                  ? adminWebPro.executiveList
                  : adminPro.salesManNames),
          onFetchStaffs: (staffType, region, route) async {
            await adminWebPro.fetchExecutivesByRegionRoute(
              region ?? '',
              staffType ?? '',
              route ?? '',
            );
            return adminWebPro.executiveList.isNotEmpty
                ? adminWebPro.executiveList
                : adminPro.salesExecutiveNames;
          },
          locations: adminWebPro.enquiryLocationList.isNotEmpty
              ? adminWebPro.enquiryLocationList
              : adminPro.NewEnquiryReportLocationList,
          onGetLocationsByRegionAndRoute: (region, route) {
            return adminPro.getLocationsByRegionAndRoute(region, route);
          },
          buildingNames: adminWebPro.enquiryBuildingNameList,
          onGetBuildingNamesByRegionAndRoute: (region, route) {
            return adminPro.getBuildingNamesByRegionAndRoute(region, route);
          },
          buildingNumbers: adminWebPro.enquiryBuildingNumberList,
          onGetBuildingNumbersByRegionAndRoute: (region, route) {
            return adminPro.getBuildingNumbersByRegionAndRoute(region, route);
          },
          requireRegionOrLocationForBuildings: true,
          showResetButton: true,
          onReset: () {
            _onRefresh();
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });
      _fetchDataFromBigQuery();
    }
  }

  void _onRefresh() {
    final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = DateTime(now.year, now.month, now.day, 23, 59, 59);

    setState(() {
      appliedFilters = AdminFilterModel(
        dateRange: DateTimeRange(start: start, end: end),
      );
      searchController.clear();
    });

    adminWebPro.refresh();
    adminPro.setSelectedLocRegions('All', context);
    adminPro.getRoutesByRegion(context, 'All');
    adminWebPro.setSelectedCity('All');
    adminWebPro.setSelectedEnquiryBuildingName(null);
    adminWebPro.setSelectedEnquiryBuildingNumber(null);
    adminWebPro.setSelectedEnquiryLocation(null);

    adminWebPro.fromEnquiryDate = start;
    adminWebPro.toEnquiryDate = end;
    adminWebPro.selectedEnquiryPeriod = 'Today';

    adminWebPro.fetchNewEnquiriesFromBigQuery(
      page: 0,
      pageSize: rowsPerPage,
      queryText: '',
      fromDate: start,
      toDate: end,
      regionQuery: null,
      routeQuery: null,
      addedByType: null,
      salesExecutive: null,
      buildingNameQuery: null,
      buildingNumberQuery: null,
      locationQuery: null,
    );
  }

  Future<void> _onExportExcel() async {
    final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);
    await adminWebPro.downloadFilteredEnquiriesAsExcelApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      body: Column(
        children: [
          // Header Bar
          Container(
            height: 58,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                if (widget.from == 'gm') ...[
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 32,
                      width: 32,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F3F5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: Color(0xFF364152),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                const Text(
                  'New Enquiry',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Search & Filter Box + Enquiry List
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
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
                    padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: searchController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (_) => _fetchDataFromBigQuery(),
                            ),
                            const SizedBox(width: 10),
                            ReportFilterButton(
                              onTap: _openFilterDialog,
                              hasActiveFilters: widget.from == 'gm'
                                  ? (appliedFilters != null &&
                                      (appliedFilters!.route != null ||
                                          appliedFilters!.region != null ||
                                          appliedFilters!.staffType != null || // enquiry by
                                          appliedFilters!.staff != null ||
                                          appliedFilters!.dateRange != null ||
                                          appliedFilters!.buildingName != null ||
                                          appliedFilters!.buildingNumber != null ||
                                          appliedFilters!.location != null))
                                  : appliedFilters != null,
                            ),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: _fetchDataFromBigQuery,
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              tooltip: 'Refresh',
                              onTap: _onRefresh,
                            ),
                            const SizedBox(width: 10),
                            ReportActionButton(
                              icon: Icons.table_view_outlined,
                              tooltip: 'Download Excel',
                              onTap: _onExportExcel,
                            ),
                          ],
                        ),
                        AdminAppliedFiltersWidget(
                          appliedFilters: appliedFilters,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: Consumer<AdminWebProvider>(
                      builder: (context2, adWebPro, _) {
                        return Column(
                          children: [
                            Expanded(
                              child: allContent(
                                context2,
                                adWebPro.selectedCityRegion,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _buildPaginationRow(adWebPro),
                          ],
                        );
                      },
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
}

Widget customerCategoryBadge(String text) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7.5),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/user.png',
            width: 11,
            height: 11,
            color: blue3F9D,
          ),
          sizedBoxWT5,
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: blue3F9D,
              fontWeight: wt500,
            ),
          ),
        ],
      ),
    );
