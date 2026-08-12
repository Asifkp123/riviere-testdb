import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/routeDetailScreen_for_admin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/routeDetailScreenForBM.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import '../../models/adminModels.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

class RouteHomeScreenForAdmin extends StatelessWidget {
  String addedBy;
  RouteHomeScreenForAdmin({required this.addedBy, super.key});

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

    final width = MediaQuery.of(context).size.width;
    final selectedCategory = Provider.of<AdminProvider>(context, listen: false);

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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Routes',
                      fontSize: 22,
                      fontweight: wt500,
                      color: black1111,
                    ),
                    Row(
                      children: [
                        if (adminProvider.hasPermission('routes', 'add'))
                          PrimaryButton_Widget(
                            text: '+ Add Route',
                            width: 150,
                            height: 44,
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
                        sizedBoxWT10,
                        Container(
                          width: width / 8.53,
                          height: 44,
                          padding: const EdgeInsets.fromLTRB(15, 10, 18, 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border.all(color: grey9B9B),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1A000000),
                                offset: Offset(0, 4),
                                blurRadius: 10,
                                spreadRadius: -2,
                              ),
                              BoxShadow(
                                color: Color(0x33000000),
                                offset: Offset(0, 4),
                                blurRadius: 10,
                                spreadRadius: -2,
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: adminProvider.searchRouteController,
                            onChanged: (value) {
                              adminProvider.searchRoutes(
                                  value); // Call search function on text change
                            },
                            textAlign: TextAlign.start,
                            textAlignVertical: TextAlignVertical.center,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 10),
                              hintText: "Search here",
                              hintStyle: TextStyle(color: grey5454),
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.search, color: black1111),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT10,
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x1A000000),
                        offset: Offset(1, 4),
                        blurRadius: 15,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Region Buttons Section
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: CustomDropdownWidget(
                          title: '',
                          height: 50,
                          showTitle: false,
                          borderColor: grey9B9B,
                          borderRadius: 30,
                          width: 250,
                          label: 'Select Region',
                          textColor: grey5454,
                          fontSize: 12,
                          fontWeight: wt400,
                          selectedValue: adminProvider.selectedRegions == 'All'
                              ? null
                              : adminProvider.selectedRegions,
                          onChanged: (val) async {
                            final selectedName = val == 'All' ? 'All' : val!;
                            print(
                                "🔍 Region filter applied: $selectedName - Fetching routes...");
                            adminProvider.clearRoutePagination();
                            adminProvider.setSelectedLocRegions(selectedName, context);
                            adminProvider.setSelectedRouteForRoutes('Route');
                            adminProvider.routeNumberController.clear();
                            await adminController.fetchRoutesByRegion(selectedName);
                            await adminProvider.fetchAdminRoutes();
                            print("✅ Routes fetched successfully");
                          },
                          items: [
                            'All',
                            ...adminProvider.allRegionsList
                                .map((e) => e.regionName ?? '')
                                .where((e) => e.isNotEmpty && e != 'All')
                                .toSet()
                                .toList(),
                          ],
                          showShadow: true,
                        ),
                      ),
                      sizedBoxWT10,
                      Builder(
                        builder: (context1) {
                          final isRegionSelected = adminProvider.selectedRegions != 'All' &&
                              adminProvider.selectedRegions.isNotEmpty;

                          // if (isRegionSelected && adminController.routeNumbersList.isEmpty && !adminController.isRoutesLoading) {
                          //   WidgetsBinding.instance.addPostFrameCallback((_) {
                          //     adminController.fetchRoutesByRegion(adminProvider.selectedRegions);
                          //   });
                          // }
                          
                          return AbsorbPointer(
                            absorbing: !isRegionSelected,
                            child: SizedBox(
                              width: 210,
                              height: 50,
                              child: CustomAutocompleteForRoute(
                                controller: adminProvider.routeNumberController,
                                key: ValueKey('${adminProvider.selectedRegions}_$isRegionSelected'),
                                showTitle: false,
                                title: "",
                                hintText: "Select Routes",
                                hintTextSize: 12,
                                options: adminController.routeNumbersList,
                                onSelected: (String? selection) {
                                  if (selection != null) {
                                    adminProvider.setSelectedRouteForRoutes(selection);
                                  }
                                },
                                onChanged: (value) {
                                  if (value.isEmpty) {
                                    adminProvider.clearServiceRequestRoute('Route');
                                    adminProvider.routeNumberController.clear();
                                  }
                                },
                                borderRadius: 30,
                                borderColor: isRegionSelected ? grey9B9B : Colors.grey[300],
                                backgroundColor: isRegionSelected ? Colors.white : Colors.grey[100],
                                showShadow: isRegionSelected,
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxWT10,
                      InkWell(
                        onTap: () async {
                          adminProvider.clearRoutePagination();
                          await adminProvider.fetchAdminRoutes();
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: blue3598,
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: const Icon(Icons.replay, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Expanded(
                  child: abuDhabiContent(context, addedBy),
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
                                  if (value.hasPermission('routes', 'delete'))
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
                                              // TextButton(
                                              //   onPressed: () {
                                              //     value.deleteRoute(
                                              //         routeData.routID, context);
                                              //     back(context);
                                              //   },
                                              //   child: const Text('Delete'),
                                              // ),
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
                                  // InkWell(
                                  //   onTap: () {
                                  //     value.routeDetailsForEditing(
                                  //         routeData.routID);
                                  //     callNext(
                                  //       AddRoutesScreen(
                                  //         addedBy: addedBy,
                                  //         from: "edit",
                                  //         routeId: routeData.routID,
                                  //       ),
                                  //       context,
                                  //     );
                                  //   },
                                  //   child: const Icon(
                                  //     Icons.edit,
                                  //     color: Colors.blue,
                                  //     size: 25,
                                  //   ),
                                  // ),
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
