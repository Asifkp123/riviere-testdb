import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/createPhoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class PhoneOrderScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRouteNumber;
  String fromWhere;
  String userDesignation;
  String? isFromPhoneOrder;

  PhoneOrderScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.userRouteNumber,
    required this.fromWhere,
    required this.userDesignation,
    this.isFromPhoneOrder,
  });

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
      final salesHomePro =
          Provider.of<SalesmenHomescreenProvider>(context, listen: false);

      if (salesmanPro.saleManPhoneOrdersList.isEmpty &&
          !salesmanPro.phoneOrderLoader) {
        final prefs = await SharedPreferences.getInstance();
        final String? regionId = prefs.getString('regionId');
        final String jobRole = userDesignation.isNotEmpty
            ? userDesignation
            : (prefs.getString('job_role') ?? 'Driver');
        final String routeName = userRouteNumber.isNotEmpty
            ? userRouteNumber
            : (prefs.getString('route') ?? '');

        if (regionId != null && regionId.isNotEmpty && routeName.isNotEmpty) {
          DateTime now = DateTime.now();
          DateTime firstDate = DateTime(now.year, now.month, now.day);
          DateTime endDate = firstDate
              .add(const Duration(hours: 23, minutes: 59, seconds: 59));

          salesmanPro.updatePhoneOrderDate(now);
          salesHomePro.selectCategoryPhoneOrder('Pending');

          await salesmanPro.fetchPhoneOrdersForSalesMan(
            regionId,
            jobRole,
            routeName,
            'PENDING',
            firstDate,
            endDate,
          );
        }
      }
    });

    BranchManagerSalesProvider bmSalesProvider =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: Visibility(
        visible: fromWhere != 'BRANCH_MANAGER',
        child: Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
          builder: (context25, salesmanPro, salesHomePro, child) {
            return salesHomePro.currentTabPhoneOrder == "Pending"
                ?
                // fromWhere == "SALES_EXECUTIVE"
                //     ? const SizedBox.shrink()
                FloatingActionButton(
                    onPressed: () {
                      salesmanPro.clearPhoneOrderControllers();
                      salesmanPro.clearPhoneOrderSearchResultList();
                      callNext(
                        CreatePhoneOrderScreen(
                          addedByPhone: addedByPhone,
                          addedById: addedById,
                          addedByName: addedByName,
                          userRouteNumber: userRouteNumber,
                          fromWhere: fromWhere,
                          userDesignation: userDesignation,
                        ),
                        context,
                      );
                    },
                    backgroundColor: blue3F9D,
                    shape: const CircleBorder(),
                    child: const Icon(
                      Icons.add,
                      color: whiteFFFF,
                    ),
                  )
                : const SizedBox.shrink();
          },
        ),
      ),
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Phone Orders",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Determine if we're on a mobile, tablet, or desktop layout
            final isMobile = constraints.maxWidth < 600;
            final isTablet =
                constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
            final isDesktop = constraints.maxWidth >= 1024;

            // Calculate responsive padding
            final horizontalPadding =
                isMobile ? 15.0 : (isTablet ? 30.0 : 60.0);
            final verticalPadding = isMobile ? 15.0 : 20.0;

            return ConstrainedBox(
              // Limit max width on large screens
              constraints: BoxConstraints(
                maxWidth: isDesktop ? 1400 : double.infinity,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Tab Bar
                      Consumer2<SalesmenHomescreenProvider, SalesManProvider>(
                        builder: (context58, salesHomePro, salesmanPro, child) {
                          return CustomTabBarPhoneOrder(
                            showServiceTab: true,
                            onCategorySelected: (category) async {
                              print(
                                  "kfidfnuvniuen : ${category.toUpperCase()}");
                              final prefs =
                                  await SharedPreferences.getInstance();
                              final String? regionId =
                                  prefs.getString('regionId');
                              print("Region ID: $regionId");
                              final String categoryUpper =
                                  category.toUpperCase();

                              if (regionId == null) return;
                              DateTime filterDate;
                              try {
                                filterDate = DateFormat('dd-MM-yyyy')
                                    .parse(salesmanPro.phoneOrderDate);
                              } catch (e) {
                                filterDate = DateTime.now();
                                salesmanPro.updatePhoneOrderDate(filterDate);
                              }
                              final DateTime startOfDay = DateTime(
                                  filterDate.year,
                                  filterDate.month,
                                  filterDate.day);
                              final DateTime endOfDay = startOfDay.add(
                                  const Duration(
                                      hours: 23, minutes: 59, seconds: 59));

                              salesHomePro.selectCategoryPhoneOrder(category);
                              // 🟦 Case 1: Regular Sales Executive
                              // 🟦 Case 1: Regular Sales Executive / Salesman / Driver
                              if (fromWhere != 'BRANCH_MANAGER') {
                                final String jobRole = userDesignation.isNotEmpty
                                    ? userDesignation
                                    : (prefs.getString('job_role') ?? 'Driver');
                                final bool isExecutive = jobRole == 'Sales Executive' ||
                                    jobRole == 'SALES_EXECUTIVE' ||
                                    fromWhere == 'SALES_EXECUTIVE';

                                final String routeName = isExecutive
                                    ? userRouteNumber
                                    : (userRouteNumber.isNotEmpty
                                    ? userRouteNumber
                                    : (prefs.getString('route') ?? ''));

                                final String? routeId =
                                (prefs.getStringList('routeId') ?? [])
                                    .isNotEmpty
                                    ? prefs.getStringList('routeId')!.first
                                    : null;

                                if (!isExecutive && (routeName.isEmpty || routeId == null)) return;

                                print("🔹 Selected Category: $categoryUpper");

                                await salesmanPro.fetchPhoneOrdersForSalesMan(
                                  regionId,
                                  jobRole,
                                  routeName,
                                  categoryUpper,
                                  startOfDay,
                                  endOfDay,
                                );
                              } else {
                              // if (fromWhere != 'BRANCH_MANAGER') {
                              //   final String? jobRole =
                              //       prefs.getString('job_role');
                              //   final String? routeName =
                              //       prefs.getString('route');
                              //   final String? routeId =
                              //       (prefs.getStringList('routeId') ?? [])
                              //               .isNotEmpty
                              //           ? prefs.getStringList('routeId')!.first
                              //           : null;
                              //
                              //   if (jobRole == null ||
                              //       routeName == null ||
                              //       routeId == null) return;
                              //
                              //   print("🔹 Selected Category: $categoryUpper");
                              //
                              //   await salesmanPro.fetchPhoneOrdersForSalesMan(
                              //     regionId,
                              //     jobRole,
                              //     routeName,
                              //     categoryUpper,
                              //     startOfDay,
                              //     endOfDay,
                              //   );
                              // } else {
                                final String designation =
                                    userDesignation.toUpperCase();

                                print("🔸 Designation: $designation");

                                if (designation != 'SALES EXECUTIVE') {
                                  await salesmanPro.fetchPhoneOrdersForSalesMan(
                                    regionId,
                                    bmSalesProvider
                                        .salesmanDetails.staffJobRole,
                                    bmSalesProvider
                                        .salesmanDetails.routeNumber.first,
                                    categoryUpper,
                                    startOfDay,
                                    endOfDay,
                                  );
                                } else {
                                  await salesmanPro
                                      .fetchBranchWisePhoneOrdersForSalesMan(
                                    regionId,
                                    bmSalesProvider
                                        .bmSalesExcecutiveData.jobRole,
                                    bmSalesProvider
                                        .bmSalesExcecutiveData.routeNo,
                                    categoryUpper,
                                    startOfDay,
                                    endOfDay,
                                    bmSalesProvider.bmSalesExcecutiveData.id,
                                  );
                                }
                              }
                            },
                          );
                        },
                      ),
                      sizedBoxHT10,

                      // Search and Date Filter Row - Responsive
                      Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
                        builder: (context23, salesmanPro, salesHomePro, child) {
                          return isMobile
                              ? _buildMobileSearchAndFilter(
                                  context,
                                  salesmanPro,
                                  salesHomePro,
                                )
                              : _buildDesktopSearchAndFilter(
                                  context,
                                  salesmanPro,
                                  salesHomePro,
                                  isTablet,
                                );
                        },
                      ),
                      sizedBoxHT10,

                      // Content Area
                      Consumer<SalesmenHomescreenProvider>(
                        builder: (context58, salesHomePro, child) {
                          return getContentForSelectedCategory(
                            salesHomePro.currentTabPhoneOrder,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Mobile layout: Stack search and filter vertically
  Widget _buildMobileSearchAndFilter(
    BuildContext context,
    SalesManProvider salesmanPro,
    SalesmenHomescreenProvider salesHomePro,
  ) {
    return Row(
      children: [
        Expanded(
          child: SearchBar_Widget(
            label: "Search",
            onChanged: (text) {
              salesmanPro.searchPhoneOrdersList(text);
            },
          ),
        ),
        sizedBoxWT5,
        _buildDateFilter(context, salesmanPro, salesHomePro),
      ],
    );
  }

  // Desktop/Tablet layout: Place search and filter side by side
  Widget _buildDesktopSearchAndFilter(
    BuildContext context,
    SalesManProvider salesmanPro,
    SalesmenHomescreenProvider salesHomePro,
    bool isTablet,
  ) {
    return Row(
      children: [
        Expanded(
          flex: isTablet ? 2 : 3,
          child: SearchBar_Widget(
            label: "Search",
            onChanged: (text) {
              salesmanPro.searchPhoneOrdersList(text);
            },
          ),
        ),
        SizedBox(width: isTablet ? 10 : 15),
        Flexible(
          flex: 1,
          child: _buildDateFilter(context, salesmanPro, salesHomePro),
        ),
      ],
    );
  }

  // Date Filter Widget
  Widget _buildDateFilter(
    BuildContext context,
    SalesManProvider salesmanPro,
    SalesmenHomescreenProvider salesHomePro,
  ) {
    return InkWell(
      onTap: () {
        salesmanPro.selectDateDialogue(
          context: context,
          lastDate: DateTime.now(),
          firstDate: DateTime(2015),
          initialDate: DateTime.now(),
          iconColor: blue3F9D,
          onDateSelected: (DateTime selectedDate) async {
            final prefs = await SharedPreferences.getInstance();
            final BranchManagerSalesProvider bmSalesProvider =
                Provider.of<BranchManagerSalesProvider>(context, listen: false);

            final String regionId = prefs.getString('regionId') ?? '';
            final String currentTab =
                salesHomePro.currentTabPhoneOrder.toUpperCase();
            final String designation = userDesignation.toUpperCase();
            final bool isBranchManager = fromWhere == 'BRANCH_MANAGER';

            // Common date setup
            final DateTime startOfDay = DateTime(
                selectedDate.year, selectedDate.month, selectedDate.day);
            final DateTime endOfDay = startOfDay
                .add(const Duration(hours: 23, minutes: 59, seconds: 59));

            salesmanPro.updatePhoneOrderDate(selectedDate);

            print(isBranchManager.toString() + ' RKFMRKFMRFR ');
            // 🟦 Case 1: Regular Sales Executive
            if (!isBranchManager) {
              final String? jobRole = prefs.getString('job_role');
              final String? routeNumber = prefs.getString('route');
              final String routeId =
                  (prefs.getStringList('routeId') ?? []).isNotEmpty
                      ? prefs.getStringList('routeId')!.first
                      : '';

              if (regionId.isEmpty || jobRole == null || routeNumber == null) {
                print("⚠️ Missing sales data in SharedPreferences.");
                return;
              }

              print(
                  "📅 Fetching Phone Orders for: $currentTab on $selectedDate");

              await salesmanPro.fetchPhoneOrdersForSalesMan(
                regionId,
                jobRole,
                routeNumber,
                currentTab,
                startOfDay,
                endOfDay,
              );
            }

            // 🟦 Case 2: Branch Manager
            else {
              print("🔸 Designation: $designation");

              if (designation != 'SALES EXECUTIVE') {
                await salesmanPro.fetchPhoneOrdersForSalesMan(
                  regionId,
                  bmSalesProvider.salesmanDetails.staffJobRole,
                  bmSalesProvider.salesmanDetails.routeNumber.first,
                  currentTab,
                  startOfDay,
                  endOfDay,
                );
              } else {
                await salesmanPro.fetchBranchWisePhoneOrdersForSalesMan(
                  regionId,
                  bmSalesProvider.bmSalesExcecutiveData.jobRole,
                  bmSalesProvider.bmSalesExcecutiveData.routeNo,
                  currentTab,
                  startOfDay,
                  endOfDay,
                  bmSalesProvider.bmSalesExcecutiveData.id,
                );
              }
            }
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text_Widget(
                text: salesmanPro.phoneOrderDate,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.calendar_month,
              color: grey5454,
            ),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return PendingOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
      case "Cancelled":
        return CancelledOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
      case "Completed":
        return CompletedOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
      default:
        return RescheduledOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
    }
  }
}

class PhoneOrderScreenGM extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRouteNumber;
  String fromWhere;
  String userDesignation;
  String regionId;
  String routeNumber;
  String staffId;
  String jobRole;

  PhoneOrderScreenGM({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.userRouteNumber,
    required this.fromWhere,
    required this.userDesignation,
    required this.regionId,
    required this.routeNumber,
    required this.staffId,
    required this.jobRole,
  });

  @override
  Widget build(BuildContext context) {
    BranchManagerSalesProvider bmSalesProvider =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: Visibility(
        visible: fromWhere != 'GM',
        child: Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
          builder: (context25, salesmanPro, salesHomePro, child) {
            return salesHomePro.currentTabPhoneOrder == "Pending"
                ? fromWhere == "SALES_EXECUTIVE"
                    ? const SizedBox.shrink()
                    : FloatingActionButton(
                        onPressed: () {
                          salesmanPro.clearPhoneOrderControllers();
                          callNext(
                            CreatePhoneOrderScreen(
                              addedByPhone: addedByPhone,
                              addedById: addedById,
                              addedByName: addedByName,
                              userRouteNumber: userRouteNumber,
                              fromWhere: fromWhere,
                              userDesignation: userDesignation,
                            ),
                            context,
                          );
                        },
                        backgroundColor: blue3F9D,
                        shape: const CircleBorder(),
                        child: const Icon(
                          Icons.add,
                          color: whiteFFFF,
                        ),
                      )
                : const SizedBox.shrink();
          },
        ),
      ),
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Phone Orders",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Determine if we're on a mobile, tablet, or desktop layout
            final isMobile = constraints.maxWidth < 600;
            final isTablet =
                constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
            final isDesktop = constraints.maxWidth >= 1024;

            // Calculate responsive padding
            final horizontalPadding =
                isMobile ? 15.0 : (isTablet ? 30.0 : 60.0);
            final verticalPadding = isMobile ? 15.0 : 20.0;

            return ConstrainedBox(
              // Limit max width on large screens
              constraints: BoxConstraints(
                maxWidth: isDesktop ? 1400 : double.infinity,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Tab Bar
                      Consumer2<SalesmenHomescreenProvider, SalesManProvider>(
                        builder: (context58, salesHomePro, salesmanPro, child) {
                          return CustomTabBarPhoneOrder(
                            showServiceTab: true,
                            onCategorySelected: (category) async {
                              final String categoryUpper =
                                  category.toUpperCase();

                              if (regionId == null) return;

                              DateTime filterDate;
                              try {
                                filterDate = DateFormat('dd-MM-yyyy')
                                    .parse(salesmanPro.phoneOrderDate);
                              } catch (e) {
                                filterDate = DateTime.now();
                                salesmanPro.updatePhoneOrderDate(filterDate);
                              }
                              final DateTime startOfDay = DateTime(
                                  filterDate.year,
                                  filterDate.month,
                                  filterDate.day);
                              final DateTime endOfDay = startOfDay.add(
                                  const Duration(
                                      hours: 23, minutes: 59, seconds: 59));

                              salesHomePro.selectCategoryPhoneOrder(category);

                              // 🟦 Case 1: Regular Sales Executive
                              if (fromWhere != 'GM') {
                                print("🔹 Selected Category: $categoryUpper");

                                await salesmanPro.fetchPhoneOrdersForSalesManGM(
                                  regionId,
                                  staffId,
                                  jobRole,
                                  routeNumber,
                                  categoryUpper,
                                  startOfDay,
                                  endOfDay,
                                );
                              } else {
                                final String designation =
                                    userDesignation.toUpperCase();

                                print("🔸 Designation: $designation");

                                if (designation != 'SALES EXECUTIVE') {
                                  await salesmanPro
                                      .fetchPhoneOrdersForSalesManGM(
                                    regionId,
                                    staffId,
                                    jobRole,
                                    routeNumber,
                                    categoryUpper,
                                    startOfDay,
                                    endOfDay,
                                  );
                                } else {
                                  await salesmanPro
                                      .fetchBranchWisePhoneOrdersForSalesMan(
                                    regionId,
                                    bmSalesProvider
                                        .bmSalesExcecutiveData.jobRole,
                                    bmSalesProvider
                                        .bmSalesExcecutiveData.routeNo,
                                    categoryUpper,
                                    startOfDay,
                                    endOfDay,
                                    bmSalesProvider.bmSalesExcecutiveData.id,
                                  );
                                }
                              }
                            },
                          );
                        },
                      ),
                      sizedBoxHT10,

                      // Search and Date Filter Row - Responsive
                      Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
                        builder: (context23, salesmanPro, salesHomePro, child) {
                          return isMobile
                              ? _buildMobileSearchAndFilter(
                                  context,
                                  salesmanPro,
                                  salesHomePro,
                                )
                              : _buildDesktopSearchAndFilter(
                                  context,
                                  salesmanPro,
                                  salesHomePro,
                                  isTablet,
                                );
                        },
                      ),
                      sizedBoxHT10,

                      // Content Area
                      Consumer<SalesmenHomescreenProvider>(
                        builder: (context58, salesHomePro, child) {
                          return getContentForSelectedCategory(
                            salesHomePro.currentTabPhoneOrder,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Mobile layout: Stack search and filter vertically
  Widget _buildMobileSearchAndFilter(
    BuildContext context,
    SalesManProvider salesmanPro,
    SalesmenHomescreenProvider salesHomePro,
  ) {
    return Row(
      children: [
        Expanded(
          child: SearchBar_Widget(
            label: "Search",
            onChanged: (text) {
              salesmanPro.searchPhoneOrdersList(text);
            },
          ),
        ),
        sizedBoxWT5,
        _buildDateFilter(context, salesmanPro, salesHomePro),
      ],
    );
  }

  // Desktop/Tablet layout: Place search and filter side by side
  Widget _buildDesktopSearchAndFilter(
    BuildContext context,
    SalesManProvider salesmanPro,
    SalesmenHomescreenProvider salesHomePro,
    bool isTablet,
  ) {
    return Row(
      children: [
        Expanded(
          flex: isTablet ? 2 : 3,
          child: SearchBar_Widget(
            label: "Search",
            onChanged: (text) {
              salesmanPro.searchPhoneOrdersList(text);
            },
          ),
        ),
        SizedBox(width: isTablet ? 10 : 15),
        Flexible(
          flex: 1,
          child: _buildDateFilter(context, salesmanPro, salesHomePro),
        ),
      ],
    );
  }

  // Date Filter Widget
  Widget _buildDateFilter(
    BuildContext context,
    SalesManProvider salesmanPro,
    SalesmenHomescreenProvider salesHomePro,
  ) {
    return InkWell(
      onTap: () {
        salesmanPro.selectDateDialogue(
          context: context,
          lastDate: DateTime.now(),
          firstDate: DateTime(2015),
          initialDate: DateTime.now(),
          iconColor: blue3F9D,
          onDateSelected: (DateTime selectedDate) async {
            final BranchManagerSalesProvider bmSalesProvider =
                Provider.of<BranchManagerSalesProvider>(context, listen: false);
            final String currentTab =
                salesHomePro.currentTabPhoneOrder.toUpperCase();
            final String designation = userDesignation.toUpperCase();
            final bool isBranchManager = fromWhere == 'GM';

            // Common date setup
            final DateTime startOfDay = DateTime(
                selectedDate.year, selectedDate.month, selectedDate.day);
            final DateTime endOfDay = startOfDay
                .add(const Duration(hours: 23, minutes: 59, seconds: 59));

            salesmanPro.updatePhoneOrderDate(selectedDate);

            print(isBranchManager.toString() + ' RKFMRKFMRFR ');
            // 🟦 Case 1: Regular Sales Executive
            if (!isBranchManager) {
              print(
                  "📅 Fetching Phone Orders for: $currentTab on $selectedDate");

              await salesmanPro.fetchPhoneOrdersForSalesManGM(
                regionId,
                staffId,
                jobRole,
                routeNumber,
                currentTab,
                startOfDay,
                endOfDay,
              );
            }

            // 🟦 Case 2: Branch Manager
            else {
              print("🔸 Designation: $designation");

              if (designation != 'SALES EXECUTIVE') {
                await salesmanPro.fetchPhoneOrdersForSalesManGM(
                  regionId,
                  staffId,
                  jobRole,
                  routeNumber,
                  currentTab,
                  startOfDay,
                  endOfDay,
                );
              } else {
                await salesmanPro.fetchBranchWisePhoneOrdersForSalesMan(
                  regionId,
                  bmSalesProvider.bmSalesExcecutiveData.jobRole,
                  bmSalesProvider.bmSalesExcecutiveData.routeNo,
                  currentTab,
                  startOfDay,
                  endOfDay,
                  bmSalesProvider.bmSalesExcecutiveData.id,
                );
              }
            }
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text_Widget(
                text: salesmanPro.phoneOrderDate,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.calendar_month,
              color: grey5454,
            ),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return PendingOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
      case "Cancelled":
        return CancelledOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
      case "Completed":
        return CompletedOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
      default:
        return RescheduledOrdersList(
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
          userDesignation: userDesignation,
          fromWhere: fromWhere,
        );
    }
  }
}
