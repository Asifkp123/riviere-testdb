import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:riviere/utils/api_urls.dart';
import '../../models/RoutesModel.dart';
import '../../models/adminModels.dart';
import '../../../SalesManager/modelsScreen/percentage_Model.dart';

class RouteHomeScreenForAdmin extends StatefulWidget {
  final String addedBy;
  const RouteHomeScreenForAdmin({required this.addedBy, super.key});

  @override
  State<RouteHomeScreenForAdmin> createState() => _RouteHomeScreenForAdminState();
}

class _RouteHomeScreenForAdminState extends State<RouteHomeScreenForAdmin> {
  AdminFilterModel? appliedFilters;

  @override
  void initState() {
    super.initState();
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    _restoreAppliedFilters(adminProvider);
  }

  void _restoreAppliedFilters(AdminProvider adminProvider) {
    final hasReg = adminProvider.selectedRegions.isNotEmpty &&
        adminProvider.selectedRegions != 'All';
    final hasRoute = adminProvider.selectedRouteNoForReport.isNotEmpty &&
        adminProvider.selectedRouteNoForReport != 'Route' &&
        adminProvider.selectedRouteNoForReport != 'All';

    if (hasReg || hasRoute) {
      appliedFilters = AdminFilterModel(
        region: hasReg ? adminProvider.selectedRegions : null,
        route: hasRoute ? adminProvider.selectedRouteNoForReport : null,
      );
    }
  }

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(AdminProvider adminProvider) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (adminProvider.selectedRegions.isNotEmpty &&
            adminProvider.selectedRegions != 'All') ||
        (adminProvider.selectedRouteNoForReport.isNotEmpty &&
            adminProvider.selectedRouteNoForReport != 'Route' &&
            adminProvider.selectedRouteNoForReport != 'All');
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(
    AdminProvider adminProvider,
    AdminWebProvider adminController,
  ) async {
    setState(() {
      appliedFilters = null;
    });
    await adminProvider.clearRoutePagination();
    await adminController.fetchRoutesByRegion('All');
    if (adminProvider.allRegionsList.isEmpty) {
      await adminProvider.fetchAllRegions();
    }
    if (adminProvider.regionsList.isEmpty && adminProvider.regionModelList.isEmpty) {
      await adminProvider.fetchRegions();
    }
    if (adminProvider.routeDetailsList.isEmpty &&
        adminProvider.adminViewRoutesList.isEmpty) {
      await adminProvider.getRouteDetails();
    }
  }


  // ─── Helper: _performSearch ───
  void _performSearch(AdminProvider adminProvider) async {
    if (!_hasActiveFilters(adminProvider)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a filter to view routes'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final selectedReg =
        (appliedFilters?.region != null && appliedFilters!.region != 'All')
            ? appliedFilters!.region!
            : (adminProvider.selectedRegions.isNotEmpty &&
                    adminProvider.selectedRegions != 'All')
                ? adminProvider.selectedRegions
                : 'All';
    final selectedRoute =
        (appliedFilters?.route != null && appliedFilters!.route != 'All')
            ? appliedFilters!.route!
            : (adminProvider.selectedRouteNoForReport.isNotEmpty &&
                    adminProvider.selectedRouteNoForReport != 'Route' &&
                    adminProvider.selectedRouteNoForReport != 'All')
                ? adminProvider.selectedRouteNoForReport
                : 'Route';

    adminProvider.setRouteFilterSelection(
      region: selectedReg,
      route: selectedRoute,
      context: context,
    );

    await adminProvider.fetchAdminRoutes();
    if (adminProvider.searchRouteController.text.trim().isNotEmpty) {
      adminProvider.searchRoutes(adminProvider.searchRouteController.text);
    }
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider adminProvider,
    AdminWebProvider adminController,
  ) async {
    if (adminProvider.allRegionsList.isEmpty) {
      await adminProvider.fetchAllRegions();
    }
    if (adminProvider.regionsList.isEmpty && adminProvider.regionModelList.isEmpty) {
      await adminProvider.fetchRegions();
    }
    if (adminProvider.routeDetailsList.isEmpty &&
        adminProvider.adminViewRoutesList.isEmpty) {
      await adminProvider.getRouteDetails();
    }

    if (!mounted) return;

    if (appliedFilters == null) {
      _restoreAppliedFilters(adminProvider);
    }

    final regions = [
      'All',
      ...{
        ...adminProvider.allRegionsList.map((e) => e.regionName ?? ''),
        ...adminProvider.regionsList.map((e) => e.regionName ?? ''),
        ...adminProvider.regionModelList.map((e) => e.regionName),
        ...adminProvider.regionListForRepost.where((e) => e != 'Region'),
      }.where((e) => e.isNotEmpty && e != 'All'),
    ];

    final initialFilter = appliedFilters ??
        AdminFilterModel(
          region: (adminProvider.selectedRegions.isNotEmpty &&
                  adminProvider.selectedRegions != 'All')
              ? adminProvider.selectedRegions
              : null,
          route: (adminProvider.selectedRouteNoForReport.isNotEmpty &&
                  adminProvider.selectedRouteNoForReport != 'Route' &&
                  adminProvider.selectedRouteNoForReport != 'All')
              ? adminProvider.selectedRouteNoForReport
              : null,
        );

    final currentRegion = initialFilter.region ?? 'All';

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: initialFilter.hasAnyFilter ? initialFilter : null,
          showDate: false,
          showRegion: true,
          showRoute: true,
          showLocation: false,
          showBuildingDetails: false,
          showCustomerType: false,
          showStatus: false,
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
            ...adminProvider.getRoutesByRegion(context, currentRegion),
          ],
          onGetRoutesByRegion: (region) {
            final sel = (region == null || region == 'All') ? 'All' : region;
            return [
              'All',
              ...adminProvider.getRoutesByRegion(context, sel),
            ];
          },
          onRegionChanged: (region) async {
            final sel = (region == null || region == 'All') ? 'All' : region;
            await adminController.fetchRoutesByRegion(sel);
          },
          onRouteChange: (route) {
            // Intentionally empty: wait until Search button is tapped to fetch
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      final selectedRoute = (result.route != null && result.route != 'All')
          ? result.route!
          : 'Route';

      if (selectedRoute != 'Route') {
        adminProvider.routeNumberController.text = selectedRoute;
      } else {
        adminProvider.routeNumberController.clear();
      }

      if (result.hasAnyFilter) {
        _performSearch(adminProvider);
      } else {
        await adminProvider.clearRoutePagination();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);

    // Load routes on screen init - only if filter is active
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (adminProvider.allRegionsList.isEmpty) {
        adminProvider.fetchAllRegions();
      }
      if (adminProvider.regionsList.isEmpty && adminProvider.regionModelList.isEmpty) {
        adminProvider.fetchRegions();
      }
      if (adminProvider.routeDetailsList.isEmpty &&
          adminProvider.adminViewRoutesList.isEmpty) {
        adminProvider.getRouteDetails();
      }

      if (appliedFilters == null) {
        _restoreAppliedFilters(adminProvider);
        if (mounted && appliedFilters != null) {
          setState(() {});
        }
      }

      if (adminProvider.selectedRouteNoForReport != 'All' &&
          adminProvider.selectedRouteNoForReport != 'Route' &&
          adminProvider.selectedRouteNoForReport.isNotEmpty) {
        adminProvider.routeNumberController.text =
            adminProvider.selectedRouteNoForReport;
      } else {
        adminProvider.routeNumberController.clear();
      }
      if (_hasActiveFilters(adminProvider) &&
          adminProvider.filteradminViewRoutesList.isEmpty &&
          !adminProvider.isLoadingRoutes) {
        await adminProvider.fetchAdminRoutes();
      }
    });

    return Scaffold(
      backgroundColor: whiteFFFF,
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
          child: Consumer2<AdminProvider, AdminWebProvider>(
              builder: (context2, adminProvider, adminController, child) {
            return Column(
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
                            text: 'Routes',
                            fontSize: 20,
                            fontweight: FontWeight.w600,
                            color: black1111,
                          ),
                          const Spacer(),
                          // CustomSearchFieldForReports(
                          //   controller: adminProvider.searchRouteController,
                          //   width: 250,
                          //   hintText: 'Search here',
                          //   onChanged: (value) {
                          //     adminProvider.searchRoutes(value);
                          //   },
                          //   onSubmitted: (value) {
                          //     _performSearch(adminProvider);
                          //   },
                          // ),
                          // const SizedBox(width: 10),
                          ReportFilterButton(
                            onTap: () => _openFilterDialog(
                              context,
                              adminProvider,
                              adminController,
                            ),
                            hasActiveFilters:
                                _hasActiveFilters(adminProvider),
                          ),
                          const SizedBox(width: 10),
                          ReportSearchButton(
                            onTap: () => _performSearch(adminProvider),
                          ),
                          const SizedBox(width: 10),
                          ReportActionButton(
                            icon: Icons.refresh,
                            tooltip: 'Refresh',
                            onTap: () =>
                                _onRefresh(adminProvider, adminController),
                          ),
                          if (adminProvider.canAdd('routes')) ...[
                            const SizedBox(width: 10),
                            PrimaryButton_Widget(
                              text: '+ Add Route',
                              width: 150,
                              height: 40,
                              fontSize: 14,
                              fontweight: wt500,
                              onPressed: () {
                                adminProvider.getRegionsForAddRoute();
                                adminProvider.clearRouteControllers();
                                final dashboardProvider =
                                    Provider.of<DashboardScreenProviderForAdmin>(
                                  context,
                                  listen: false,
                                );
                                dashboardProvider.setShowAddRoute(true);
                              },
                            ),
                          ],
                        ],
                      ),
                      AdminAppliedFiltersWidget(
                          appliedFilters: appliedFilters),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Expanded(
                  child: abuDhabiContent(
                    context,
                    widget.addedBy,
                    hasActiveFilters: _hasActiveFilters(adminProvider),
                    onOpenFilter: () => _openFilterDialog(
                      context,
                      adminProvider,
                      adminController,
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─── Separate BigQuery Route Details Fetch Function ───
Future<void> _fetchRouteDetailsBigQuery({
  required BuildContext context,
  required AdminViewRoutesModel routeData,
  required DashboardScreenProviderForAdmin provider,
}) async {
  final managerProvider =
      Provider.of<SalesManagerMainProvider>(context, listen: false);
  final adminProvider = Provider.of<AdminProvider>(context, listen: false);
  final dashAdmin =
      Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
  final adminWebProvider =
      Provider.of<AdminWebProvider>(context, listen: false);
  final bmSalesProvider =
      Provider.of<BranchManagerSalesProvider>(context, listen: false);

  DateTime day = DateTime.now();
  final today = DateFormat('EEEE').format(day);
  final dateStr = DateFormat('yyyy-MM-dd').format(day);

  final startOfToday = DateTime(day.year, day.month, day.day);
  final endOfToday = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);

  // Update active route context immediately for instant navigation feedback
  managerProvider.setRouteCurrentDate(day);
  managerProvider.setRouteSelectedFromDate(startOfToday);
  managerProvider.setRouteSelectedToDate(endOfToday);
  bmSalesProvider.setBranchRoute(routeData.routeNo);
  adminWebProvider.setRegionId = routeData.regionID;
  provider.showRouteScreen(routeData);

  log("Selected Route (BigQuery): ${routeData.routeNo}, Region: ${routeData.regionID}");

  try {
    final uri =
        Uri.parse("$backendUrl/api/admin/route-details-overview-bigquery");
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'regionId': routeData.regionID,
        'regionName': routeData.regionName,
        'routeNo': routeData.routeNo,
        'date': dateStr,
        'dayName': today,
      }),
    );

    if (response.statusCode == 200) {
      final res = jsonDecode(response.body);
      if (res['success'] == true) {
        final data = res['data'] ?? {};

        // 1. Dashboard counts
        final counts = data['dashboardCounts'] ?? {};
        final int newCustomers = counts['newCustomers'] ?? 0;
        final int enquiries = counts['enquiries'] ?? 0;
        final int serviceAgreements = counts['serviceAgreements'] ?? 0;
        final int shortageOrExcess = counts['shortageOrExcess'] ?? 0;
        final double totalSales = (counts['totalSales'] ?? 0.0).toDouble();
        final double lostAmount = (counts['lostAmount'] ?? 0.0).toDouble();
        final double depositAmount =
            (counts['depositAmount'] ?? 0.0).toDouble();
        final double netSalesAmount = (counts['netSalesAmount'] ??
                (totalSales - lostAmount - depositAmount))
            .toDouble();

        dashAdmin.branchRouteHomeDashBordMap['NEW CUSTOMER'] = newCustomers;
        dashAdmin.branchRouteHomeDashBordMap['ENQUIRIES'] = enquiries;
        dashAdmin.NewEnquiryCount = enquiries;
        dashAdmin.branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] =
            serviceAgreements;
        dashAdmin.NewServiceAgreementCount = serviceAgreements;
        dashAdmin.serviceAgreementCount = serviceAgreements;
        dashAdmin.branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] =
            shortageOrExcess;
        dashAdmin.MissingExcessCount = shortageOrExcess;
        dashAdmin.branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] =
            netSalesAmount;
        dashAdmin.totalProductSales = netSalesAmount;

        // 2. Admin Provider counts & product sales
        adminProvider.adminserviceAgreementCount = serviceAgreements;
        adminProvider.adminmissingexceessCount = shortageOrExcess;
        adminProvider.adminRouteDetailProductSalesAmount = netSalesAmount;

        // 3. Staff data (Driver, Salesman, Sales Executive)
        final staff = data['staff'] ?? {};
        adminProvider.drivers =
            List<dynamic>.from(staff['drivers'] ?? []);
        adminProvider.Salesman =
            List<dynamic>.from(staff['salesmen'] ?? []);
        adminProvider.SalesExecutive =
            List<dynamic>.from(staff['salesExecutives'] ?? []);

        // 4. Buildings Details list
        final List<dynamic> buildingsRaw = data['buildings'] ?? [];
        adminProvider.buildingDetailsList.clear();
        for (var map in buildingsRaw) {
          adminProvider.buildingId = map["BUILDING_ID"] ?? '';
          adminProvider.buildingDetailsList.add(BuildingsDetails(
            map["BUILDING_ID"] ?? '',
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["BUILDING_NAME"] ?? '',
            map["BUILDING_NUMBER"] ?? '',
            double.tryParse(map["LATITUDE"]?.toString() ?? '0') ?? 0.0,
            double.tryParse(map["LONGITUDE"]?.toString() ?? '0') ?? 0.0,
            map["STREET_NAME"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            map["LOCATION"] ?? '',
            map["SECTION"] ?? '',
          ));
        }

        // 5. Buildings and Floors by Route (Customers map)
        final List<dynamic> customersRaw = data['customers'] ?? [];
        managerProvider.buildingNames.clear();
        managerProvider.floorsByBuilding.clear();
        Map<String, CustomerModel> uniqueBuildingsMap = {};
        for (var cMap in customersRaw) {
          try {
            CustomerModel customer =
                CustomerModel.fromJson(Map<String, dynamic>.from(cMap));
            String bId = customer.buildingId;
            if (bId.isNotEmpty) {
              if (!uniqueBuildingsMap.containsKey(bId)) {
                uniqueBuildingsMap[bId] = customer;
                if (!managerProvider.floorsByBuilding.containsKey(bId)) {
                  managerProvider.floorsByBuilding[bId] = [];
                }
              }
              managerProvider.floorsByBuilding[bId]!.add(customer);
            }
          } catch (e) {
            // ignore parse errors
          }
        }
        managerProvider.buildingNames = uniqueBuildingsMap.values.toList();

        // 6. Delivery Overview counts
        final deliveryOverview = data['deliveryOverview'] ?? {};
        managerProvider.totalCustomersCount =
            deliveryOverview['totalCustomersCount'] ?? 0;
        managerProvider.completedCustomersCount =
            deliveryOverview['completedCustomersCount'] ?? 0;
        managerProvider.cancelledCustomersCount =
            deliveryOverview['cancelledCustomersCount'] ?? 0;
        managerProvider.totalBottlesCount =
            deliveryOverview['totalBottlesCount'] ?? 0;
        managerProvider.totalCompletedBottlesCount =
            deliveryOverview['totalCompletedBottlesCount'] ?? 0;
        managerProvider.totalCancelledBottlesCount =
            deliveryOverview['totalCancelledBottlesCount'] ?? 0;
        managerProvider.totalPhoneOrders =
            deliveryOverview['totalPhoneOrders'] ?? 0;
        managerProvider.completedPhoneOrders =
            deliveryOverview['completedPhoneOrders'] ?? 0;
        managerProvider.cancelledPhoneOrders =
            deliveryOverview['cancelledPhoneOrders'] ?? 0;

        final int totalCust = managerProvider.totalCustomersCount;
        final int compCust = managerProvider.completedCustomersCount;
        final int cancCust = managerProvider.cancelledCustomersCount;
        final int pendCust =
            (totalCust - (compCust + cancCust)).clamp(0, 999999);

        final int totalBot = managerProvider.totalBottlesCount.toInt();
        final int compBot =
            managerProvider.totalCompletedBottlesCount.toInt();
        final int cancBot =
            managerProvider.totalCancelledBottlesCount.toInt();
        final int pendBot =
            (totalBot - (compBot + cancBot)).clamp(0, 999999);

        final int totalPo = managerProvider.totalPhoneOrders;
        final int compPo = managerProvider.completedPhoneOrders;
        final int cancPo = managerProvider.cancelledPhoneOrders;
        final int pendPo = (totalPo - (compPo + cancPo)).clamp(0, 999999);

        managerProvider.totalProgressItems = [
          totalCust,
          totalBot,
          totalPo,
          0
        ];
        managerProvider.deliveredProgressItems = [
          compCust,
          compBot,
          compPo,
          0
        ];
        managerProvider.cancelledProgressItems = [
          cancCust,
          cancBot,
          cancPo,
          0
        ];
        managerProvider.pendingProgressItems = [
          pendCust,
          pendBot,
          pendPo,
          0
        ];

        managerProvider.totalBuildings =
            adminProvider.buildingDetailsList.length;
        managerProvider.totalPendingBuilding =
            managerProvider.totalBuildings;
        managerProvider.totalDeliveredBuilding = 0;
        managerProvider.totalCancelledBuildings = 0;

        managerProvider.isDeliveryLoading = false;

        // Trigger live delivery & building count overview
        managerProvider.fetchTodayDeliveriesCount(
          routeData.regionID,
          routeData.routeNo,
          startOfToday,
          endOfToday,
        );

        // 7. BM Product Sales
        final double productSalesAmount =
            (data['productSales']?['totalSales'] ?? netSalesAmount).toDouble();
        bmSalesProvider.totalProductSales = productSalesAmount;

        // Refresh state listeners
        // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
        dashAdmin.notifyListeners();
        // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
        adminProvider.notifyListeners();
        // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
        managerProvider.notifyListeners();
        // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
        bmSalesProvider.notifyListeners();
      } else {
        print("BigQuery error: ${res['message']}");
      }
    } else {
      print("BigQuery endpoint returned status code: ${response.statusCode}");
    }
  } catch (e, st) {
    print("Error fetching route details from BigQuery: $e\n$st");
  }
}

Widget abuDhabiContent(
  BuildContext context,
  String addedBy, {
  bool hasActiveFilters = false,
  VoidCallback? onOpenFilter,
  VoidCallback? onScrollEnd,
}) {
  final width = MediaQuery.of(context).size.width;

  final DateTime day = DateTime.now();
  final DateTime firstDate = DateTime(day.year, day.month, day.day);
  final DateTime endDate =
      firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

  return Consumer2<AdminProvider, DashboardScreenProviderForAdmin>(
    builder: (context56, value, provider, child) {
      final isFilterApplied = hasActiveFilters ||
          (value.selectedRegions.isNotEmpty &&
              value.selectedRegions != 'All') ||
          (value.selectedRouteNoForReport.isNotEmpty &&
              value.selectedRouteNoForReport != 'Route' &&
              value.selectedRouteNoForReport != 'All');

      if (!isFilterApplied) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                'Please Select a Filter',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: black1111,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Apply a region or route filter to view routes.',
                style: TextStyle(
                  fontSize: 14,
                  color: grey7070,
                  fontWeight: FontWeight.w400,
                ),
              ),

            ],
          ),
        );
      }

      if (value.isLoadingRoutes) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 50),
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (value.filteradminViewRoutesList.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 50),
            child: Text('No routes found'),
          ),
        );
      }

      return Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: value.filteradminViewRoutesList.length,
              itemBuilder: (context, index) {
                final routeData = value.filteradminViewRoutesList[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () async {
                  // ─── [ORIGINAL FIRESTORE FETCHING - COMMENTED AS REQUESTED] ───
                  /*
                  final managerProvider = Provider.of<SalesManagerMainProvider>(
                      context,
                      listen: false);
                  final adminProvider =
                      Provider.of<AdminProvider>(context, listen: false);
                  final dashAdmin =
                      Provider.of<DashboardScreenProviderForAdmin>(context,
                          listen: false);
                  final adminWebProvider =
                      Provider.of<AdminWebProvider>(context, listen: false);
                  BranchManagerSalesProvider bmSalesProvider =
                      Provider.of<BranchManagerSalesProvider>(context,
                          listen: false);
                  DateTime day = DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate
                      .add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  bmSalesProvider.fetchProductSalesAmountRoute(
                      regionId: routeData.regionID,
                      regionName: routeData.regionName,
                      routeNumber: routeData.routeNo,
                      startDate: firstDate,
                      endDate: endDate);
                  managerProvider.setRouteCurrentDate(day);
                  managerProvider.fetchTodayDeliveriesCount(routeData.regionID,
                      routeData.routeNo, firstDate, endDate);

                  adminProvider.fetchStaffData(
                      routeData.regionID, routeData.routeNo);
                  final today = DateFormat('EEEE').format(day);
                  managerProvider.getBuildingsAndFloorsByRouteForAdmin(
                      routeData.routeNo, today, routeData.regionID);
                  adminProvider.getBuildingDetailsRoutes(
                    routeData.routeNo,
                    routeData.regionName,
                  );
                  bmSalesProvider.setBranchRoute(
                    routeData.routeNo,
                  );
                  dashAdmin.getDashBoardCountAdmin(
                      routeData.routeNo, routeData.regionID);
                  adminProvider.fetchRouteDetailDashboardCountsForAdmin(
                      routeData.routeNo, routeData.regionID);
                  provider.showRouteScreen(routeData);
                  print(
                      "Selected route: ${provider.selectedRoute?.routeName}, showRouteDetail: ${provider.showRouteDetail}");
                  adminWebProvider.setRegionId = routeData.regionID;
                  log("Selected Route: ${routeData.routeNo}, Region: ${routeData.regionID}");

                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => RouteDetailScreenForAdmin(
                  //       routeId: routeData.routID,
                  //       regionId: routeData.regionID,
                  //       region: routeData.regionName,
                  //       routeNumber: routeData.routeNo, // ✅ required
                  //       regionName: routeData.regionName, // ✅ required
                  //     ),
                  //   ),
                  // );
                  */

                  // ─── [NEW BIGQUERY ROUTE DETAILS FETCH] ───
                  await _fetchRouteDetailsBigQuery(
                    context: context,
                    routeData: routeData,
                    provider: provider,
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _buildInfoItem(
                                icon: 'assets/icons/routeIcon.png',
                                label: 'Route ${routeData.routeNo}',
                                width: width,
                              ),
                              _buildInfoItem(
                                icon: 'assets/images/location.png',
                                label: routeData.regionName,
                                width: width,
                              ),
                              _buildInfoItem(
                                icon: 'assets/icons/buildingblackicon.png',
                                label: 'Buildings',
                                value: routeData.buildingCountList.length
                                    .toString(),
                                width: width,
                              ),
                              _buildInfoItem(
                                icon: 'assets/web/icons/personWithCircle.png',
                                label: 'Customers',
                                value: routeData.customersCountList.length
                                    .toString(),
                                width: width,
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  if (value.canDelete('routes'))
                                    IconButton(
                                      icon: const Icon(Icons.delete),
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text('Delete Route'),
                                            content: const Text(
                                              'Are you sure you want to delete this route?\n\n'
                                                  'This will also remove associated data from Staffs, Customers, Locations, and Buildings.',
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => back(context),
                                                child: const Text('Cancel'),
                                              ),
                                              TextButton(
                                                onPressed: () async {
                                                  back(context);
                                                  await value.deleteRoute(
                                                      routeData.routID,routeData.regionID,routeData.routeNo, context);
                                                },
                                                child: const Text('Delete'),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      _buildStaffRow('Driver', routeData.driversList),
                      _buildStaffRow('Salesman', routeData.salesmanList),
                      _buildStaffRow(
                          'Sales Executive', routeData.salesExecutiveList),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: PaginationRouteWidget(),
          ),
        ],
      );
    },
  );
}

// ─────────────────────────────────────────────
//  PAGINATION WIDGET
// ─────────────────────────────────────────────
class PaginationRouteWidget extends StatelessWidget {
  const PaginationRouteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.routeDocCount,
          pageSize: provider.routePageSize,
          currentPageIndex: provider.routeCurrentPageIndex,
          isLoading: provider.isLoadingRoutes,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            debugPrint('📄 [Pagination] Selected page: $pageIndex');
            provider.fetchRoutesAtPage(pageIndex);
          },
          onPreviousPage: () {
            final prev = provider.routeCurrentPageIndex - 1;
            debugPrint('⬅️ [Pagination] Previous → $prev');
            provider.fetchRoutesAtPage(prev);
          },
          onNextPage: (callType) {
            final next = provider.routeCurrentPageIndex + 1;
            debugPrint('➡️ [Pagination] Next → $next');
            provider.fetchRoutesAtPage(next);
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

// Helper method to build staff rows (reduces code duplication)
Widget _buildStaffRow(String title, List<dynamic> staffList) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Text_Widget(text: title, fontSize: 12),
              sizedBoxWT15,
              Expanded(
                child: Container(
                  height: 33,
                  decoration: BoxDecoration(
                    color: whiteFAFA,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6),
                    child: Text_Widget(
                      text: staffList
                          .map((e) => e is Map
                              ? (e['name'] ?? e['NAME'] ?? '')
                              : e.toString())
                          .join(', '),
                      fontSize: 14,
                      fontweight: wt500,
                      color: black0000,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildInfoItem({
  required String icon,
  required String label,
  String? value,
  required double width,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: 20),
    child: Row(
      children: [
        Image.asset(
          icon,
          height: width / 64,
          width: width / 64,
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (value != null) ...[
          const SizedBox(width: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: whiteFAFA,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    ),
  );
}
