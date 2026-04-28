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
import '../../widgets/custom_dropdown_widget.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';

class RouteHomeScreenForAdmin extends StatelessWidget {
  String addedBy;
  RouteHomeScreenForAdmin({required this.addedBy, super.key});

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);

    // adminProvider.getRouteDetails();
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
          child: Consumer<AdminProvider>(
              builder: (context2, adminProvider, child) {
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
                      // Expanded(
                      //   child: Container(
                      //     height: 80,
                      //     padding: const EdgeInsets.all(16),
                      //     child: Consumer<AdminProvider>(
                      //       builder: (context456, value, child) {
                      //         final selectedRegion = value.selectedRegions;
                      //         var width = MediaQuery.of(context).size.width;
                      //
                      //         return Row(
                      //           children: [
                      //             /// ✅ "All" Button
                      //             Padding(
                      //               padding: EdgeInsets.only(right: width / 80),
                      //               child: InkWell(
                      //                 onTap: () async {
                      //                   value.setSelectedLocRegions("All", context);
                      //                   await value.fetchAdminRoutes();
                      //                 },
                      //                 child: Container(
                      //                   height: 41,
                      //                   padding: EdgeInsets.symmetric(horizontal: width / 80),
                      //                   decoration: BoxDecoration(
                      //                     borderRadius: BorderRadius.circular(30),
                      //                     boxShadow: const [
                      //                       BoxShadow(
                      //                         color: Color(0x1A000000),
                      //                         offset: Offset(0, 4),
                      //                         blurRadius: 10,
                      //                         spreadRadius: -2,
                      //                       ),
                      //                       BoxShadow(
                      //                         color: Color(0x33000000),
                      //                         offset: Offset(0, 4),
                      //                         blurRadius: 10,
                      //                         spreadRadius: -2,
                      //                       ),
                      //                     ],
                      //                     border: Border.all(
                      //                       color: selectedRegion == "All" ? blue3F9D : grey9B9B,
                      //                       width: 1,
                      //                     ),
                      //                     color: selectedRegion == "All" ? blue3F9D : whiteFFFF,
                      //                   ),
                      //                   child: Center(
                      //                     child: Row(
                      //                       children: [
                      //                         Text(
                      //                           "All",
                      //                           style: GoogleFonts.poppins(
                      //                             fontSize: 15,
                      //                             color: selectedRegion == "All" ? whiteFFFF : grey5454,
                      //                             fontWeight: wt400,
                      //                           ),
                      //                         ),
                      //                         const SizedBox(width: 8),
                      //                         Visibility(
                      //                           visible: selectedRegion == "All",
                      //                           child: Container(
                      //                             width: width / 41.23,
                      //                             height: 22,
                      //                             padding: const EdgeInsets.symmetric(horizontal: 2),
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(18),
                      //                               color: const Color(0x26FFFFFF),
                      //                             ),
                      //                             child: Center(
                      //                               child: Text(
                      //                                 '${value.routeDocCount}',
                      //                                 style: GoogleFonts.poppins(
                      //                                   fontSize: 15,
                      //                                   color: whiteFFFF,
                      //                                   fontWeight: wt400,
                      //                                 ),
                      //                               ),
                      //                             ),
                      //                           ),
                      //                         ),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ),
                      //             ),
                      //
                      //             /// ✅ Dynamic Region Buttons
                      //             Expanded(
                      //               child: ListView.builder(
                      //                 scrollDirection: Axis.horizontal,
                      //                 itemCount: value.allRegionsList.length,
                      //                 itemBuilder: (context, index) {
                      //                   final item = value.allRegionsList[index];
                      //                   final bool isSelected = selectedRegion == item.regionName;
                      //
                      //                   return Padding(
                      //                     padding: EdgeInsets.only(right: width / 80),
                      //                     child: InkWell(
                      //                       onTap: () async {
                      //                         value.clearRoutePagination();
                      //                         value.setSelectedLocRegions(item.regionName, context);
                      //                         await value.fetchAdminRoutes();
                      //                       },
                      //                       child: Container(
                      //                         height: 41,
                      //                         padding: EdgeInsets.symmetric(horizontal: width / 80),
                      //                         decoration: BoxDecoration(
                      //                           borderRadius: BorderRadius.circular(30),
                      //                           boxShadow: const [
                      //                             BoxShadow(
                      //                               color: Color(0x1A000000),
                      //                               offset: Offset(0, 4),
                      //                               blurRadius: 10,
                      //                               spreadRadius: -2,
                      //                             ),
                      //                             BoxShadow(
                      //                               color: Color(0x33000000),
                      //                               offset: Offset(0, 4),
                      //                               blurRadius: 10,
                      //                               spreadRadius: -2,
                      //                             ),
                      //                           ],
                      //                           border: Border.all(
                      //                             color: isSelected ? blue3F9D : grey9B9B,
                      //                             width: 1,
                      //                           ),
                      //                           color: isSelected ? blue3F9D : whiteFFFF,
                      //                         ),
                      //                         child: Center(
                      //                           child: Row(
                      //                             children: [
                      //                               Text(
                      //                                 item.regionName,
                      //                                 style: GoogleFonts.poppins(
                      //                                   fontSize: 15,
                      //                                   color: isSelected ? whiteFFFF : grey5454,
                      //                                   fontWeight: wt400,
                      //                                 ),
                      //                               ),
                      //                               if (isSelected) ...[
                      //                                 const SizedBox(width: 8),
                      //                                 Container(
                      //                                   width: width / 41.23,
                      //                                   height: 22,
                      //                                   padding: const EdgeInsets.symmetric(horizontal: 2),
                      //                                   decoration: BoxDecoration(
                      //                                     borderRadius: BorderRadius.circular(18),
                      //                                     color: const Color(0x26FFFFFF),
                      //                                   ),
                      //                                   child: Center(
                      //                                     child: Text(
                      //                                       item.routesCount,
                      //                                       style: GoogleFonts.poppins(
                      //                                         fontSize: 15,
                      //                                         color: whiteFFFF,
                      //                                         fontWeight: wt400,
                      //                                       ),
                      //                                     ),
                      //                                   ),
                      //                                 ),
                      //                               ]
                      //                             ],
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   );
                      //                 },
                      //               ),
                      //             ),
                      //           ],
                      //         );
                      //       },
                      //     ),
                      //   ),
                      // ),
                      SizedBox(
                        width: 250,
                        height: 45,
                        child: CustomDropdownWidget(
                          title: '',
                          height: 45,
                          showTitle: false,
                          borderColor: grey9B9B,
                          borderRadius: 30,
                          width: 250,
                          label: 'Select Region',
                          textColor: grey5454,
                          fontSize: 12,
                          fontWeight: wt400,
                          selectedValue: adminProvider.selectedRegions,
                          onChanged: (val) async {
                            // ✅ Routes are fetched ONLY when user selects a region (filter applied)
                            print(
                                "🔍 Region filter applied: $val - Fetching routes...");
                            adminProvider.clearRoutePagination();
                            adminProvider.setSelectedLocRegions(val!, context);
                            await adminProvider.fetchAdminRoutes();
                            print("✅ Routes fetched successfully");
                          },
                          items: () {
                            print(
                                "🔵 allRegionsList length: ${adminProvider.allRegionsList.length}");
                            print(
                                "🔵 allRegionsList data: ${adminProvider.allRegionsList.map((e) => e.regionName).toList()}");
                            return adminProvider.allRegionsList
                                .map((e) => e.regionName ?? '')
                                .toList();
                          }(),
                          showShadow: true,
                        ),
                      ),
                      sizedBoxWT10,
                      CustomDropdownButton(
                        height: 45,
                        width: 110,
                        key: ValueKey(adminProvider.selectedRegions),
                        initialValue: adminProvider.selectedRouteNoForReport,
                        onChanged: (v) => adminProvider
                            .setSelectedRouteForRoutes(v ?? 'Route'),
                        hintText: "Route",
                        options: adminProvider.getRoutesByRegion(
                            context, adminProvider.selectedRegions),
                        onSelected: (String? selection) {
                          if (selection != null) {
                            adminProvider.setSelectedRouteForRoutes(selection);
                          }
                        },
                      ),
                      // Consumer<AdminProvider>(
                      //     builder: (context, value, child) {
                      //     return SizedBox(
                      //       width: 210,
                      //       height: 50,// Adjust width as needed
                      //       child: CustomAutocomplete(
                      //         key: ValueKey(
                      //             value.selectedRegions),
                      //       onChanged: (val) {
                      //      if (val == '') {
                      //          value.resetRouteFilter();
                      //               }
                      //          },
                      //         showTitle: false,
                      //         title: "",
                      //         hintText: "Select Routes",
                      //         hintTextSize: 16,
                      //         options: value.getRoutesByRegion(
                      //             context,
                      //             value.selectedRegions),
                      //         onSelected: (String? selection) {
                      //           if (selection != null) {
                      //             value.filterWithRouteNo(
                      //                 selection);
                      //             print('Selected Route: $selection');
                      //           }
                      //         },
                      //         borderRadius: 30,
                      //         borderColor: grey9B9B,
                      //         showShadow: true,
                      //       ),
                      //     );
                      //   }
                      // ),
                      sizedBoxWT10,
                      InkWell(
                        onTap: () {
                          adminProvider
                              .deleteRoutesByRegion("1767778309532000");
                          // adminProvider.resetAllFilters(context);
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

                // allRegionsList
                sizedBoxHT10,
                Expanded(
                  child: abuDhabiContent(context, addedBy),
                ),
                Consumer<AdminProvider>(
                  builder: (context, va, _) {
                    if (va.routeDocCount <= 0) {
                      return SizedBox();
                    }
                    int totalPages =
                        (va.routeDocCount / va.routePageSize).ceil();
                    if (totalPages < 1) totalPages = 1;
                    int startPage =
                        (va.routeCurrentPageIndex - 4).clamp(1, totalPages);
                    int endPage = (startPage + 9).clamp(startPage, totalPages);

                    return Container(
                      width: width,
                      height: 60,
                      padding: EdgeInsets.only(left: width / 185),
                      decoration: BoxDecoration(
                        color: clFFFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(0, -4),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: width / 10),
                          Row(
                            children: [
                              SizedBox(
                                height: width / 50,
                                width: width / 50,
                                child: ElevatedButton(
                                  onPressed: va.isLoadingRoutes ||
                                          va.routeCurrentPageIndex <= 0
                                      ? null
                                      : () => va.fetchRoutesAtPage(
                                          va.routeCurrentPageIndex - 1),
                                  style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero),
                                  child: Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    color: cl000000,
                                    size: width / 142.51,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              if (va.isLoadingRoutes)
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: SizedBox(
                                    width: 25,
                                    height: 25,
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              else
                                Row(
                                  children: [
                                    for (int i = startPage; i <= endPage; i++)
                                      InkWell(
                                        onTap: () => va.fetchRoutesAtPage(
                                          i - 1,
                                        ),
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal: width / 350),
                                          padding: EdgeInsets.all(width / 220),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              strokeAlign: 0.5,
                                              color: va.routeCurrentPageIndex +
                                                          1 ==
                                                      i
                                                  ? grey5454
                                                  : Colors.transparent,
                                              width: 0.5,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(5.0),
                                          ),
                                          child: Text(
                                            '$i',
                                            style: TextStyle(
                                              color: va.routeCurrentPageIndex +
                                                          1 ==
                                                      i
                                                  ? cl000000
                                                  : grey5454,
                                              fontSize: width / 125,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              const SizedBox(width: 10),
                              SizedBox(
                                height: width / 50,
                                width: width / 50,
                                child: ElevatedButton(
                                  onPressed: va.isLoadingRoutes ||
                                          (va.routeCurrentPageIndex + 1) >=
                                              totalPages
                                      ? null
                                      : () => va.fetchRoutesAtPage(
                                          va.routeCurrentPageIndex + 1),
                                  style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero),
                                  child: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: cl000000,
                                    size: width / 142.51,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: width / 10),
                        ],
                      ),
                    );
                  },
                )
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(
      BuildContext context, String category, double width, String addedBy) {
    switch (category) {
      case "All":
        return abuDhabiContent(context, addedBy);
      case "Abu Dhabi":
        return abuDhabiContent(context, addedBy);
      case "Dubai":
        return const Text('Dubai');
      case "Sharjah":
        return const Text('Sharjah');
      case "Ajman":
        return const Text('Ajman');
      case "Al Ain":
        return const Text('Al Ain');
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

Widget abuDhabiContent(BuildContext context, String addedBy) {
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

      return ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: value.filteradminViewRoutesList.length,
        cacheExtent: 3000,
        itemBuilder: (context, index) {
          final routeData = value.filteradminViewRoutesList[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              // onTap: () async {
              //   provider.fetchServiceAgreementsForSalesManager(routeData.regionName, routeData.routeNo, firstDate, endDate);
              //   provider.fetchTodayDeliveriesCount(routeData.routeNo, firstDate, endDate);
              //   value.getbuildingsnames(routeData.routeNo, routeData.regionID);
              //   provider.showRouteScreen(routeData);
              //   value.getBuildingDetailsRoutes(
              //       provider.selectedRoute!.routeNo);
              //   value.fetchStaffData(
              //     provider.selectedRoute!.regionID,
              //     provider.selectedRoute!.routeNo,
              //   );
              //   value.selectedFromDateMA!= DateTime.now();
              //   value.selectedToDateMA!= DateTime.now();
              // },
              onTap: () async {
                final managerProvider = Provider.of<SalesManagerMainProvider>(
                    context,
                    listen: false);
                final adminProvider =
                    Provider.of<AdminProvider>(context, listen: false);
                final adminWebProvider =
                    Provider.of<AdminWebProvider>(context, listen: false);
                BranchManagerSalesProvider bmSalesProvider =
                    Provider.of<BranchManagerSalesProvider>(context,
                        listen: false);
                DateTime day = DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate
                    .add(const Duration(hours: 23, seconds: 59, minutes: 59));
                // print("routeid.............."+route.id);
                // print("regioId.............."+regionId);
                // print("routeNumber.............."+route.routeNo);
                bmSalesProvider.fetchProductSalesAmountRoute(
                    regionId: routeData.regionID,
                    regionName: routeData.regionName,
                    routeNumber: routeData.routeNo,
                    startDate: firstDate,
                    endDate: endDate);
                managerProvider.setRouteCurrentDate(day);
                managerProvider.fetchTodayDeliveriesCount(
                    routeData.regionID, routeData.routeNo, firstDate, endDate);

                adminProvider.fetchStaffData(
                    routeData.regionID, routeData.routeNo);
                final today = DateFormat('EEEE').format(day);
                managerProvider.getBuildingsAndFloorsByRouteForAdmin(
                    routeData.routeNo, today, routeData.regionID);
                adminProvider.getBuildingDetailsRoutes(
                  routeData.routeNo,
                );
                bmSalesProvider.setBranchRoute(
                  routeData.routeNo,
                );
                bmSalesProvider.getDashBoardCountAdmin(
                    routeData.routeNo, routeData.regionID);
                provider.showRouteScreen(routeData);
                print(
                    "Selected route: ${provider.selectedRoute?.routeName}, showRouteDetail: ${provider.showRouteDetail}");
                adminWebProvider.setRegionId = routeData.regionID;
                log("Selected Route: ${routeData.routeNo}, Region: ${routeData.regionID}");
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
                              value:
                                  routeData.buildingCountList.length.toString(),
                              width: width,
                            ),
                            _buildInfoItem(
                              icon: 'assets/icons/personWithCircle.png',
                              label: 'Customers',
                              value: routeData.customersCountList.length
                                  .toString(),
                              width: width,
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Delete Route'),
                                        content: const Text(
                                            'Are you sure you want to delete this route?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              value.deleteRoute(
                                                  routeData.routID, context);
                                              back(context);
                                            },
                                            child: const Text('Delete'),
                                          ),
                                          TextButton(
                                            onPressed: () => back(context),
                                            child: const Text('Cancel'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                InkWell(
                                  onTap: () {
                                    value.routeDetailsForEditing(
                                        routeData.routID);
                                    callNext(
                                      AddRoutesScreen(
                                        addedBy: addedBy,
                                        from: "edit",
                                        routeId: routeData.routID,
                                      ),
                                      context,
                                    );
                                  },
                                  child: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                    size: 25,
                                  ),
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
