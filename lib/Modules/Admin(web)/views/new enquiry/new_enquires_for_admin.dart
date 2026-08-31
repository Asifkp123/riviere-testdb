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
  late ScrollController _scrollController;

  final List<String> enquiryBy = const [
    'Sales Executive',
    'Customer Care',
    'Salesman',
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);
      final adminPro = Provider.of<AdminProvider>(context, listen: false);

      adminPro.fetchAndAddSalesExecutiveNames();
      adminPro.fetchAndAddSalesManNames();
      adminPro.getRouteDetails();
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
        _fetchData();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);
      adminWebPro.fetchNextPageEnquiries();
    }
  }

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

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final adminWebPro = Provider.of<AdminWebProvider>(context, listen: false);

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
          buildingNames: adminWebPro.enquiryBuildingNameList,
          buildingNumbers: adminWebPro.enquiryBuildingNumberList,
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
      _fetchData();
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

    adminWebPro.fetchInitialEnquiriesAlgolia(
      queryText: '',
      fromDate: start,
      toDate: end,
      regionQuery: 'All',
      routeQuery: '',
      addedByType: null,
      statusQuery: 'All',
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
                              onSubmitted: (_) => _fetchData(),
                            ),
                            const SizedBox(width: 10),
                            ReportFilterButton(
                              onTap: _openFilterDialog,
                              hasActiveFilters: appliedFilters != null &&
                                  appliedFilters!.hasAnyFilter,
                            ),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: _fetchData,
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
                        return allContent(
                          context,
                          adWebPro.selectedCityRegion,
                          _scrollController,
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
