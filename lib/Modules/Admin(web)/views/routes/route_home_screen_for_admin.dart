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

class RouteHomeScreenForAdmin extends StatefulWidget {
  final String addedBy;
  const RouteHomeScreenForAdmin({required this.addedBy, super.key});

  @override
  State<RouteHomeScreenForAdmin> createState() => _RouteHomeScreenForAdminState();
}

class _RouteHomeScreenForAdminState extends State<RouteHomeScreenForAdmin> {
  AdminFilterModel? appliedFilters;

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
    adminProvider.searchRouteController.clear();
    adminProvider.routeNumberController.clear();
    adminProvider.setSelectedLocRegions('All', context);
    adminProvider.setSelectedRouteForRoutes('Route');
    adminProvider.clearRoutePagination();
    await adminController.fetchRoutesByRegion('All');
    await adminProvider.fetchAdminRoutes();
  }

  // ─── Helper: _performSearch ───
  void _performSearch(AdminProvider adminProvider) {
    adminProvider.searchRoutes(adminProvider.searchRouteController.text);
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider adminProvider,
    AdminWebProvider adminController,
  ) async {
    final regionNames = adminProvider.allRegionsList
        .map((e) => e.regionName ?? '')
        .where((e) => e.isNotEmpty && e != 'All')
        .toSet()
        .toList();
    final regions = ['All', ...regionNames];

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters,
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
            ...adminController.routeNumbersList,
          ],
          onGetRoutesByRegion: (region) {
            final sel = (region == null || region == 'All') ? 'All' : region;
            return [
              'All',
              ...adminProvider.getRouteNumbers(context, sel),
            ];
          },
          onRegionChanged: (region) async {
            final sel = (region == null || region == 'All') ? 'All' : region;
            adminProvider.setSelectedLocRegions(sel, context);
            await adminController.fetchRoutesByRegion(sel);
          },
          onRouteChange: (route) async {
            final sel = (route == null || route == 'All') ? 'Route' : route;
            adminProvider.setSelectedRouteForRoutes(sel);
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      final selectedReg = (result.region != null && result.region != 'All')
          ? result.region!
          : 'All';
      final selectedRoute = (result.route != null && result.route != 'All')
          ? result.route!
          : 'Route';

      adminProvider.clearRoutePagination();
      adminProvider.setSelectedLocRegions(selectedReg, context);
      adminProvider.setSelectedRouteForRoutes(selectedRoute);
      if (selectedRoute != 'Route') {
        adminProvider.routeNumberController.text = selectedRoute;
      } else {
        adminProvider.routeNumberController.clear();
      }

      await adminController.fetchRoutesByRegion(selectedReg);
      await adminProvider.fetchAdminRoutes();
    }
  }

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);

    // Load all routes on screen init - only if filter is active
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (adminProvider.selectedRouteNoForReport != 'All' &&
          adminProvider.selectedRouteNoForReport != 'Route' &&
          adminProvider.selectedRouteNoForReport.isNotEmpty) {
        adminProvider.routeNumberController.text = adminProvider.selectedRouteNoForReport;
      } else {
        adminProvider.routeNumberController.clear();
      }
      if (adminProvider.isRouteFilterActive &&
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
                          CustomSearchFieldForReports(
                            controller: adminProvider.searchRouteController,
                            width: 250,
                            hintText: 'Search here',
                            onChanged: (value) {
                              adminProvider.searchRoutes(value);
                            },
                            onSubmitted: (value) {
                              adminProvider.searchRoutes(value);
                            },
                          ),
                          const SizedBox(width: 10),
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
                  child: abuDhabiContent(context, widget.addedBy),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

Widget abuDhabiContent(BuildContext context, String addedBy,
    {VoidCallback? onScrollEnd}) {
  final width = MediaQuery.of(context).size.width;

  final DateTime day = DateTime.now();
  final DateTime firstDate = DateTime(day.year, day.month, day.day);
  final DateTime endDate =
      firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

  return Consumer2<AdminProvider, DashboardScreenProviderForAdmin>(
    builder: (context56, value, provider, child) {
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

      return NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification.metrics.pixels >=
              scrollNotification.metrics.maxScrollExtent - 200) {
            final adminProvider =
                Provider.of<AdminProvider>(context, listen: false);
            // ✅ All 3 guards — no duplicate fetch
            if (!adminProvider.isLoadingRoutes &&
                !adminProvider.isFetchingMore &&
                adminProvider.hasMoreRoutes) {
              adminProvider.fetchNextRoutes();
            }
          }
          return false;
        },
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: value.filteradminViewRoutesList.length +
              ((value.isFetchingMore || value.hasMoreRoutes) ? 1 : 0),
          cacheExtent: 3000,
          itemBuilder: (context, index) {
            // ✅ Show loading indicator at the bottom
            if (index == value.filteradminViewRoutesList.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final routeData = value.filteradminViewRoutesList[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () async {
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
                      "Selected route: \${provider.selectedRoute?.routeName}, showRouteDetail: \${provider.showRouteDetail}");
                  adminWebProvider.setRegionId = routeData.regionID;
                  log("Selected Route: \${routeData.routeNo}, Region: \${routeData.regionID}");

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
      );
    },
  );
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
