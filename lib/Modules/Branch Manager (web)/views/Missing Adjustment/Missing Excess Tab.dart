import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../Providers/branch_manager_provider.dart';
import '../../Widgets/Route DropDown.dart';
import 'Widgets/ExcessList.dart';
import 'Widgets/MissingList.dart';

class MissingAdjustmentAndExcessTabBar extends StatelessWidget {
  String routeId;
  String regionId;
  String from;
  MissingAdjustmentAndExcessTabBar(
      {super.key,
      required this.routeId,
      required this.regionId,
      required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            from == "admin" ? back(context) : provider.backMissing();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<BranchManagerProvider>(
              builder: (context58, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;

            return Column(
              children: [
                CustomToggleSwitchForRoute(
                  categories: const ['Missing', 'Excess'],
                  selectedCategory: selectedCategory,
                  onCategorySelected: (category) {
                    if (category == "Missing" && value.isLoadingMissing) return;
                    if (category == "Excess" && value.isLoadingExcess) return;
                    if (category == "Missing") {
                      value.resetShortageToDefault();
                    }
                    value.setRouteCategoryForMissingOrExcessAdjust(category);
                    DateTime firstDate;
                    DateTime endDate;
                    if (value.missingFromDateTime != null && value.missingToDateTime != null) {
                      firstDate = value.missingFromDateTime!;
                      endDate = value.missingToDateTime!;
                    } else {
                      DateTime day = DateTime.now();
                      firstDate = DateTime(day.year, day.month, day.day);
                      endDate = firstDate.add(
                          const Duration(hours: 23, seconds: 59, minutes: 59));
                    }
                    String routeNumber = value.selectedRouteForMiss.isNotEmpty
                        ? value.selectedRouteForMiss
                        : 'All';
                    if (from == "route") {
                      if (category == "Excess") {
                        value.fetchExcessProducts(
                            firstDate, endDate, routeId, routeNumber);
                      } else {
                        value.fetchMissingProducts(
                            firstDate, endDate, routeId, routeNumber, "Pending");
                      }
                    } else if (from == "home") {
                      if (category == "Excess") {
                        value.fetchExcessProductsRegion(
                            firstDate, endDate, regionId, routeNumber);
                      } else {
                        value.fetchMissingProductsRegion(
                            firstDate, endDate, regionId, routeNumber, "Pending");
                      }
                    } else if (from == "admin") {
                      if (category == "Excess") {
                        value.fetchExcessProducts(
                            firstDate, endDate, routeId, routeNumber);
                      } else {
                        value.fetchMissingProducts(
                            firstDate, endDate, routeId, routeNumber, "Pending");
                      }
                    }
                  },
                  onToggleIndexChanged: (index) {
                    value.setPageIndex;
                  },
                ),
                sizedBoxHT15,
                Consumer<BranchManagerProvider>(
                  builder: (context32, salesManagerPro, child) {
                    bool isFiltered = salesManagerPro.selectedRouteForMiss != "All" ||
                        salesManagerPro.missingFromDateTime != null;
                    return Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: TypeAheadField<RoutesForSalesManagerModel>(
                              builder: (context, controller, focusNode) {
                                controller.text =
                                    salesManagerPro.selectedRouteForMiss.isNotEmpty
                                        ? salesManagerPro.selectedRouteForMiss
                                        : '';
                                return TextField(
                                  controller: controller,
                                  focusNode: focusNode,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Route",
                                    hintStyle: GoogleFonts.poppins(
                                      height: 1.4,
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    suffixIcon: const Icon(
                                        Icons.keyboard_arrow_down), // Dropdown icon
                                  ),
                                  onTap: () {
                                    if (controller.text ==
                                        salesManagerPro.selectedRoute) {
                                      controller.clear();
                                    }
                                  },
                                );
                              },
                              constraints: const BoxConstraints(maxHeight: 200),
                              decorationBuilder: (context, child) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: child,
                                );
                              },
                              suggestionsCallback: (pattern) async {
                                return salesManagerPro.salesManagerRoutes
                                    .where((route) => route.routeName
                                        .toLowerCase()
                                        .contains(pattern.toLowerCase()))
                                    .toList();
                              },
                              itemBuilder:
                                  (context, RoutesForSalesManagerModel suggestion) {
                                return ListTile(
                                  title: Text(
                                    suggestion.routeName,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontFamily: "Poppins",
                                      color: Colors.black,
                                    ),
                                  ),
                                );
                              },
                              onSelected: (RoutesForSalesManagerModel suggestion) {
                                // Update the selected route
                                salesManagerPro
                                    .selectRouteNumber(suggestion.routeName);
                                DateTime firstDate;
                                DateTime endDate;
                                if (salesManagerPro.missingFromDateTime != null && salesManagerPro.missingToDateTime != null) {
                                  firstDate = salesManagerPro.missingFromDateTime!;
                                  endDate = salesManagerPro.missingToDateTime!;
                                } else {
                                  DateTime day = DateTime.now();
                                  firstDate = DateTime(day.year, day.month, day.day);
                                  endDate = firstDate.add(const Duration(
                                      hours: 23, minutes: 59, seconds: 59));
                                }

                                if (from == "route") {
                                  if (value
                                          .selectedRouteCategoryForMissingOrExcessAdjust ==
                                      "Missing") {
                                    salesManagerPro.fetchMissingProducts(
                                      firstDate,
                                      endDate,
                                      routeId,
                                      suggestion.routeName,
                                      "Pending",
                                    );
                                  } else {
                                    salesManagerPro.fetchExcessProducts(
                                      firstDate,
                                      endDate,
                                      routeId,
                                      suggestion.routeName,
                                    );
                                  }
                                } else if (from == "home") {
                                  if (value
                                          .selectedRouteCategoryForMissingOrExcessAdjust ==
                                      "Missing") {
                                    salesManagerPro.fetchMissingProductsRegion(
                                      firstDate,
                                      endDate,
                                      regionId,
                                      suggestion.routeName,
                                      "Pending",
                                    );
                                  } else {
                                    salesManagerPro.fetchExcessProductsRegion(
                                      firstDate,
                                      endDate,
                                      regionId,
                                      suggestion.routeName,
                                    );
                                  }
                                }

                                // Close the suggestions after selection to prevent re-selection
                                FocusScope.of(context).unfocus();
                              },
                              emptyBuilder: (context) => const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'No routes found',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Poppins",
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              // Disable multiple selections explicitly
                              hideOnEmpty: true,
                              hideOnError: true,
                              hideOnLoading: true,
                            ),
                          ),
                        ),
                        if (isFiltered) ...[
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              salesManagerPro.clearMissingControllers();
                              salesManagerPro.clearExcessControllers();
                              
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(
                                  const Duration(hours: 23, seconds: 59, minutes: 59));
                              
                              String category = salesManagerPro.selectedRouteCategoryForMissingOrExcessAdjust;
                              String subTab = salesManagerPro.selectedShortageSubTab;
                              
                              if (from == "route") {
                                if (category == "Missing") {
                                  salesManagerPro.fetchMissingCounts(firstDate, endDate, routeId, "All");
                                  salesManagerPro.fetchMissingProducts(firstDate, endDate, routeId, "All", subTab);
                                } else {
                                  salesManagerPro.fetchExcessProducts(firstDate, endDate, routeId, "All");
                                }
                              } else if (from == "home") {
                                if (category == "Missing") {
                                  salesManagerPro.fetchMissingCountsRegion(firstDate, endDate, regionId, "All");
                                  salesManagerPro.fetchMissingProductsRegion(firstDate, endDate, regionId, "All", subTab);
                                } else {
                                  salesManagerPro.fetchExcessProductsRegion(firstDate, endDate, regionId, "All");
                                }
                              } else if (from == "admin") {
                                if (category == "Missing") {
                                  salesManagerPro.fetchMissingProducts(firstDate, endDate, routeId, "All", subTab);
                                } else {
                                  salesManagerPro.fetchExcessProducts(firstDate, endDate, routeId, "All");
                                }
                              }
                            },
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.replay,
                                size: 24,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                _getContentForSelectedCategoryForMissingOrExcess(
                    value.selectedRouteCategoryForMissingOrExcessAdjust,
                    routeId,
                    context,
                    regionId,
                    from)
              ],
            );
          }),
        ));
  }
}

class MissingAdjustmentAndExcessTabBarGM extends StatelessWidget {
  String routeId;
  String regionId;
  String from;
  MissingAdjustmentAndExcessTabBarGM(
      {super.key,
      required this.routeId,
      required this.regionId,
      required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<BranchManagerProvider>(
              builder: (context58, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;

            return Column(
              children: [
                CustomToggleSwitchForRoute(
                  categories: const ['Missing', 'Excess'],
                  selectedCategory: selectedCategory,
                  onCategorySelected: (category) {
                    if (category == "Missing" && value.isLoadingMissing) return;
                    if (category == "Excess" && value.isLoadingExcess) return;
                    if (category == "Missing") {
                      value.resetShortageToDefault();
                    }
                    value.setRouteCategoryForMissingOrExcessAdjust(category);
                    DateTime firstDate;
                    DateTime endDate;
                    if (value.missingFromDateTime != null && value.missingToDateTime != null) {
                      firstDate = value.missingFromDateTime!;
                      endDate = value.missingToDateTime!;
                    } else {
                      DateTime day = DateTime.now();
                      firstDate = DateTime(day.year, day.month, day.day);
                      endDate = firstDate.add(
                          const Duration(hours: 23, seconds: 59, minutes: 59));
                    }
                    String routeNumber = value.selectedRouteForMiss.isNotEmpty
                        ? value.selectedRouteForMiss
                        : 'All';
                    if (from == "route") {
                      if (category == "Excess") {
                        value.fetchExcessProducts(
                            firstDate, endDate, routeId, routeNumber);
                      } else {
                        value.fetchMissingProducts(
                            firstDate, endDate, routeId, routeNumber, "Pending");
                      }
                    } else if (from == "home") {
                      if (category == "Excess") {
                        value.fetchExcessProductsRegion(
                            firstDate, endDate, regionId, routeNumber);
                      } else {
                        value.fetchMissingProductsRegion(
                            firstDate, endDate, regionId, routeNumber, "Pending");
                      }
                    } else if (from == "admin") {
                      if (category == "Excess") {
                        value.fetchExcessProducts(
                            firstDate, endDate, routeId, routeNumber);
                      } else {
                        value.fetchMissingProducts(
                            firstDate, endDate, routeId, routeNumber, "Pending");
                      }
                    }
                  },
                  onToggleIndexChanged: (index) {
                    value.setPageIndex;
                  },
                ),
                sizedBoxHT15,
                Consumer<BranchManagerProvider>(
                  builder: (context32, salesManagerPro, child) {
                    bool isFiltered = salesManagerPro.selectedRouteForMiss != "All" ||
                        salesManagerPro.missingFromDateTime != null;
                    return Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: TypeAheadField<RoutesForSalesManagerModel>(
                              builder: (context, controller, focusNode) {
                                controller.text =
                                    salesManagerPro.selectedRouteForMiss.isNotEmpty
                                        ? salesManagerPro.selectedRouteForMiss
                                        : '';
                                return TextField(
                                  controller: controller,
                                  focusNode: focusNode,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Route",
                                    hintStyle: GoogleFonts.poppins(
                                      height: 1.4,
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    suffixIcon: const Icon(
                                        Icons.keyboard_arrow_down), // Dropdown icon
                                  ),
                                  onTap: () {
                                    if (controller.text ==
                                        salesManagerPro.selectedRoute) {
                                      controller.clear();
                                    }
                                  },
                                );
                              },
                              constraints: const BoxConstraints(maxHeight: 200),
                              decorationBuilder: (context, child) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: child,
                                );
                              },
                              suggestionsCallback: (pattern) async {
                                return salesManagerPro.salesManagerRoutes
                                    .where((route) => route.routeName
                                        .toLowerCase()
                                        .contains(pattern.toLowerCase()))
                                    .toList();
                              },
                              itemBuilder:
                                  (context, RoutesForSalesManagerModel suggestion) {
                                return ListTile(
                                  title: Text(
                                    suggestion.routeName,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontFamily: "Poppins",
                                      color: Colors.black,
                                    ),
                                  ),
                                );
                              },
                              onSelected: (RoutesForSalesManagerModel suggestion) {
                                // Update the selected route
                                salesManagerPro
                                    .selectRouteNumber(suggestion.routeName);
                                DateTime firstDate;
                                DateTime endDate;
                                if (salesManagerPro.missingFromDateTime != null && salesManagerPro.missingToDateTime != null) {
                                  firstDate = salesManagerPro.missingFromDateTime!;
                                  endDate = salesManagerPro.missingToDateTime!;
                                } else {
                                  DateTime day = DateTime.now();
                                  firstDate = DateTime(day.year, day.month, day.day);
                                  endDate = firstDate.add(const Duration(
                                      hours: 23, minutes: 59, seconds: 59));
                                }

                                if (from == "route") {
                                  if (value
                                          .selectedRouteCategoryForMissingOrExcessAdjust ==
                                      "Missing") {
                                    salesManagerPro.fetchMissingProducts(
                                      firstDate,
                                      endDate,
                                      routeId,
                                      suggestion.routeName,
                                      "Pending",
                                    );
                                  } else {
                                    salesManagerPro.fetchExcessProducts(
                                      firstDate,
                                      endDate,
                                      routeId,
                                      suggestion.routeName,
                                    );
                                  }
                                } else if (from == "home") {
                                  if (value
                                          .selectedRouteCategoryForMissingOrExcessAdjust ==
                                      "Missing") {
                                    salesManagerPro.fetchMissingProductsRegion(
                                      firstDate,
                                      endDate,
                                      regionId,
                                      suggestion.routeName,
                                      "Pending",
                                    );
                                  } else {
                                    salesManagerPro.fetchExcessProductsRegion(
                                      firstDate,
                                      endDate,
                                      regionId,
                                      suggestion.routeName,
                                    );
                                  }
                                }

                                // Close the suggestions after selection to prevent re-selection
                                FocusScope.of(context).unfocus();
                              },
                              emptyBuilder: (context) => const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'No routes found',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Poppins",
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              // Disable multiple selections explicitly
                              hideOnEmpty: true,
                              hideOnError: true,
                              hideOnLoading: true,
                            ),
                          ),
                        ),
                        if (isFiltered) ...[
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              salesManagerPro.clearMissingControllers();
                              salesManagerPro.clearExcessControllers();
                              
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(
                                  const Duration(hours: 23, seconds: 59, minutes: 59));
                              
                              String category = salesManagerPro.selectedRouteCategoryForMissingOrExcessAdjust;
                              String subTab = salesManagerPro.selectedShortageSubTab;
                              
                              if (from == "route") {
                                if (category == "Missing") {
                                  salesManagerPro.fetchMissingCounts(firstDate, endDate, routeId, "All");
                                  salesManagerPro.fetchMissingProducts(firstDate, endDate, routeId, "All", subTab);
                                } else {
                                  salesManagerPro.fetchExcessProducts(firstDate, endDate, routeId, "All");
                                }
                              } else if (from == "home") {
                                if (category == "Missing") {
                                  salesManagerPro.fetchMissingCountsRegion(firstDate, endDate, regionId, "All");
                                  salesManagerPro.fetchMissingProductsRegion(firstDate, endDate, regionId, "All", subTab);
                                } else {
                                  salesManagerPro.fetchExcessProductsRegion(firstDate, endDate, regionId, "All");
                                }
                              } else if (from == "admin") {
                                if (category == "Missing") {
                                  salesManagerPro.fetchMissingProducts(firstDate, endDate, routeId, "All", subTab);
                                } else {
                                  salesManagerPro.fetchExcessProducts(firstDate, endDate, routeId, "All");
                                }
                              }
                            },
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.replay,
                                size: 24,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                _getContentForSelectedCategoryForMissingOrExcess(
                    value.selectedRouteCategoryForMissingOrExcessAdjust,
                    routeId,
                    context,
                    regionId,
                    from)
              ],
            );
          }),
        ));
  }
}

class MissingAdjustmentAndExcessTabBarGmHome extends StatelessWidget {
  MissingAdjustmentAndExcessTabBarGmHome({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<BranchManagerProvider>(
              builder: (context58, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;

            return Column(
              children: [
                CustomToggleSwitchForRoute(
                  categories: const ['Missing', 'Excess'],
                  selectedCategory: selectedCategory,
                  onCategorySelected: (category) {
                    if (category == "Missing" && value.isLoadingMissing) return;
                    if (category == "Excess" && value.isLoadingExcess) return;

                    DateTime firstDate;
                    DateTime endDate;
                    if (value.missingFromDateTime != null && value.missingToDateTime != null) {
                      firstDate = value.missingFromDateTime!;
                      endDate = value.missingToDateTime!;
                    } else {
                      DateTime day = DateTime.now();
                      firstDate = DateTime(day.year, day.month, day.day);
                      endDate = firstDate.add(
                          const Duration(hours: 23, seconds: 59, minutes: 59));
                    }
                    String routeNumber = value.selectedRouteForMiss.isNotEmpty
                        ? value.selectedRouteForMiss
                        : 'All';

                    if (category == "Missing") {
                      value.resetShortageToDefault();
                      value.setRouteCategoryForMissingOrExcessAdjust(category);
                      value.fetchMissingProductsGmHome(
                          firstDate, endDate, routeNumber, 'Pending');
                      value.fetchMissingCountsGM(firstDate, endDate, 'All');
                    } else if (category == "Excess") {
                      value.setRouteCategoryForMissingOrExcessAdjust(category);

                      value.fetchExcessProductsGmHome(
                          firstDate, endDate, routeNumber);
                    }
                  },
                  onToggleIndexChanged: (index) {
                    value.setPageIndex;
                  },
                ),
                sizedBoxHT15,
                Consumer<BranchManagerProvider>(
                  builder: (context32, salesManagerPro, child) {
                    bool isFiltered = salesManagerPro.selectedRouteForMiss != "All" ||
                        salesManagerPro.missingFromDateTime != null;
                    return Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: TypeAheadField<RoutesForSalesManagerModel>(
                              builder: (context, controller, focusNode) {
                                controller.text =
                                    salesManagerPro.selectedRouteForMiss.isNotEmpty
                                        ? salesManagerPro.selectedRouteForMiss
                                        : '';
                                return TextField(
                                  controller: controller,
                                  focusNode: focusNode,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Route",
                                    hintStyle: GoogleFonts.poppins(
                                      height: 1.4,
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    suffixIcon: const Icon(Icons.keyboard_arrow_down),
                                  ),
                                  onTap: () {
                                    if (controller.text ==
                                        salesManagerPro.selectedRoute) {
                                      controller.clear();
                                    }
                                  },
                                );
                              },
                              constraints: const BoxConstraints(maxHeight: 200),
                              decorationBuilder: (context, child) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: child,
                                );
                              },
                              suggestionsCallback: (pattern) async {
                                return salesManagerPro.salesManagerRoutes
                                    .where((route) => route.routeName
                                        .toLowerCase()
                                        .contains(pattern.toLowerCase()))
                                    .toList();
                              },
                              itemBuilder:
                                  (context, RoutesForSalesManagerModel suggestion) {
                                return ListTile(
                                  title: Text(
                                    suggestion.routeName,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontFamily: "Poppins",
                                      color: Colors.black,
                                    ),
                                  ),
                                );
                              },
                              onSelected: (RoutesForSalesManagerModel suggestion) {
                                salesManagerPro
                                    .selectRouteNumber(suggestion.routeName);

                                DateTime firstDate;
                                DateTime endDate;
                                if (salesManagerPro.missingFromDateTime != null && salesManagerPro.missingToDateTime != null) {
                                  firstDate = salesManagerPro.missingFromDateTime!;
                                  endDate = salesManagerPro.missingToDateTime!;
                                } else {
                                  DateTime day = DateTime.now();
                                  firstDate = DateTime(day.year, day.month, day.day);
                                  endDate = firstDate.add(const Duration(
                                      hours: 23, minutes: 59, seconds: 59));
                                }

                                if (salesManagerPro
                                        .selectedRouteCategoryForMissingOrExcessAdjust ==
                                    "Missing") {
                                  salesManagerPro.fetchMissingProductsGmHome(
                                    firstDate,
                                    endDate,
                                    suggestion.routeName,
                                    salesManagerPro.selectedShortageSubTab,
                                  );
                                } else {
                                  salesManagerPro.fetchExcessProductsGmHome(
                                    firstDate,
                                    endDate,
                                    suggestion.routeName,
                                  );
                                }

                                FocusScope.of(context).unfocus();
                              },
                              emptyBuilder: (context) => const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'No routes found',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Poppins",
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              hideOnEmpty: true,
                              hideOnError: true,
                              hideOnLoading: true,
                            ),
                          ),
                        ),
                        if (isFiltered) ...[
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              salesManagerPro.clearMissingControllers();
                              salesManagerPro.clearExcessControllers();
                              
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(
                                  const Duration(hours: 23, seconds: 59, minutes: 59));
                              
                              String category = salesManagerPro.selectedRouteCategoryForMissingOrExcessAdjust;
                              String subTab = salesManagerPro.selectedShortageSubTab;
                              
                              if (category == "Missing") {
                                salesManagerPro.fetchMissingProductsGmHome(firstDate, endDate, "All", subTab);
                                salesManagerPro.fetchMissingCountsGM(firstDate, endDate, "All");
                              } else {
                                salesManagerPro.fetchExcessProductsGmHome(firstDate, endDate, "All");
                              }
                            },
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.replay,
                                size: 24,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                _getContentForSelectedCategoryForMissingOrExcessGM(
                  value.selectedRouteCategoryForMissingOrExcessAdjust,
                  context,
                ),
              ],
            );
          }),
        ));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(String category,
    String routeId, BuildContext context, String regionId, String from) {
  switch (category) {
    case "Missing":
      return missingViewScreen(context, routeId, regionId, from);
    case "Excess":
      return excessViewScreen(context, routeId, regionId, from);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcessGM(
  String category,
  BuildContext context,
) {
  switch (category) {
    case "Missing":
      return missingViewScreenGM(
        context,
      );
    case "Excess":
      return excessViewScreenGM(context);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

Widget missingViewScreen(
    BuildContext context, String routeId, String regionId, String from) {
  final value = Provider.of<BranchManagerProvider>(context, listen: false);
  final sales = Provider.of<BranchManagerProvider>(context, listen: false);
  String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 9,
          ),
          child: Row(
            children: [
              SizedBox(
                width: width/5,
                child: Consumer<BranchManagerProvider>(
                    builder: (context44, salesManagerPro, child) {
                  return InkWell(
                    onTap: () {
                      _showDateRangePickerDialog(
                        context,
                        salesManagerPro,
                        "Missing",
                        (DateTime start, DateTime end) {
                          if (from == "route") {
                            salesManagerPro.fetchMissingProducts(
                              start,
                              end,
                              routeId,
                              salesManagerPro.selectedRouteForMiss,
                              salesManagerPro.selectedShortageSubTab,
                            );
                          } else if (from == "home") {
                            salesManagerPro.fetchMissingProductsRegion(
                              start,
                              end,
                              regionId,
                              salesManagerPro.selectedRouteForMiss,
                              salesManagerPro.selectedShortageSubTab,
                            );
                          }
                        },
                      );
                    },
                    child: Container(
                      height: height / 17.5,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                              text: salesManagerPro.missingFromDate.isNotEmpty &&
                                      salesManagerPro.missingToDate.isNotEmpty
                                  ? "${salesManagerPro.missingFromDate} - ${salesManagerPro.missingToDate}"
                                  : "Select Date Range",
                              fontSize: font13),
                          const SizedBox(
                            width: 7,
                          ),
                          const Icon(
                            Icons.calendar_month_outlined,
                            color: violet3F9D,
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        if (selectedCategory == "Missing") ...[
          const SizedBox(height: 5),
          Consumer<BranchManagerProvider>(builder: (context59, sales, child) {
            return CustomToggleSwitchWithCountForNew(
              categories: const ['Pending', 'Approved', 'Reject'],
              counts: [
                sales.totalPendingCount,
                sales.totalApprovedCount,
                sales.totalRejectCount
              ],
              selectedCategory: value.selectedShortageSubTab,
              onCategorySelected: (subTab) {
                print("frome.............." + from);
                print("regionId............." + regionId);
                print("routeId............." + routeId);
                if (sales.isLoadingMissing) {
                  print("Still loading... ignoring duplicate click");
                  return;
                }
                value.setShortageSubTab(subTab);

                DateTime firstDate;
                DateTime endDate;
                if (sales.missingFromDateTime != null && sales.missingToDateTime != null) {
                  firstDate = sales.missingFromDateTime!;
                  endDate = sales.missingToDateTime!;
                } else {
                  DateTime day = DateTime.now();
                  firstDate = DateTime(day.year, day.month, day.day);
                  endDate = firstDate
                      .add(const Duration(hours: 23, seconds: 59, minutes: 59));
                }
                from == "route"
                    ? sales.fetchMissingCounts(
                        firstDate, endDate, routeId, "All")
                    : sales.fetchMissingCountsRegion(
                        firstDate, endDate, regionId, "All");

                String routeNumber = sales.selectedRouteForMiss.isNotEmpty
                    ? sales.selectedRouteForMiss
                    : 'All';
                from == "route"
                    ? sales.fetchMissingProducts(
                        firstDate, endDate, routeId, routeNumber, subTab)
                    : sales.fetchMissingProductsRegion(
                        firstDate, endDate, regionId, routeNumber, subTab);
              },
              onToggleIndexChanged: (index) {},
            );
          }),
          const SizedBox(height: 5),
        ],
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: Consumer<BranchManagerProvider>(
              builder: (context58, salesManagerPro, child) {
            if (salesManagerPro.isLoadingMissing) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF008ED0)),
                  strokeWidth: 2.0,
                ),
              );
            }
            return salesManagerPro.missingProductsList.isNotEmpty
                ? ListView.separated(
                    separatorBuilder: (BuildContext context58, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: salesManagerPro.missingProductsList.length,
                    itemBuilder: (BuildContext context58, int index) {
                      var item = salesManagerPro.missingProductsList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(
                                        "assets/images/routeimg.png",
                                        scale: 3.3,
                                        color: black0000,
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        item.routeNumber,
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Consumer<BranchManagerProvider>(
                                    builder: (context1, value1, child) {
                                  return Text(
                                    "${item.productsList.fold(0.0, (innerSum, p) => innerSum + (p.quantity != 0 ? p.quantity * p.price : 0.0))} AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  );
                                })
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(outputDateFormat.format(item.addedDate),
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 13,
                                    )),
                                Text(item.approvalStatus == 'PENDING'? 'Added By: ${item.addedByName}':
                                item.approvalStatus == 'APPROVED'? 'Approved By: ${item.addedByName}':
                                'Rejected By: ${item.addedByName}',
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context58, int index2) {
                                  bool hideIcons =
                                      item.approvalStatus == "APPROVED" ||
                                          item.approvalStatus == "REJECT";
                                  ProductsForSalesManagerModel item2 =
                                      item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                      ],
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    })
                : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "No Data found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  );
          }),
        ),
      ],
    ),
  );
}

Widget missingViewScreenGM(
  BuildContext context,
) {
  final value = Provider.of<BranchManagerProvider>(context, listen: false);
  final sales = Provider.of<BranchManagerProvider>(context, listen: false);
  String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 9,
          ),
          child: Row(
            children: [
              Expanded(
                child: Consumer<BranchManagerProvider>(
                    builder: (context44, salesManagerPro, child) {
                  return InkWell(
                    onTap: () {
                      _showDateRangePickerDialog(
                        context,
                        salesManagerPro,
                        "Missing",
                        (DateTime start, DateTime end) {
                          salesManagerPro.fetchMissingProductsGmHome(
                            start,
                            end,
                            salesManagerPro.selectedRouteForMiss,
                            "Pending",
                          );
                        },
                      );
                    },
                    child: Container(
                      height: height / 17.5,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                              text: salesManagerPro.missingFromDate.isNotEmpty &&
                                      salesManagerPro.missingToDate.isNotEmpty
                                  ? "${salesManagerPro.missingFromDate} - ${salesManagerPro.missingToDate}"
                                  : "Select Date Range",
                              fontSize: font13),
                          const SizedBox(
                            width: 7,
                          ),
                          const Icon(
                            Icons.calendar_month_outlined,
                            color: violet3F9D,
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        if (selectedCategory == "Missing") ...[
          const SizedBox(height: 5),
          Consumer<BranchManagerProvider>(builder: (context59, sales, child) {
            return CustomToggleSwitchWithCountForNew(
              categories: const ['Pending', 'Approved', 'Reject'],
              counts: [
                sales.totalPendingCount,
                sales.totalApprovedCount,
                sales.totalRejectCount
              ],
              selectedCategory: value.selectedShortageSubTab,
              onCategorySelected: (subTab) {
                if (sales.isLoadingMissing) {
                  print("Still loading... ignoring duplicate click");
                  return;
                }
                value.setShortageSubTab(subTab);

                DateTime firstDate;
                DateTime endDate;
                if (sales.missingFromDateTime != null && sales.missingToDateTime != null) {
                  firstDate = sales.missingFromDateTime!;
                  endDate = sales.missingToDateTime!;
                } else {
                  DateTime day = DateTime.now();
                  firstDate = DateTime(day.year, day.month, day.day);
                  endDate = firstDate
                      .add(const Duration(hours: 23, seconds: 59, minutes: 59));
                }
                sales.fetchMissingCountsGM(firstDate, endDate, "All");
                String routeNumber = sales.selectedRouteForMiss.isNotEmpty
                    ? sales.selectedRouteForMiss
                    : 'All';
                sales.fetchMissingProductsGmHome(
                    firstDate, endDate, routeNumber, subTab);
              },
              onToggleIndexChanged: (index) {},
            );
          }),
          const SizedBox(height: 5),
        ],
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: Consumer<BranchManagerProvider>(
              builder: (context58, salesManagerPro, child) {
            if (salesManagerPro.isLoadingMissing) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF008ED0)),
                  strokeWidth: 2.0,
                ),
              );
            }
            return salesManagerPro.missingProductsList.isNotEmpty
                ? ListView.separated(
                    separatorBuilder: (BuildContext context58, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: salesManagerPro.missingProductsList.length,
                    itemBuilder: (BuildContext context58, int index) {
                      var item = salesManagerPro.missingProductsList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(
                                        "assets/images/routeimg.png",
                                        scale: 3.3,
                                        color: black0000,
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        item.routeNumber,
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Consumer<BranchManagerProvider>(
                                    builder: (context1, value1, child) {
                                  return Text(
                                    "${item.productsList.fold(0.0, (innerSum, p) => innerSum + (p.quantity != 0 ? p.quantity * p.price : 0.0))} AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  );
                                })
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(outputDateFormat.format(item.addedDate),
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                )),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context58, int index2) {
                                  bool hideIcons =
                                      item.approvalStatus == "APPROVED" ||
                                          item.approvalStatus == "REJECT";
                                  ProductsForSalesManagerModel item2 =
                                      item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                      ],
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    })
                : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "No Data found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  );
          }),
        ),
      ],
    ),
  );
}

Widget excessViewScreen(
    BuildContext context, String routeId, String regionId, String from) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Consumer<BranchManagerProvider>(
        builder: (context88, salesManagerPro, child) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 9,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: width/5,
                  child: Consumer<BranchManagerProvider>(
                      builder: (context44, salesManagerPro, child) {
                    return InkWell(
                      onTap: () {
                        _showDateRangePickerDialog(
                          context,
                          salesManagerPro,
                          "Excess",
                          (DateTime start, DateTime end) {
                            if (from == "route") {
                              salesManagerPro.fetchExcessProducts(
                                start,
                                end,
                                routeId,
                                salesManagerPro.selectedRouteForMiss,
                              );
                            } else {
                              salesManagerPro.fetchExcessProductsRegion(
                                start,
                                end,
                                regionId,
                                salesManagerPro.selectedRouteForMiss,
                              );
                            }
                          },
                        );
                      },
                      child: Container(
                        height: height / 17.5,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                                text: salesManagerPro.excessFromDate.isNotEmpty &&
                                        salesManagerPro.excessToDate.isNotEmpty
                                    ? "${salesManagerPro.excessFromDate} - ${salesManagerPro.excessToDate}"
                                    : "Select Date Range",
                                fontSize: font13),
                            const SizedBox(
                              width: 7,
                            ),
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: violet3F9D,
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          sizedBoxHT5,
          Expanded(
            child: salesManagerPro.excessProductsList.isNotEmpty
                ? ListView.separated(
                    separatorBuilder: (BuildContext context54, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: salesManagerPro.excessProductsList.length,
                    itemBuilder: (BuildContext context, int index) {
                      print("length..........." +
                          salesManagerPro.excessProductsList.length.toString());
                      var item = salesManagerPro.excessProductsList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(
                                  "assets/images/routeimg.png",
                                  scale: 3.3,
                                  color: black0000,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  item.routeNumber,
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(outputDateFormat.format(item.addedDate),
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                )),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context58, int index2) {
                                  ProductsForSalesManagerModel item2 =
                                      item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 7.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 10),
                                          child: Text(item2.quantity.toString(),
                                              style: GoogleFonts.poppins(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 13,
                                              )),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    })
                : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "No Data found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  ),
          ),
        ],
      );
    }),
  );
}

Widget excessViewScreenGM(
  BuildContext context,
) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Consumer<BranchManagerProvider>(
        builder: (context88, salesManagerPro, child) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 9,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Consumer<BranchManagerProvider>(
                      builder: (context44, salesManagerPro, child) {
                    return InkWell(
                      onTap: () {
                        _showDateRangePickerDialog(
                          context,
                          salesManagerPro,
                          "Excess",
                          (DateTime start, DateTime end) {
                            salesManagerPro.fetchExcessProductsGmHome(
                              start,
                              end,
                              salesManagerPro.selectedRouteForMiss,
                            );
                          },
                        );
                      },
                      child: Container(
                        height: height / 17.5,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                                text: salesManagerPro.excessFromDate.isNotEmpty &&
                                        salesManagerPro.excessToDate.isNotEmpty
                                    ? "${salesManagerPro.excessFromDate} - ${salesManagerPro.excessToDate}"
                                    : "Select Date Range",
                                fontSize: font13),
                            const SizedBox(
                              width: 7,
                            ),
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: violet3F9D,
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          sizedBoxHT5,
          Expanded(
            child: salesManagerPro.excessProductsList.isNotEmpty
                ? ListView.separated(
                    separatorBuilder: (BuildContext context54, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: salesManagerPro.excessProductsList.length,
                    itemBuilder: (BuildContext context, int index) {
                      print("length..........." +
                          salesManagerPro.excessProductsList.length.toString());
                      var item = salesManagerPro.excessProductsList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(
                                  "assets/images/routeimg.png",
                                  scale: 3.3,
                                  color: black0000,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  item.routeNumber,
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(outputDateFormat.format(item.addedDate),
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                )),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context58, int index2) {
                                  ProductsForSalesManagerModel item2 =
                                      item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 7.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 10),
                                          child: Text(item2.quantity.toString(),
                                              style: GoogleFonts.poppins(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 13,
                                              )),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    })
                : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "No Data found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  ),
          ),
        ],
      );
    }),
  );
}

class DropDownButton_Widget extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;

  const DropDownButton_Widget(
      {super.key,
      required this.items,
      this.fontSize,
      this.label,
      this.title,
      this.textColor,
      this.fontWeight,
      this.initialValue,
      this.onChanged,
      this.titleAlignment,
      this.itemStyle,
      this.showPrefixIcon = false,
      this.width,
      this.borderColor,
      this.borderRadius,
      this.height});

  @override
  State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
}

class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 45,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 5,
                horizontal: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),
            value: selectedBuilding,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: TextStyle(fontSize: font12),
                ),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}

Future<void> _showDateRangePickerDialog(
  BuildContext context,
  BranchManagerProvider salesManagerPro,
  String type, // "Missing" or "Excess"
  void Function(DateTime start, DateTime end) onSelected,
) async {
  PickerDateRange? pickedRange;
  
  // Resolve initial selected range based on type
  DateTime? currentStart = type == "Missing" 
      ? salesManagerPro.missingFromDateTime 
      : salesManagerPro.excessFromDateTime;
  DateTime? currentEnd = type == "Missing" 
      ? salesManagerPro.missingToDateTime 
      : salesManagerPro.excessToDateTime;

  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Select Date Range"),
            content: SizedBox(
              width: 300,
              height: 350,
              child: SfDateRangePicker(
                headerStyle: DateRangePickerHeaderStyle(
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                monthCellStyle: DateRangePickerMonthCellStyle(
                  blackoutDateTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  disabledDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  leadingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  weekendTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  todayTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  trailingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  specialDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                rangeSelectionColor: blue3F9D.withOpacity(0.1),
                todayHighlightColor: blue3F9D,
                selectionColor: blue3F9D,
                startRangeSelectionColor: blue3F9D,
                endRangeSelectionColor: blue3F9D,
                rangeTextStyle: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                ),
                selectionMode: DateRangePickerSelectionMode.range,
                initialSelectedRange: currentStart != null && currentEnd != null
                    ? PickerDateRange(currentStart, currentEnd)
                    : null,
                minDate: DateTime(2020),
                maxDate: DateTime.now(),
                onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                  setState(() {
                    pickedRange = args.value;
                  });
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
              ElevatedButton(
                onPressed: (pickedRange != null &&
                        pickedRange!.startDate != null &&
                        pickedRange!.endDate != null)
                    ? () {
                        DateTime start = DateTime(
                          pickedRange!.startDate!.year,
                          pickedRange!.startDate!.month,
                          pickedRange!.startDate!.day,
                          0, 0, 0,
                        );
                        DateTime end = DateTime(
                          pickedRange!.endDate!.year,
                          pickedRange!.endDate!.month,
                          pickedRange!.endDate!.day,
                          23, 59, 59, 999,
                        );
                        
                        if (type == "Missing") {
                          salesManagerPro.setMissingDateRange(start, end);
                        } else {
                          salesManagerPro.setExcessDateRange(start, end);
                        }
                        
                        onSelected(start, end);
                        Navigator.pop(context);
                      }
                    : null,
                child: Text(
                  "OK",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
