import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/RouteScreen_BM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../Models/calss.dart';
import '../../Providers/branch_manager_provider.dart';
import 'branchRouteScreen_BM.dart';

class BranchRouteScreenBm extends StatelessWidget {
  const BranchRouteScreenBm({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BranchManagerProvider>(
      builder: (context, brancPro, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          if (brancPro.isLoadingRoutes) return;
                          brancPro.changeRouteTab(0);
                          brancPro.fetchRoutesBm();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: brancPro.selectedRouteTabIndex == 0
                                ? blue3598
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Routes",
                              style: TextStyle(
                                color: brancPro.selectedRouteTabIndex == 0
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          if (brancPro.isLoadingExecutives) return;
                          brancPro.changeRouteTab(1);
                          brancPro.fetchExecutivesBm();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: brancPro.selectedRouteTabIndex == 1
                                ? blue3598
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Executives",
                              style: TextStyle(
                                color: brancPro.selectedRouteTabIndex == 1
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),


              // Tab Content
              Expanded(
                child: brancPro.selectedRouteTabIndex == 0
                    ? const RouteList()
                    : const ExecutiveList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
class RouteList extends StatelessWidget {
  const RouteList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Consumer<BranchManagerProvider>(
        builder: (context111, brancPro, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Container(
          margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: whiteEBEB)),
          child: Consumer<MainProvider>(builder: (context, value, child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: whiteF3F3,
                                spreadRadius: 0.5,
                                blurRadius: 1.2,
                                offset: Offset(1, 1),
                              )
                            ],
                            border: Border.all(color: whiteEBEB)),
                        child: Column(
                          children: [
                             GestureDetector(
                               onTap: () => brancPro.setRouteFilter('ALL'),
                               behavior: HitTestBehavior.opaque,
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Text_Widget(
                                     text: 'Total Routes',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedRouteFilter == 'ALL' ? FontWeight.bold : wt500,
                                     color: black0000,
                                   ),
                                   Text_Widget(
                                     text: '${brancPro.totalRoutes}',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedRouteFilter == 'ALL' ? FontWeight.bold : wt500,
                                     color: black0000,
                                   ),
                                 ],
                               ),
                             ),
                             sizedBoxHT11,
                             GestureDetector(
                               onTap: () => brancPro.setRouteFilter('CLOSED'),
                               behavior: HitTestBehavior.opaque,
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Text_Widget(
                                     text: 'Closed',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedRouteFilter == 'CLOSED' ? FontWeight.bold : wt500,
                                     color: greenB315,
                                   ),
                                   Text_Widget(
                                     text: '${brancPro.closedRoutesCount}',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedRouteFilter == 'CLOSED' ? FontWeight.bold : wt500,
                                     color: greenB315,
                                   ),
                                 ],
                               ),
                             ),
                             sizedBoxHT11,
                             GestureDetector(
                               onTap: () => brancPro.setRouteFilter('PENDING'),
                               behavior: HitTestBehavior.opaque,
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Text_Widget(
                                     text: 'Pending',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedRouteFilter == 'PENDING' ? FontWeight.bold : wt500,
                                     color: orange9500,
                                   ),
                                   Text_Widget(
                                     text: '${brancPro.pendingRoutesCount}',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedRouteFilter == 'PENDING' ? FontWeight.bold : wt500,
                                     color: orange9500,
                                   ),
                                 ],
                               ),
                             )
                          ],
                        ),
                      )),

                    ],
                  ),
                  sizedBoxHT15,
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: whiteEBEB),
                    ),
                    child: Consumer<BranchManagerProvider>(
                      builder: (context, provider, child) {
                        return TextField(
                          controller: provider.searchControllerRoute,
                          onChanged: (value) {
                            provider.filterRoutes(value);
                          },
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 12, right: 8),
                              child: Icon(Icons.search, color: Colors.grey[500], size: 20),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 35,
                              minHeight: 35,
                            ),
                            suffixIcon: provider.filteredRoutes.length != provider.routeListBm.length
                                ? IconButton(
                              icon: const Icon(Icons.close, color: Colors.grey, size: 18),
                              onPressed: () {
                                provider.clearRouteSearch();
                              },
                            )
                                : null,
                            hintText: "Search Route",
                            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.only(top: 12, bottom: 12),
                          ),
                        );
                      },
                    ),
                  ),


                  sizedBoxHT15,
                  brancPro.isLoadingRoutes
                      ? const Center(
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 10),
                        Text("Fetching routes..."),
                      ],
                    ),
                  )
                      : brancPro.filteredRoutes.isEmpty
                      ? const Text('No routes')
                      :
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: brancPro.filteredRoutes.length,
                    itemBuilder: (context, index) {
                      RouteClassBm route = brancPro.filteredRoutes[index];
                      return InkWell(
                        onTap: () {
                          brancPro.fetchCurrentStockStatusRoute(route.routeId);
                          brancPro.getExcessShortageData(route.routeId);
                          // provider.showRouteWiseStorageStatusScreen();
                          callNext(CurrentStatusScreenBm(from: "route",), context);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: whiteEBEB)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: SizedBox(
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: blueF3FF,
                                        child: Image.asset(
                                          'assets/icons/route-03New.png',
                                          width: 15,
                                        ),
                                        radius: 15,
                                      ),
                                      sizedBoxWT5,
                                      Text_Widget(
                                        text: 'Route - ${route.routeNo}',
                                        fontSize: font14,
                                        fontweight: wt500,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Builder(
                                builder: (context) {
                                  int pendingCount = brancPro.routePendingCount[route.routeNo] ?? 0;
                                  int closedCount = brancPro.routeClosedCount[route.routeNo] ?? 0;
                                  String displayStatus = '';
                                  Color statusColor = orange9500;
                                  if (pendingCount > 0) {
                                    displayStatus = "Pending";
                                    statusColor = orange9500;
                                  } else if (closedCount > 0) {
                                    displayStatus = "Closed";
                                    statusColor = greenB315;
                                  }
                                  return displayStatus.isEmpty
                                      ? const SizedBox()
                                      : Text_Widget(
                                          text: displayStatus,
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: statusColor,
                                        );
                                }
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  )
                ],
              ),
            );
          }),
        ),
      );
    });
  }
}
class ExecutiveList extends StatelessWidget {
  const ExecutiveList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Consumer<BranchManagerProvider>(
        builder: (context111, brancPro, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Container(
          margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: whiteEBEB)),
          child: Consumer<MainProvider>(builder: (context, value, child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: whiteF3F3,
                                spreadRadius: 0.5,
                                blurRadius: 1.2,
                                offset: Offset(1, 1),
                              )
                            ],
                            border: Border.all(color: whiteEBEB)),
                        child: Column(
                          children: [
                             GestureDetector(
                               onTap: () => brancPro.setExecutiveFilter('ALL'),
                               behavior: HitTestBehavior.opaque,
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Text_Widget(
                                     text: 'Total Executive',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedExecutiveFilter == 'ALL' ? FontWeight.bold : wt500,
                                     color: black0000,
                                   ),
                                   Text_Widget(
                                     text: '${brancPro.totalExecutives}',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedExecutiveFilter == 'ALL' ? FontWeight.bold : wt500,
                                     color: black0000,
                                   ),
                                 ],
                               ),
                             ),
                             sizedBoxHT11,
                             GestureDetector(
                               onTap: () => brancPro.setExecutiveFilter('CLOSED'),
                               behavior: HitTestBehavior.opaque,
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Text_Widget(
                                     text: 'Closed',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedExecutiveFilter == 'CLOSED' ? FontWeight.bold : wt500,
                                     color: greenB315,
                                   ),
                                   Text_Widget(
                                     text: '${brancPro.closedExecutivesCount}',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedExecutiveFilter == 'CLOSED' ? FontWeight.bold : wt500,
                                     color: greenB315,
                                   ),
                                 ],
                               ),
                             ),
                             sizedBoxHT11,
                             GestureDetector(
                               onTap: () => brancPro.setExecutiveFilter('PENDING'),
                               behavior: HitTestBehavior.opaque,
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Text_Widget(
                                     text: 'Pending',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedExecutiveFilter == 'PENDING' ? FontWeight.bold : wt500,
                                     color: orange9500,
                                   ),
                                   Text_Widget(
                                     text: '${brancPro.pendingExecutivesCount}',
                                     fontSize: font15,
                                     fontweight: brancPro.selectedExecutiveFilter == 'PENDING' ? FontWeight.bold : wt500,
                                     color: orange9500,
                                   ),
                                 ],
                               ),
                             )
                          ],
                        ),
                      )),

                    ],
                  ),
                  sizedBoxHT15,
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: whiteEBEB),
                    ),
                    child: Consumer<BranchManagerProvider>(
                      builder: (context, provider, child) {
                        return TextField(
                          controller: provider.searchControllerExecutive,
                          onChanged: (value) {
                            provider.filterExecutives(value);
                          },
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 12, right: 8),
                              child: Icon(Icons.search, color: Colors.grey[500], size: 20),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 35,
                              minHeight: 35,
                            ),
                            suffixIcon: provider.filteredExecutives.length != provider.executiveListBm.length
                                ? IconButton(
                              icon: const Icon(Icons.close, color: Colors.grey, size: 18),
                              onPressed: () {
                                provider.clearExecutiveSearch();
                              },
                            )
                                : null,
                            hintText: "Search Executive",
                            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.only(top: 12, bottom: 12),
                          ),
                        );
                      },
                    ),
                  ),


                  sizedBoxHT15,
                  brancPro.isLoadingExecutives
                      ? const Center(
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 10),
                        Text("Fetching Executive..."),
                      ],
                    ),
                  )
                      : brancPro.filteredExecutives.isEmpty
                      ? const Text('No Executive')
                      :
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: brancPro.filteredExecutives.length,
                    itemBuilder: (context, index) {
                      ExecutiveClassBm exe = brancPro.filteredExecutives[index];
                      return InkWell(
                        onTap: () {
                          // brancPro.fetchCurrentStockStatusRoute(route.routeId);
                          // brancPro.getExcessShortageData(route.routeId);
                          // // provider.showRouteWiseStorageStatusScreen();
                          // callNext(CurrentStatusScreenBm(from: "route",), context);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: whiteEBEB)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: SizedBox(
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: blueF3FF,
                                        child: Image.asset(
                                          "assets/images/salesExecutiveIcon.png",
                                          width: 15,
                                        ),
                                        radius: 15,
                                      ),
                                      sizedBoxWT5,
                                      Text_Widget(
                                        text: exe.staffName,
                                        fontSize: font14,
                                        fontweight: wt500,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Builder(
                                builder: (context) {
                                  int pendingCount = brancPro.executivePendingCount[exe.staffId] ?? 0;
                                  int closedCount = brancPro.executiveClosedCount[exe.staffId] ?? 0;
                                  String displayStatus = '';
                                  Color statusColor = orange9500;
                                  if (pendingCount > 0) {
                                    displayStatus = "Pending";
                                    statusColor = orange9500;
                                  } else if (closedCount > 0) {
                                    displayStatus = "Closed";
                                    statusColor = greenB315;
                                  }
                                  return displayStatus.isEmpty
                                      ? const SizedBox()
                                      : Text_Widget(
                                          text: displayStatus,
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: statusColor,
                                        );
                                }
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  )
                ],
              ),
            );
          }),
        ),
      );
    });
  }
}



class BranchRouteScreenGM extends StatelessWidget {
  const BranchRouteScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BranchManagerProvider>(
      builder: (context, brancPro, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              const SizedBox(height: 20),
              Consumer<MainProvider>(
                builder: (context, regionProvider, child) {
                  if (regionProvider.isLoadingRegions) {
                    return Container(
                      height: 50,
                      margin: EdgeInsets.symmetric(horizontal: 30),
                      alignment: Alignment.center,
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (regionProvider.regions.isEmpty) {
                    return Text("no region");
                  }

                  return Container(
                    height: 50,
                    margin: EdgeInsets.symmetric(horizontal: 30),
                    width: double.infinity,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Wrap(
                        spacing: 10.0,
                        runSpacing: 8.0,
                        alignment: WrapAlignment.start,
                        children: regionProvider.regions.map((region) {
                          final isSelected = brancPro.selectedRegionNameForRouteExec == region["name"];

                          return InkWell(
                            onTap: () async {
                              brancPro.selectRegionForRouteExec(
                                region["name"]!,
                                region["id"]!,
                              );
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected ? blue3F9D : whiteFFFF,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isSelected ? blue3F9D : grey5454.withOpacity(0.3),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Text(
                                    region["name"]!,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: isSelected ? whiteFFFF : grey5454,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: Image.asset(
                                    "assets/images/location.png",
                                    color: isSelected ? blue3F9D : black1111,
                                    height: 14,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          if (brancPro.isLoadingRoutes) return;
                          brancPro.changeRouteTab(0);
                          brancPro.fetchRoutesGM();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: brancPro.selectedRouteTabIndex == 0
                                ? blue3598
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Routes",
                              style: TextStyle(
                                color: brancPro.selectedRouteTabIndex == 0
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          if (brancPro.isLoadingExecutives) return;
                          brancPro.changeRouteTab(1);
                          brancPro.fetchExecutivesGM();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: brancPro.selectedRouteTabIndex == 1
                                ? blue3598
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Executives",
                              style: TextStyle(
                                color: brancPro.selectedRouteTabIndex == 1
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),


              // Tab Content
              Expanded(
                child: brancPro.selectedRouteTabIndex == 0
                    ? const RouteListGM()
                    : const ExecutiveListGM(),
              ),
            ],
          ),
        );
      },
    );
  }
}
class RouteListGM extends StatelessWidget {
  const RouteListGM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Consumer<BranchManagerProvider>(
        builder: (context111, brancPro, child) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Consumer<MainProvider>(builder: (context, value, child) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child: Container(
                                padding:
                                EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: whiteF3F3,
                                        spreadRadius: 0.5,
                                        blurRadius: 1.2,
                                        offset: Offset(1, 1),
                                      )
                                    ],
                                    border: Border.all(color: whiteEBEB)),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Total Routes',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: black0000,
                                        ),
                                        Text_Widget(
                                          text: '${brancPro.totalRoutes}',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: black0000,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT11,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Closed',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: greenB315,
                                        ),
                                        Text_Widget(
                                          text: '${brancPro.closedRoutesCount}',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: greenB315,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT11,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Pending',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: orange9500,
                                        ),
                                        Text_Widget(
                                          text: '${brancPro.pendingRoutesCount}',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: orange9500,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )),

                        ],
                      ),
                      sizedBoxHT15,
                      Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: whiteEBEB),
                        ),
                        child: Consumer<BranchManagerProvider>(
                          builder: (context, provider, child) {
                            return TextField(
                              controller: provider.searchControllerRoute,
                              onChanged: (value) {
                                provider.filterRoutes(value);
                              },
                              style: const TextStyle(fontSize: 14),
                              decoration: InputDecoration(
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 12, right: 8),
                                  child: Icon(Icons.search, color: Colors.grey[500], size: 20),
                                ),
                                prefixIconConstraints: const BoxConstraints(
                                  minWidth: 35,
                                  minHeight: 35,
                                ),
                                suffixIcon: provider.filteredRoutes.length != provider.routeListBm.length
                                    ? IconButton(
                                  icon: const Icon(Icons.close, color: Colors.grey, size: 18),
                                  onPressed: () {
                                    provider.clearRouteSearch();
                                  },
                                )
                                    : null,
                                hintText: "Search Route",
                                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.only(top: 12, bottom: 12),
                              ),
                            );
                          },
                        ),
                      ),


                      sizedBoxHT15,
                      brancPro.isLoadingRoutes
                          ? const Center(
                        child: Column(
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 10),
                            Text("Fetching routes..."),
                          ],
                        ),
                      )
                          : brancPro.filteredRoutes.isEmpty
                          ? const Text('No routes')
                          :
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: brancPro.filteredRoutes.length,
                        itemBuilder: (context, index) {
                          RouteClassBm route = brancPro.filteredRoutes[index];
                          return InkWell(
                            onTap: () {
                              brancPro.fetchCurrentStockStatusRoute(route.routeId);
                              brancPro.getExcessShortageData(route.routeId);
                              // provider.showRouteWiseStorageStatusScreen();
                              callNext(CurrentStatusScreenBm(from: "route",), context);
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(vertical: 8),
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: whiteEBEB)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: blueF3FF,
                                            child: Image.asset(
                                              'assets/icons/route-03New.png',
                                              width: 15,
                                            ),
                                            radius: 15,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: 'Route - ${route.routeNo}',
                                            fontSize: font14,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    child: Text_Widget(
                                      text: route.dailyClosing == "YES"
                                          ? "Closed"
                                          : "Pending",
                                      fontSize: font14,
                                      fontweight: wt600,
                                      // Direct color condition
                                      color: route.dailyClosing == "YES"
                                          ? greenB315
                                          : orange9500,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      if (brancPro.hasMoreRoutes)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: brancPro.isLoadingMoreRoutes
                              ? const Center(child: CircularProgressIndicator())
                              : ElevatedButton(
                            onPressed: () {
                              brancPro.fetchRoutesGM(isLoadMore: true);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: blue3598,
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Load More Routes',
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
          );
        });
  }
}
class ExecutiveListGM extends StatelessWidget {
  const ExecutiveListGM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Consumer<BranchManagerProvider>(
        builder: (context111, brancPro, child) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Consumer<MainProvider>(builder: (context, value, child) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child: Container(
                                padding:
                                EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: whiteF3F3,
                                        spreadRadius: 0.5,
                                        blurRadius: 1.2,
                                        offset: Offset(1, 1),
                                      )
                                    ],
                                    border: Border.all(color: whiteEBEB)),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Total Executive',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: black0000,
                                        ),
                                        Text_Widget(
                                          text: '${brancPro.totalExecutives}',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: black0000,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT11,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Closed',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: greenB315,
                                        ),
                                        Text_Widget(
                                          text: '${brancPro.closedExecutivesCount}',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: greenB315,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT11,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Pending',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: orange9500,
                                        ),
                                        Text_Widget(
                                          text: '${brancPro.pendingExecutivesCount}',
                                          fontSize: font15,
                                          fontweight: wt500,
                                          color: orange9500,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )),

                        ],
                      ),
                      sizedBoxHT15,
                      Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: whiteEBEB),
                        ),
                        child: Consumer<BranchManagerProvider>(
                          builder: (context, provider, child) {
                            return TextField(
                              controller: provider.searchControllerExecutive,
                              onChanged: (value) {
                                provider.filterExecutives(value);
                              },
                              style: const TextStyle(fontSize: 14),
                              decoration: InputDecoration(
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 12, right: 8),
                                  child: Icon(Icons.search, color: Colors.grey[500], size: 20),
                                ),
                                prefixIconConstraints: const BoxConstraints(
                                  minWidth: 35,
                                  minHeight: 35,
                                ),
                                suffixIcon: provider.filteredExecutives.length != provider.executiveListBm.length
                                    ? IconButton(
                                  icon: const Icon(Icons.close, color: Colors.grey, size: 18),
                                  onPressed: () {
                                    provider.clearExecutiveSearch();
                                  },
                                )
                                    : null,
                                hintText: "Search Executive",
                                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.only(top: 12, bottom: 12),
                              ),
                            );
                          },
                        ),
                      ),


                      sizedBoxHT15,
                      brancPro.isLoadingExecutives
                          ? const Center(
                        child: Column(
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 10),
                            Text("Fetching Executive..."),
                          ],
                        ),
                      )
                          : brancPro.filteredExecutives.isEmpty
                          ? const Text('No Executive')
                          :
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: brancPro.filteredExecutives.length,
                        itemBuilder: (context, index) {
                          ExecutiveClassBm exe = brancPro.filteredExecutives[index];
                          return InkWell(
                            onTap: () {
                              // brancPro.fetchCurrentStockStatusRoute(route.routeId);
                              // brancPro.getExcessShortageData(route.routeId);
                              // // provider.showRouteWiseStorageStatusScreen();
                              // callNext(CurrentStatusScreenBm(from: "route",), context);
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(vertical: 8),
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: whiteEBEB)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: blueF3FF,
                                            child: Image.asset(
                                              "assets/images/salesExecutiveIcon.png",
                                              width: 15,
                                            ),
                                            radius: 15,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: exe.staffName,
                                            fontSize: font14,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    child: Text_Widget(
                                      text: exe.dailyClosing == "YES"
                                          ? "Closed"
                                          : "Pending",
                                      fontSize: font14,
                                      fontweight: wt600,
                                      // Direct color condition
                                      color: exe.dailyClosing == "YES"
                                          ? greenB315
                                          : orange9500,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      if (brancPro.hasMoreExecutives)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: brancPro.isLoadingMoreExecutives
                              ? const Center(child: CircularProgressIndicator())
                              : ElevatedButton(
                            onPressed: () {
                              brancPro.fetchExecutivesGM(isLoadMore: true);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: blue3598,
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Load More Executives',
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
          );
        });
  }
}
