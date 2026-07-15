import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAggrementDetailsList.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreementforsalesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreements_TabBar_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/my_functions.dart';
import '../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../Salesman/controllers/serviceAgreementController.dart';
import '../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../Branch Controller/dashboardScreenProviderforBM.dart';

class ServiceAgreementTabBar extends StatelessWidget {
  String userPhone;
  String userRegionId;
  String routeNumber;
  String from;
  ServiceAgreementTabBar(
      {super.key,
      required this.userPhone,
      required this.userRegionId,
      required this.routeNumber,
      required this.from});

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
        context,
        listen: false);
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);

    await _showDateRangePickerDialog(
      context,
      dateProvider,
      categoryProvider,
      userRegionId,
      routeNumber,
      from,
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context);
    final provider = Provider.of<DashboardScreenProviderForBM>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<MainProvider>(context);

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Service Agreements",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            from == "ADMIN" ? back(context) : provider.backAgreement();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Stack(
                children: [
                  SalesManagerServiceAgreementScreenTabBar(
                    // onCategorySelected: (category) {
                    //   print("fromeisis" + from);
                    //   print("routenumbe" + routeNumber);
                    //   print("regionId" + userRegionId);
                    //   final dateProvider =
                    //       Provider.of<ServiceAgreementProviderForSalesMan>(
                    //           context,
                    //           listen: false);
                    //   DateTime day = DateTime.now();
                    //   DateTime firstDate =
                    //       DateTime(day.year, day.month, day.day);
                    //   DateTime endDate = DateTime(
                    //       day.year, day.month, day.day, 23, 59, 59, 999);
                    //   dateProvider.initializeServiceAgreementDate(day);
                    //   final smPro = Provider.of<SalesManagerMainProvider>(
                    //       context,
                    //       listen: false);
                    //   categoryProvider.setSalesManagerCategory(category);
                    //   smPro.selectedRoute = "All";
                    //   from == "home"
                    //       ? categoryProvider
                    //           .fetchServiceAgreementsForSalesManager(
                    //               userRegionId,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate)
                    //       : categoryProvider
                    //           .fetchServiceAgreementsForSalesManagerBMRoute(
                    //               userRegionId,
                    //               routeNumber,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate);
                    // },
                    onCategorySelected: (category) {
                      print("fromeisis" + from);
                      print("routenumbe" + routeNumber);
                      print("regionId" + userRegionId);

                      final dateProvider =
                          Provider.of<ServiceAgreementProviderForSalesMan>(
                              context,
                              listen: false);
                      DateTime day = DateTime.now();
                      DateTime firstDate =
                          DateTime(day.year, day.month, day.day);
                      DateTime endDate = DateTime(
                          day.year, day.month, day.day, 23, 59, 59, 999);
                      dateProvider.initializeServiceAgreementDate(day);

                      final smPro = Provider.of<SalesManagerMainProvider>(
                          context,
                          listen: false);
                      categoryProvider.setSalesManagerCategory(category);
                      smPro.selectedRoute = "All";

                      if (from == "ADMIN") {
                        final adminPro =
                            Provider.of<AdminProvider>(context, listen: false);
                        adminPro.fetchServiceAgreementsForAdmin(
                          userRegionId,
                          routeNumber,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                        );
                      } else if (from == "home") {
                        categoryProvider.fetchServiceAgreementsForSalesManager(
                            userRegionId,
                            category.toUpperCase(),
                            firstDate,
                            endDate,
                            page: 0,
                            queryText: categoryProvider.agreementSearchController.text,
                        );
                      } else {
                        categoryProvider
                            .fetchServiceAgreementsForSalesManagerBMRoute(
                                userRegionId,
                                routeNumber,
                                category.toUpperCase(),
                                firstDate,
                                endDate,
                                page: 0,
                                queryText: categoryProvider.agreementSearchController.text,
                            );
                      }
                    },
                    ServiceNew:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    SerivceExtra:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    ServiceReturn:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    ServiceLost:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    ServiceCancel:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                  ),
                  if (categoryProvider.isLoadingService)
                    Positioned.fill(
                      child: Container(
                        color: Colors.white.withOpacity(0.8),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Container(
                  //   width: width / 2.25,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(14),
                  //     color: whiteFFFF,
                  //   ),
                  //   child: Consumer<MainProvider>(
                  //     builder: (context, provider, child) {
                  //       // Handle loading state
                  //       if (provider.regionRoutes.isEmpty || provider.regionRoutes.contains('Loading...')) {
                  //         return DropDownButton_Widget(
                  //           items: const ['Loading...'],
                  //           label: 'Loading...', // Explicitly set value
                  //           textColor: black1111,
                  //           onChanged: null, // Disable dropdown during loading
                  //         );
                  //       }
                  //       // Handle error state
                  //       if (provider.regionRoutes.contains('Error Fetching Routes')) {
                  //         return DropDownButton_Widget(
                  //           items: const ['Error Fetching Routes'],
                  //           label: 'Error Fetching Routes',
                  //           textColor: black1111,
                  //           onChanged: null, // Disable dropdown on error
                  //         );
                  //       }
                  //       // Handle no routes state
                  //       if (provider.regionRoutes.contains('No Routes Available')) {
                  //         return DropDownButton_Widget(
                  //           items:  ['No Routes Available'],
                  //           label: 'No Routes Available',
                  //           textColor: black1111,
                  //           onChanged: null, // Disable dropdown when no routes
                  //         );
                  //       }
                  //
                  //       // Display fetched routes
                  //       return
                  //         DropDownButton_Widget(
                  //         items: provider.regionRoutes,
                  //         label: provider.regionRoutes.isNotEmpty ? provider.regionRoutes[0] : 'Select Route',
                  //         textColor: black1111,
                  //         onChanged: (String? newValue) {
                  //           if (newValue != null && newValue != 'Select Route') {
                  //             print('Selected route: $newValue');
                  //             // Add logic to filter serviceAgreementsBySalesManager by route if needed
                  //             // For example: provider.filterAgreementsByRoute(newValue);
                  //           }
                  //         },
                  //       );
                  //     },
                  //   ),
                  // ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Consumer2<MainProvider, SalesManagerMainProvider>(
                          builder:
                              (context32, mainPro, salesManagerPro, child) {
                        return Autocomplete<RoutesForSalesManagerModel>(
                          optionsBuilder:
                              (TextEditingValue textEditingValue) async {
                            // Only show suggestions if no route is selected or text is being typed
                            final pattern = textEditingValue.text;
                            return salesManagerPro.salesManagerRoutes
                                .where((route) => route.routeName
                                    .toLowerCase()
                                    .contains(pattern.toLowerCase()))
                                .toList();
                          },
                          displayStringForOption:
                              (RoutesForSalesManagerModel option) =>
                                  option.routeName,
                          fieldViewBuilder: (context, controller, focusNode,
                              onFieldSubmitted) {
                            // Initialize controller with the selected route only if not already set
                            if (controller.text !=
                                salesManagerPro.selectedRoute) {
                              controller.text =
                                  salesManagerPro.selectedRoute.isNotEmpty
                                      ? salesManagerPro.selectedRoute
                                      : '';
                            }
                            return TextField(
                              controller: controller,
                              focusNode: focusNode,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              // Prevent re-selection of the same route and clear focus
                              onTap: () {
                                if (controller.text ==
                                    salesManagerPro.selectedRoute) {
                                  controller.clear();
                                  salesManagerPro.notifyListeners();
                                }
                              },

                              decoration: InputDecoration(
                                hintText: "Route",
                                hintStyle: GoogleFonts.poppins(
                                  height: 1.4,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                suffixIcon:
                                    const Icon(Icons.keyboard_arrow_down),
                              ),
                              onSubmitted: (value) => onFieldSubmitted(),
                            );
                          },
                          optionsViewBuilder: (context, onSelected, options) {
                            return Align(
                              alignment: Alignment.topLeft,
                              child: Material(
                                elevation: 1.0,
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  constraints: const BoxConstraints(
                                      maxHeight: 200, maxWidth: 200),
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
                                  child: options.isEmpty
                                      ? const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Text(
                                            'No routes found',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontFamily: "Poppins",
                                              color: Colors.black,
                                            ),
                                          ),
                                        )
                                      : ListView.builder(
                                          shrinkWrap: true,
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final RoutesForSalesManagerModel
                                                suggestion =
                                                options.elementAt(index);
                                            return ListTile(
                                              title: Text(
                                                suggestion.routeName,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: "Poppins",
                                                  color: Colors.black,
                                                ),
                                              ),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                ),
                              ),
                            );
                          },
                          onSelected: (RoutesForSalesManagerModel suggestion) {
                            salesManagerPro
                                .selectRouteNumber(suggestion.routeName);
                            final mainPro = Provider.of<MainProvider>(context,
                                listen: false);
                            from == "home"
                                ? mainPro.filterServiceAgreementsRouteWise(
                                    suggestion.routeName)
                                : mainPro.filterServiceAgreementsRegionBM(
                                    suggestion.routeName, suggestion.regionId);
                            FocusScope.of(context)
                                .unfocus(); // Unfocus after selection
                          },
                        );
                      }),
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: InkWell(
                        onTap: () => _selectDate(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 15),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.calendar_month,
                                color: grey5454,
                              ),
                              const SizedBox(width: 8),
                              // Display the selected date here
                              Text(
                                homeProvider.serviceAgreementDateTime,
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.search,
                              color: grey5454,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextFormField(
                                controller: categoryProvider.agreementSearchController,
                                decoration: InputDecoration(
                                  hintText: "Search Customer",
                                  hintStyle: GoogleFonts.poppins(
                                    color: grey5454,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                ),
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      final start = homeProvider.serviceAgreementStartDate ?? DateTime.now();
                      final end = homeProvider.serviceAgreementEndDate ?? DateTime.now();
                      final currentCategory = categoryProvider.selectedSalesManagerCategory;
                      if (from == "home") {
                        categoryProvider.fetchServiceAgreementsForSalesManager(
                          userRegionId,
                          currentCategory.toUpperCase(),
                          start,
                          end,
                          page: 0,
                          queryText: categoryProvider.agreementSearchController.text,
                        );
                      } else {
                        categoryProvider.fetchServiceAgreementsForSalesManagerBMRoute(
                          userRegionId,
                          routeNumber,
                          currentCategory.toUpperCase(),
                          start,
                          end,
                          page: 0,
                          queryText: categoryProvider.agreementSearchController.text,
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 15),
                      decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search,
                            color: whiteFFFF,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Search',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: whiteFFFF,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, smPro, _) {
                      return InkWell(
                        onTap: () {
                          categoryProvider.agreementSearchController.clear();
                          final now = DateTime.now();
                          homeProvider.initializeServiceAgreementDate(now);
                          smPro.selectRouteNumber("All");
                          categoryProvider.filterServiceAgreementsRouteWise("All");

                          final startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                          final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                          final currentCategory = categoryProvider.selectedSalesManagerCategory;

                          if (from == "home") {
                            categoryProvider.fetchServiceAgreementsForSalesManager(
                              userRegionId,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                          } else {
                            categoryProvider.fetchServiceAgreementsForSalesManagerBMRoute(
                              userRegionId,
                              routeNumber,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                          }
                        },
                        child: Container(
                            height: 44,
                            width: 44,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              border: Border.all(color: grey5454),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.replay,
                                size: 24,
                                color: black0000,
                              ),
                            )),
                      );
                    }
                  ),
                ],
              ),
              SizedBox(
                height: 16,
              ),
              Expanded(
                child: from == "ADMIN"
                    ? ServiceAgreementForAdmin(context) // ← Admin list widget
                    : ServiceAgreementForSalesManagerBM(userPhone: userPhone),
              ),
              if (from != "ADMIN")
                SalesManagerPaginationWidget(
                  userRegionId: userRegionId,
                  routeNumber: routeNumber,
                  from: from,
                )
            ],
          ),
        ));
  }

  Widget getContentForSelectedCategoryForSalesManager(
      String category, BuildContext context) {
    switch (category) {
      case "New":
        return SalesMAnagerNewServiceAgreement(context);
      case "Extra":
        return SalesMAnagerNewServiceAgreement2(context);
      case "Return":
        return SalesMAnagerNewServiceAgreement3(context);
      case "Lost":
        return SalesMAnagerNewServiceAgreement4(context);
      case "Cancel":
        return SalesMAnagerNewServiceAgreement5(context);
      default:
        return SalesMAnagerNewServiceAgreement6(context);
    }
  }
}

class ServiceAgreementTabBarGM extends StatelessWidget {
  String userPhone;
  String userRegionId;
  String routeNumber;
  String from;
  ServiceAgreementTabBarGM(
      {super.key,
      required this.userPhone,
      required this.userRegionId,
      required this.routeNumber,
      required this.from});

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
        context,
        listen: false);
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);

    await _showDateRangePickerDialog(
      context,
      dateProvider,
      categoryProvider,
      userRegionId,
      routeNumber,
      from,
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context);
    final provider = Provider.of<DashboardScreenProviderForBM>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<MainProvider>(context);

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Service Agreements",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Stack(
                children: [
                  SalesManagerServiceAgreementScreenTabBar(
                    // onCategorySelected: (category) {
                    //   print("fromeisis" + from);
                    //   print("routenumbe" + routeNumber);
                    //   print("regionId" + userRegionId);
                    //   final dateProvider =
                    //       Provider.of<ServiceAgreementProviderForSalesMan>(
                    //           context,
                    //           listen: false);
                    //   DateTime day = DateTime.now();
                    //   DateTime firstDate =
                    //       DateTime(day.year, day.month, day.day);
                    //   DateTime endDate = DateTime(
                    //       day.year, day.month, day.day, 23, 59, 59, 999);
                    //   dateProvider.initializeServiceAgreementDate(day);
                    //   final smPro = Provider.of<SalesManagerMainProvider>(
                    //       context,
                    //       listen: false);
                    //   categoryProvider.setSalesManagerCategory(category);
                    //   smPro.selectedRoute = "All";
                    //   from == "home"
                    //       ? categoryProvider
                    //           .fetchServiceAgreementsForSalesManager(
                    //               userRegionId,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate)
                    //       : categoryProvider
                    //           .fetchServiceAgreementsForSalesManagerBMRoute(
                    //               userRegionId,
                    //               routeNumber,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate);
                    // },

                    onCategorySelected: (category) {
                      print("fromeisis" + from);
                      print("routenumbe" + routeNumber);
                      print("regionId" + userRegionId);

                      final dateProvider =
                          Provider.of<ServiceAgreementProviderForSalesMan>(
                              context,
                              listen: false);
                      DateTime day = DateTime.now();
                      DateTime firstDate =
                          DateTime(day.year, day.month, day.day);
                      DateTime endDate = DateTime(
                          day.year, day.month, day.day, 23, 59, 59, 999);
                      dateProvider.initializeServiceAgreementDate(day);

                      final smPro = Provider.of<SalesManagerMainProvider>(
                          context,
                          listen: false);
                      categoryProvider.setSalesManagerCategory(category);
                      smPro.selectedRoute = "All";

                      if (from == "ADMIN") {
                        final adminPro =
                            Provider.of<AdminProvider>(context, listen: false);
                        adminPro.fetchServiceAgreementsForAdmin(
                          userRegionId,
                          routeNumber,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                        );
                      } else if (from == "home") {
                        categoryProvider.fetchServiceAgreementsForSalesManager(
                            userRegionId,
                            category.toUpperCase(),
                            firstDate,
                            endDate,
                            page: 0,
                            queryText: categoryProvider.agreementSearchController.text,
                        );
                      } else {
                        categoryProvider
                            .fetchServiceAgreementsForSalesManagerBMRoute(
                                userRegionId,
                                routeNumber,
                                category.toUpperCase(),
                                firstDate,
                                endDate,
                                page: 0,
                                queryText: categoryProvider.agreementSearchController.text,
                            );
                      }
                    },
                    ServiceNew:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    SerivceExtra:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    ServiceReturn:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    ServiceLost:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                    ServiceCancel:
                        categoryProvider.serviceAgreementsBySalesManager.length,
                  ),
                  if (categoryProvider.isLoadingService)
                    Positioned.fill(
                      child: Container(
                        color: Colors.white.withOpacity(0.8),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Container(
                  //   width: width / 2.25,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(14),
                  //     color: whiteFFFF,
                  //   ),
                  //   child: Consumer<MainProvider>(
                  //     builder: (context, provider, child) {
                  //       // Handle loading state
                  //       if (provider.regionRoutes.isEmpty || provider.regionRoutes.contains('Loading...')) {
                  //         return DropDownButton_Widget(
                  //           items: const ['Loading...'],
                  //           label: 'Loading...', // Explicitly set value
                  //           textColor: black1111,
                  //           onChanged: null, // Disable dropdown during loading
                  //         );
                  //       }
                  //       // Handle error state
                  //       if (provider.regionRoutes.contains('Error Fetching Routes')) {
                  //         return DropDownButton_Widget(
                  //           items: const ['Error Fetching Routes'],
                  //           label: 'Error Fetching Routes',
                  //           textColor: black1111,
                  //           onChanged: null, // Disable dropdown on error
                  //         );
                  //       }
                  //       // Handle no routes state
                  //       if (provider.regionRoutes.contains('No Routes Available')) {
                  //         return DropDownButton_Widget(
                  //           items:  ['No Routes Available'],
                  //           label: 'No Routes Available',
                  //           textColor: black1111,
                  //           onChanged: null, // Disable dropdown when no routes
                  //         );
                  //       }
                  //
                  //       // Display fetched routes
                  //       return
                  //         DropDownButton_Widget(
                  //         items: provider.regionRoutes,
                  //         label: provider.regionRoutes.isNotEmpty ? provider.regionRoutes[0] : 'Select Route',
                  //         textColor: black1111,
                  //         onChanged: (String? newValue) {
                  //           if (newValue != null && newValue != 'Select Route') {
                  //             print('Selected route: $newValue');
                  //             // Add logic to filter serviceAgreementsBySalesManager by route if needed
                  //             // For example: provider.filterAgreementsByRoute(newValue);
                  //           }
                  //         },
                  //       );
                  //     },
                  //   ),
                  // ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Consumer2<MainProvider, SalesManagerMainProvider>(
                          builder:
                              (context32, mainPro, salesManagerPro, child) {
                        return Autocomplete<RoutesForSalesManagerModel>(
                          optionsBuilder:
                              (TextEditingValue textEditingValue) async {
                            // Only show suggestions if no route is selected or text is being typed
                            final pattern = textEditingValue.text;
                            return salesManagerPro.salesManagerRoutes
                                .where((route) => route.routeName
                                    .toLowerCase()
                                    .contains(pattern.toLowerCase()))
                                .toList();
                          },
                          displayStringForOption:
                              (RoutesForSalesManagerModel option) =>
                                  option.routeName,
                          fieldViewBuilder: (context, controller, focusNode,
                              onFieldSubmitted) {
                            // Initialize controller with the selected route only if not already set
                            if (controller.text !=
                                salesManagerPro.selectedRoute) {
                              controller.text =
                                  salesManagerPro.selectedRoute.isNotEmpty
                                      ? salesManagerPro.selectedRoute
                                      : '';
                            }
                            return TextField(
                              controller: controller,
                              focusNode: focusNode,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              // Prevent re-selection of the same route and clear focus
                              onTap: () {
                                if (controller.text ==
                                    salesManagerPro.selectedRoute) {
                                  controller.clear();
                                  salesManagerPro.notifyListeners();
                                }
                              },

                              decoration: InputDecoration(
                                hintText: "Route",
                                hintStyle: GoogleFonts.poppins(
                                  height: 1.4,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                suffixIcon:
                                    const Icon(Icons.keyboard_arrow_down),
                              ),
                              onSubmitted: (value) => onFieldSubmitted(),
                            );
                          },
                          optionsViewBuilder: (context, onSelected, options) {
                            return Align(
                              alignment: Alignment.topLeft,
                              child: Material(
                                elevation: 1.0,
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  constraints: const BoxConstraints(
                                      maxHeight: 200, maxWidth: 200),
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
                                  child: options.isEmpty
                                      ? const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Text(
                                            'No routes found',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontFamily: "Poppins",
                                              color: Colors.black,
                                            ),
                                          ),
                                        )
                                      : ListView.builder(
                                          shrinkWrap: true,
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final RoutesForSalesManagerModel
                                                suggestion =
                                                options.elementAt(index);
                                            return ListTile(
                                              title: Text(
                                                suggestion.routeName,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: "Poppins",
                                                  color: Colors.black,
                                                ),
                                              ),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                ),
                              ),
                            );
                          },
                          onSelected: (RoutesForSalesManagerModel suggestion) {
                            salesManagerPro
                                .selectRouteNumber(suggestion.routeName);
                            final mainPro = Provider.of<MainProvider>(context,
                                listen: false);
                            from == "home"
                                ? mainPro.filterServiceAgreementsRouteWise(
                                    suggestion.routeName)
                                : mainPro.filterServiceAgreementsRegionBM(
                                    suggestion.routeName, suggestion.regionId);
                            FocusScope.of(context)
                                .unfocus(); // Unfocus after selection
                          },
                        );
                      }),
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: InkWell(
                        onTap: () => _selectDate(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 15),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.calendar_month,
                                color: grey5454,
                              ),
                              const SizedBox(width: 8),
                              // Display the selected date here
                              Text(
                                homeProvider.serviceAgreementDateTime,
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.search,
                              color: grey5454,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextFormField(
                                controller: categoryProvider.agreementSearchController,
                                decoration: InputDecoration(
                                  hintText: "Search Customer",
                                  hintStyle: GoogleFonts.poppins(
                                    color: grey5454,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                ),
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      final start = homeProvider.serviceAgreementStartDate ?? DateTime.now();
                      final end = homeProvider.serviceAgreementEndDate ?? DateTime.now();
                      final currentCategory = categoryProvider.selectedSalesManagerCategory;
                      if (from == "home") {
                        categoryProvider.fetchServiceAgreementsForSalesManager(
                          userRegionId,
                          currentCategory.toUpperCase(),
                          start,
                          end,
                          page: 0,
                          queryText: categoryProvider.agreementSearchController.text,
                        );
                      } else {
                        categoryProvider.fetchServiceAgreementsForSalesManagerBMRoute(
                          userRegionId,
                          routeNumber,
                          currentCategory.toUpperCase(),
                          start,
                          end,
                          page: 0,
                          queryText: categoryProvider.agreementSearchController.text,
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 15),
                      decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search,
                            color: whiteFFFF,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Search',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: whiteFFFF,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, smPro, _) {
                      return InkWell(
                        onTap: () {
                          categoryProvider.agreementSearchController.clear();
                          final now = DateTime.now();
                          homeProvider.initializeServiceAgreementDate(now);
                          smPro.selectRouteNumber("All");
                          categoryProvider.filterServiceAgreementsRouteWise("All");

                          final startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                          final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                          final currentCategory = categoryProvider.selectedSalesManagerCategory;

                          if (from == "home") {
                            categoryProvider.fetchServiceAgreementsForSalesManager(
                              userRegionId,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                          } else {
                            categoryProvider.fetchServiceAgreementsForSalesManagerBMRoute(
                              userRegionId,
                              routeNumber,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                          }
                        },
                        child: Container(
                            height: 44,
                            width: 44,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              border: Border.all(color: grey5454),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.replay,
                                size: 24,
                                color: black0000,
                              ),
                            )),
                      );
                    }
                  ),
                ],
              ),
              SizedBox(
                height: 16,
              ),
              Expanded(
                child: from == "ADMIN"
                    ? ServiceAgreementForAdmin(context) // ← Admin list widget
                    : ServiceAgreementForSalesManagerBM(userPhone: userPhone),
              ),
              if (from != "ADMIN")
                SalesManagerPaginationWidget(
                  userRegionId: userRegionId,
                  routeNumber: routeNumber,
                  from: from,
                )
            ],
          ),
        ));
  }

  Widget getContentForSelectedCategoryForSalesManager(
      String category, BuildContext context) {
    switch (category) {
      case "New":
        return SalesMAnagerNewServiceAgreement(context);
      case "Extra":
        return SalesMAnagerNewServiceAgreement2(context);
      case "Return":
        return SalesMAnagerNewServiceAgreement3(context);
      case "Lost":
        return SalesMAnagerNewServiceAgreement4(context);
      case "Cancel":
        return SalesMAnagerNewServiceAgreement5(context);
      default:
        return SalesMAnagerNewServiceAgreement6(context);
    }
  }
}

Widget ServiceAgreementForAdmin(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  return Consumer<AdminProvider>(
    builder: (context, adminPro, child) {
      return adminPro.serviceAgreementsByAdmin.isNotEmpty
          ? ListView.builder(
              itemCount: adminPro.serviceAgreementsByAdmin.length,
              shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var item = adminPro.serviceAgreementsByAdmin[index];
                return InkWell(
                  onTap: () => adminPro.toggleServiceAgreement(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    margin: const EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(7),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: item.customerName,
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: blue3F9D,
                            ),
                            Text_Widget(
                              text: item.agreementType,
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: item.buildingName,
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: '${item.totalPrice} AED',
                              fontSize: 12,
                              fontweight: FontWeight.w600,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            const Icon(Icons.call_outlined, size: 14),
                            const SizedBox(width: 4),
                            Text_Widget(
                              text: item.customerPhone,
                              fontSize: 11,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                            const SizedBox(width: 10),
                            const Icon(Icons.route_outlined, size: 14),
                            const SizedBox(width: 4),
                            Text_Widget(
                              text: item.route,
                              fontSize: 11,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                          ],
                        ),
                        if (item.isExpanded) ...[
                          sizedBoxHT10,
                          const Divider(thickness: 0.5),
                          Row(
                            children: [
                              const Icon(Icons.business, size: 14),
                              const SizedBox(width: 4),
                              Text_Widget(
                                text:
                                    '${item.buildingName} - ${item.buildingNumber}',
                                fontSize: 11,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            children: [
                              Text_Widget(
                                text: 'Floor: ${item.floor}',
                                fontSize: 11,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              const SizedBox(width: 10),
                              Text_Widget(
                                text: 'Room: ${item.roomNumber}',
                                fontSize: 11,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Text_Widget(
                            text:
                                'Date: ${DateFormat('dd/MM/yyyy').format(item.addedDate)}',
                            fontSize: 11,
                            fontweight: FontWeight.w400,
                            color: grey5454,
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            )
          : Container(
              height: height / 2,
              alignment: Alignment.center,
              child: const Text_Widget(
                text: "No Agreements Found!",
                fontSize: 13,
                fontweight: FontWeight.w500,
              ),
            );
    },
  );
}

List<String> Servicename = [
  "Deposit",
  "Facilities",
  "Deposit",
];

Widget SalesMAnagerNewServiceAgreement(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<MainProvider>(
    builder: (context, provider, child) {
      return Consumer<MainProvider>(builder: (context57, provider, child) {
        return provider.serviceAgreementsBySalesManager.isNotEmpty
            ? ListView.builder(
                itemCount: provider.serviceAgreementsBySalesManager.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context58, index) {
                  var item = provider.serviceAgreementsBySalesManager[index];
                  return InkWell(
                    onTap: () {
                      provider.toggleExtra(index);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      margin: const EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          item.fiveGallonBottle.deposit != 0
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text:
                                            "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text:
                                            "${item.fiveGallonBottle.deposit * item.fiveGallonBottle.depositPrice} AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                )
                              : const SizedBox.shrink(),
                          item.fiveGallonBottle.facility != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                          text:
                                              "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black),
                                      Text_Widget(
                                          text: item.agreementType == "LOST"
                                              ? item
                                                  .fiveGallonBottle.depositPrice
                                                  .toString()
                                              : "0 AED",
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(),
                          item.products.values
                                  .where(
                                      (e) => e.productCategory == "Pet Bottles")
                                  .toList()
                                  .isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: ListView.builder(
                                      itemCount: item.products.values
                                          .where((e) =>
                                              e.productCategory ==
                                              "Pet Bottles")
                                          .toList()
                                          .length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context5, int index) {
                                        var productItem = item.products.values
                                            .where((e) =>
                                                e.productCategory ==
                                                "Pet Bottles")
                                            .toList()[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 2),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                  text:
                                                      '${productItem.productName}(${productItem.quantity})',
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black),
                                              Text_Widget(
                                                  text:
                                                      '${productItem.price * productItem.quantity} AED',
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black)
                                            ],
                                          ),
                                        );
                                      }),
                                )
                              : const SizedBox.shrink(),
                          item.products.values
                                  .where(
                                      (e) => e.productCategory == "Accessories")
                                  .toList()
                                  .isNotEmpty
                              ? ListView.builder(
                                  itemCount: item.products.values
                                      .where((e) =>
                                          e.productCategory == "Accessories")
                                      .toList()
                                      .length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (BuildContext context5, int index) {
                                    var accessoriesItem = item.products.values
                                        .where((e) =>
                                            e.productCategory == "Accessories")
                                        .toList()[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                              text:
                                                  '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black),
                                          Text_Widget(
                                              text:
                                                  '${accessoriesItem.plans == "Sale" ? accessoriesItem.price * accessoriesItem.quantity : 0} AED',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black)
                                        ],
                                      ),
                                    );
                                  })
                              : const SizedBox.shrink(),
                          // Expanded content
                          if (item.isExpanded)
                            Column(
                              children: [
                                sizedBoxHT10,
                                const Divider(
                                  color: Colors.grey,
                                  endIndent: 3,
                                  indent: 3,
                                  thickness: 0.5,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/user 2.png",
                                      scale: 3,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: item.customerName,
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.call_outlined,
                                      size: 18,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: item.customerPhone,
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/corporate_fare.png",
                                      scale: 3,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text:
                                          "${item.buildingName} - ${item.buildingNumber}",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/Frame 15893.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.route,
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/iconservice.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.floor,
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/bed.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.roomNumber.isNotEmpty
                                              ? item.roomNumber
                                              : "",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT16,
                                Consumer<ServiceAgreementProviderForSalesMan>(
                                    builder:
                                        (context54, serviceProvider, child) {
                                  return serviceProvider.isGeneratePdf
                                      ? const SizedBox(
                                          height: 18,
                                          width: 18,
                                          child: CircularProgressIndicator(
                                            color: blue2C3F,
                                          ))
                                      : InkWell(
                                          onTap: () async {
                                            print(
                                                "Agreement Type: ${item.agreementType}");
                                            serviceProvider.isLoadingPdf(true);
                                            await ServiceAgreementsPdfExportInDb
                                                .shareServiceAgreementPdfHome(
                                                    agreementType: item
                                                            .agreementType
                                                            .isNotEmpty
                                                        ? item.agreementType[
                                                                0] +
                                                            item.agreementType
                                                                .substring(1)
                                                                .toLowerCase()
                                                        : "",
                                                    customerData: item,
                                                    serviceProvider:
                                                        serviceProvider,
                                                    totalAmount:
                                                        item.totalPrice,
                                                    userPhone: '',
                                                    context: context);
                                          },
                                          child: Container(
                                            height: height / 19,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: Colors.black,
                                                  width: 0.5),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/images/export.png",
                                                  scale: 3,
                                                ),
                                                const SizedBox(
                                                  width: 7,
                                                ),
                                                Text_Widget(
                                                  text: "Share Agreement",
                                                  fontSize: 13,
                                                  fontweight: wt500,
                                                )
                                              ],
                                            ),
                                          ),
                                        );
                                })
                              ],
                            ),
                          sizedBoxHT10,
                          // InkWell(
                          //   onTap: () {
                          //     value.toggle();
                          //   },
                          //   child: Container(
                          //       margin: EdgeInsets.only(top: 8),
                          //       padding: const EdgeInsets.all(4),
                          //       width: width / 1.2,
                          //       alignment: Alignment.center,
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(16),
                          //         color: whitebar,
                          //       ),
                          //       child: Text_Widget(
                          //         text: value.isExpanded
                          //             ? 'Show Less'
                          //             : 'Show More',
                          //         fontSize: font9,
                          //         color: Colors.black,
                          //         fontweight: wt500,
                          //       )),
                          // ),
                        ],
                      ),
                    ),
                  );
                })
            : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text_Widget(
                      text: "No Agreements Found!",
                      fontSize: 13,
                      fontweight: FontWeight.w500,
                    ),
                    sizedBoxHT5,
                    // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                    sizedBoxHT15,
                  ],
                ),
              );
      });
    },
  );
}

Widget SalesMAnagerNewServiceAgreement2(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4,
                                  color: black1111,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement3(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 3,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement4(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "40 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Lost",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        index == 0
                            ? RichText(
                                text: TextSpan(children: [
                                TextSpan(
                                    text: "40 AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: " - ",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: "40 AED",
                                    style: GoogleFonts.poppins(
                                      color: green34C7,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: " = ",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: "0 AED",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                              ]))
                            : Row(
                                children: [
                                  Text_Widget(
                                      text: '1',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: Colors.black),
                                  const SizedBox(width: 10),
                                  const Text(" | ",
                                      style: TextStyle(color: Colors.grey)),
                                  const SizedBox(width: 5),
                                  Text_Widget(
                                      text: '-20 AED',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: redFF3B30),
                                ],
                              ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement5(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return Amount",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement6(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "6.5 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '13 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4.7,
                                  color: black1111,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "2",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

class SalesManagerServiceAgreementScreenTabBar extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;

  const SalesManagerServiceAgreementScreenTabBar(
      {super.key,
      required this.onCategorySelected,
      required this.ServiceNew,
      required this.SerivceExtra,
      required this.ServiceReturn,
      required this.ServiceLost,
      required this.ServiceCancel});

  @override
  State<SalesManagerServiceAgreementScreenTabBar> createState() =>
      _SalesManagerServiceAgreementScreenTabBarState();
}

class _SalesManagerServiceAgreementScreenTabBarState
    extends State<SalesManagerServiceAgreementScreenTabBar> {
  String selectedCategory = "New";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      // height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("New"),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "New"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Center(
                      child: Text_Widget(
                        text: "New",
                        fontSize: 12,
                        fontweight: FontWeight.w400,
                        color: selectedCategory == "New"
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    Visibility(
                      visible:
                          selectedCategory == "New" && widget.ServiceNew > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceNew.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "New"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("Extra"),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Extra"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Extra",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Extra"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Extra" &&
                          widget.SerivceExtra > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            // height: 20,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.SerivceExtra.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Extra"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("Return"),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Return"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Return",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Return"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Return" &&
                          widget.ServiceReturn > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceReturn.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Return"
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("Lost"),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Lost"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Lost",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Lost"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible:
                          selectedCategory == "Lost" && widget.ServiceLost > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceLost.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Lost"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("Cancel"),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Cancel" ? blue3F9D : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Cancel",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Cancel"
                          ? Colors.white
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Cancel" &&
                          widget.ServiceCancel > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceCancel.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Cancel"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _showDateRangePickerDialog(
    BuildContext context,
    ServiceAgreementProviderForSalesMan dateProvider,
    MainProvider categoryProvider,
    String userRegionId,
    String routeNumber,
    String from,
) async {
  PickerDateRange? pickedRange;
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
                initialSelectedRange: dateProvider.serviceAgreementStartDate != null &&
                        dateProvider.serviceAgreementEndDate != null
                    ? PickerDateRange(
                        dateProvider.serviceAgreementStartDate!,
                        dateProvider.serviceAgreementEndDate!,
                      )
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
                        DateTime start = pickedRange!.startDate!;
                        DateTime end = pickedRange!.endDate!;
                        dateProvider.initializeServiceAgreementDateRange(start, end);

                        if (from == "ADMIN") {
                          DateTime firstDate = DateTime(start.year, start.month, start.day, 0, 0, 0);
                          DateTime endDate = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
                          final currentCategory = categoryProvider.selectedSalesManagerCategory;
                          final adminPro = Provider.of<AdminProvider>(context, listen: false);
                          adminPro.fetchServiceAgreementsForAdmin(
                            userRegionId,
                            routeNumber,
                            currentCategory.toUpperCase(),
                            firstDate,
                            endDate,
                          );
                        }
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

class SalesManagerPaginationWidget extends StatelessWidget {
  final String userRegionId;
  final String routeNumber;
  final String from;

  const SalesManagerPaginationWidget({
    Key? key,
    required this.userRegionId,
    required this.routeNumber,
    required this.from,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer2<MainProvider, ServiceAgreementProviderForSalesMan>(
      builder: (context, mainPro, datePro, child) {
        final currentCategory = mainPro.selectedSalesManagerCategory;
        final start = datePro.serviceAgreementStartDate ?? DateTime.now();
        final end = datePro.serviceAgreementEndDate ?? DateTime.now();

        return FirestorePaginationWidget(
          totalDocCount: mainPro.serviceAgreementDocCount,
          pageSize: mainPro.serviceAgreementPageSize,
          currentPageIndex: mainPro.serviceAgreementCurrentPageIndex,
          isLoading: mainPro.isLoadingService,
          callType: currentCategory,
          onPageSelected: (pageIndex, callType) {
            if (from == "home") {
              mainPro.fetchServiceAgreementsForSalesManager(
                userRegionId,
                currentCategory.toUpperCase(),
                start,
                end,
                page: pageIndex,
              );
            } else {
              mainPro.fetchServiceAgreementsForSalesManagerBMRoute(
                userRegionId,
                routeNumber,
                currentCategory.toUpperCase(),
                start,
                end,
                page: pageIndex,
              );
            }
          },
          onPreviousPage: () {
            if (from == "home") {
              mainPro.fetchServiceAgreementsForSalesManager(
                userRegionId,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex - 1,
              );
            } else {
              mainPro.fetchServiceAgreementsForSalesManagerBMRoute(
                userRegionId,
                routeNumber,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex - 1,
              );
            }
          },
          onNextPage: (callType) {
            if (from == "home") {
              mainPro.fetchServiceAgreementsForSalesManager(
                userRegionId,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex + 1,
              );
            } else {
              mainPro.fetchServiceAgreementsForSalesManagerBMRoute(
                userRegionId,
                routeNumber,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex + 1,
              );
            }
          },
        );
      },
    );
  }
}
