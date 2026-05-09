import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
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
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../modalClass/MissingAndExcessModel.dart';

class ServiceAgreementScreen extends StatelessWidget {
  String userId;
  String userName;
  String userPhone;
  String userRegion;
  String userRegionId;
  ServiceAgreementScreen(
      {super.key,
      required this.userId,
      required this.userName,
      required this.userPhone,
      required this.userRegion,
      required this.userRegionId});

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
        context,
        listen: false);
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.serviceAgreementDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: blue3F9D),
          ),
          child: child!,
        );
      },
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.serviceAgreementDate) {
      dateProvider.initializeServiceAgreementDate(picked);
      DateTime firstDate = DateTime(picked.year, picked.month, picked.day);
      DateTime endDate =
          DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);
      final currentCategory = categoryProvider.selectedSalesManagerCategory;
      categoryProvider.fetchServiceAgreementsForSalesManager(
        userRegionId,
        currentCategory.toUpperCase(), // Use current category
        firstDate,
        endDate,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    final categoryProvider = Provider.of<MainProvider>(context);

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
            title: "Service Agreements",
            fontSize: 16,
            fontWeight: wt500,
            onBackPressed: () {
              Navigator.pop(context);
            },
            actions: [
              Consumer<MainProvider>(builder: (context57, provider, child) {
                return GestureDetector(
                    onTap: () {
                      provider.setHideTotalCount(true);
                    },
                    child: Icon(Icons.summarize_outlined));
              }),
              SizedBox(
                width: 8,
              )
            ]),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Consumer<MainProvider>(builder: (context57, provider, child) {
                  return provider.hideTotalCountBox
                      ? const SizedBox()
                      : Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          height: 65,
                          width: width,
                          decoration: BoxDecoration(
                            border: Border.all(color: whiteE6E6),
                            borderRadius: BorderRadius.circular(10.91),
                            color: blue3F9D,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Expanded(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Center(
                                        child: Text("NEW",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                    ),
                                    VerticalDivider(
                                        color: Colors.white,
                                        thickness: 1,
                                        endIndent: 5,
                                        indent: 5),
                                    Expanded(
                                      child: Center(
                                        child: Text("EXTRA",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                    ),
                                    VerticalDivider(
                                        color: Colors.white,
                                        thickness: 1,
                                        endIndent: 5,
                                        indent: 5),
                                    Expanded(
                                      child: Center(
                                        child: Text("RETURN",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                    ),
                                    VerticalDivider(
                                        color: Colors.white,
                                        thickness: 1,
                                        endIndent: 5,
                                        indent: 5),
                                    Expanded(
                                      child: Center(
                                        child: Text("LOST",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                    ),
                                    VerticalDivider(
                                        color: Colors.white,
                                        thickness: 1,
                                        endIndent: 5,
                                        indent: 5),
                                    Expanded(
                                      child: Center(
                                        child: Text("CANCEL",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Center(
                                        child: Text("${provider.countNewSA}",
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w300)),
                                      ),
                                    ),
                                    const VerticalDivider(
                                      color: Colors.white,
                                      thickness: 1,
                                      endIndent: 5,
                                      indent: 5,
                                    ),
                                    Expanded(
                                      child: Center(
                                        child: Text("${provider.countExtraSA}",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w300)),
                                      ),
                                    ),
                                    const VerticalDivider(
                                        color: Colors.white,
                                        thickness: 1,
                                        endIndent: 5,
                                        indent: 5),
                                    Expanded(
                                      child: Center(
                                        child: Text("${provider.countReturnSA}",
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w300)),
                                      ),
                                    ),
                                    const VerticalDivider(
                                        color: Colors.white,
                                        thickness: 1,
                                        endIndent: 5,
                                        indent: 5),
                                    Expanded(
                                      child: Center(
                                        child: Text("${provider.countLostSA}",
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w300)),
                                      ),
                                    ),
                                    const VerticalDivider(
                                        color: Colors.white,
                                        thickness: 1,
                                        endIndent: 5,
                                        indent: 5),
                                    Expanded(
                                      child: Center(
                                        child: Text("${provider.countCancelSA}",
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w300)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                }),
                Stack(
                  children: [
                    SalesManagerServiceAgreementScreenTabBar(
                      onCategorySelected: (category) {
                        final dateProvider =
                            Provider.of<ServiceAgreementProviderForSalesMan>(
                                context,
                                listen: false);
                        DateTime day = dateProvider.serviceAgreementDate;
                        DateTime firstDate =
                            DateTime(day.year, day.month, day.day);
                        DateTime endDate = DateTime(
                            day.year, day.month, day.day, 23, 59, 59, 999);
                        final smPro = Provider.of<SalesManagerMainProvider>(
                            context,
                            listen: false);
                        categoryProvider.setSalesManagerCategory(category);
                        // smPro.selectedRoute = "All"; // Removed to keep filter when switching tabs
                        categoryProvider.fetchServiceAgreementsForSalesManager(
                            userRegionId,
                            category.toUpperCase(),
                            firstDate,
                            endDate);
                      },
                      ServiceNew: categoryProvider
                          .filterserviceAgreementsBySalesManager.length,
                      SerivceExtra: categoryProvider
                          .filterserviceAgreementsBySalesManager.length,
                      ServiceReturn: categoryProvider
                          .filterserviceAgreementsBySalesManager.length,
                      ServiceLost: categoryProvider
                          .filterserviceAgreementsBySalesManager.length,
                      ServiceCancel: categoryProvider
                          .filterserviceAgreementsBySalesManager.length,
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
                    Container(
                      width: width / 2.25,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child:
                      // Consumer2<MainProvider,SalesManagerMainProvider>(
                      //     builder: (context32, mainPro,salesManagerPro, child) {
                      //     return Autocomplete<RoutesForSalesManagerModel>(
                      //       optionsBuilder: (TextEditingValue textEditingValue) async {
                      //         // Only show suggestions if no route is selected or text is being typed
                      //         final pattern = textEditingValue.text;
                      //         return salesManagerPro.salesManagerRoutes
                      //             .where((route) => route.routeName.toLowerCase().contains(pattern.toLowerCase()))
                      //             .toList();
                      //       },
                      //       displayStringForOption: (RoutesForSalesManagerModel option) => option.routeName,
                      //       fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                      //         // Initialize controller with the selected route only if not already set
                      //         if (controller.text != salesManagerPro.selectedRoute) {
                      //           controller.text = salesManagerPro.selectedRoute.isNotEmpty
                      //               ? salesManagerPro.selectedRoute
                      //               : '';
                      //         }
                      //         return TextField(
                      //           controller: controller,
                      //           focusNode: focusNode,
                      //           style: GoogleFonts.poppins(
                      //             fontSize: 14,
                      //             color: Colors.black,
                      //           ),
                      //           // Prevent re-selection of the same route and clear focus
                      //           onTap: () {
                      //             if (controller.text == salesManagerPro.selectedRoute) {
                      //               controller.clear();
                      //               salesManagerPro.notifyListeners();
                      //             }
                      //           },
                      //
                      //           decoration: InputDecoration(
                      //             hintText: "Route",
                      //             hintStyle: GoogleFonts.poppins(
                      //               height: 1.4,
                      //               fontSize: 14,
                      //               color: Colors.black,
                      //             ),
                      //             border: InputBorder.none,
                      //             contentPadding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                      //             suffixIcon: const Icon(Icons.keyboard_arrow_down),
                      //           ),
                      //           onSubmitted: (value) => onFieldSubmitted(),
                      //         );
                      //       },
                      //       optionsViewBuilder: (context, onSelected, options) {
                      //         return Align(
                      //           alignment: Alignment.topLeft,
                      //           child: Material(
                      //             elevation: 1.0,
                      //             borderRadius: BorderRadius.circular(14),
                      //             child: Container(
                      //               constraints: const BoxConstraints(maxHeight: 200,maxWidth:200),
                      //               decoration: BoxDecoration(
                      //                 color: Colors.white,
                      //                 borderRadius: BorderRadius.circular(14),
                      //                 boxShadow: [
                      //                   BoxShadow(
                      //                     color: Colors.black.withOpacity(0.1),
                      //                     spreadRadius: 1,
                      //                     blurRadius: 4,
                      //                     offset: const Offset(0, 2),
                      //                   ),
                      //                 ],
                      //               ),
                      //               child: options.isEmpty
                      //                   ? const Padding(
                      //                 padding: EdgeInsets.all(8.0),
                      //                 child: Text(
                      //                   'No routes found',
                      //                   style: TextStyle(
                      //                     fontSize: 14,
                      //                     fontFamily: "Poppins",
                      //                     color: Colors.black,
                      //                   ),
                      //                 ),
                      //               )
                      //                   : ListView.builder(
                      //                 shrinkWrap: true,
                      //                 itemCount: options.length,
                      //                 itemBuilder: (context, index) {
                      //                   final RoutesForSalesManagerModel suggestion = options.elementAt(index);
                      //                   return ListTile(
                      //
                      //                     title: Text(
                          //                       suggestion.routeName,
                      //                       style: const TextStyle(
                      //                         fontSize: 14,
                      //                         fontFamily: "Poppins",
                      //                         color: Colors.black,
                      //                       ),
                      //                     ),
                      //                     onTap: () => onSelected(suggestion),
                      //                   );
                      //                 },
                      //               ),
                      //             ),
                      //           ),
                      //         );
                      //       },
                      //       onSelected: (RoutesForSalesManagerModel suggestion) {
                      //         salesManagerPro.selectRouteNumber(suggestion.routeName);
                      //         final mainPro =Provider.of<MainProvider>(context, listen: false);
                      //         mainPro.filterServiceAgreementsRouteWise(suggestion.routeName);
                      //         FocusScope.of(context).unfocus(); // Unfocus after selection
                      //       },
                      //     );
                      //   }
                      // ),

                      Consumer2<MainProvider, SalesManagerMainProvider>(
                        builder: (context32, mainPro, salesManagerPro, child) {
                          return Autocomplete<RouteOrExecutiveModel>(
                            optionsBuilder: (TextEditingValue textEditingValue) async {
                              final pattern = textEditingValue.text.toLowerCase();

                              if (pattern.isEmpty || pattern == salesManagerPro.selectedRoute.toLowerCase()) {
                                return salesManagerPro.combinedRouteAndStaffList;
                              }
                              return salesManagerPro.combinedRouteAndStaffList
                                  .where((item) => item.displayName.toLowerCase().contains(pattern))
                                  .toList();
                            },
                            displayStringForOption: (RouteOrExecutiveModel option) => option.displayName,
                            fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                              if (controller.text != salesManagerPro.selectedRoute) {

                                controller.text = salesManagerPro.selectedRoute.isNotEmpty
                                    ? salesManagerPro.selectedRoute
                                    : '';
                              }
                              return TextField(
                                controller: controller,
                                focusNode: focusNode,
                                style: GoogleFonts.poppins(fontSize: 14, color: Colors.black),
                                onTap: () {
                                  if (controller.text == salesManagerPro.selectedRoute) {
                                    controller.clear();
                                    salesManagerPro.notifyListeners();
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Route / Sales Executive",
                                  hintStyle: GoogleFonts.poppins(
                                    height: 1.4,
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  suffixIcon: const Icon(Icons.keyboard_arrow_down),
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
                                    constraints: const BoxConstraints(maxHeight: 200, maxWidth: 200),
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
                                        'No results found',
                                        style: TextStyle(fontSize: 14, fontFamily: "Poppins", color: Colors.black),
                                      ),
                                    )
                                        : ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: options.length,
                                      itemBuilder: (context, index) {
                                        final RouteOrExecutiveModel suggestion = options.elementAt(index);
                                        return ListTile(
                                          title: Text(
                                            suggestion.displayName,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontFamily: "Poppins",
                                              color: Colors.black,
                                            ),
                                          ),
                                          subtitle: Text(
                                            suggestion.type == 'route' ? 'Route' : 'Sales Executive',
                                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                                          ),
                                          onTap: () => onSelected(suggestion),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              );
                            },
                            onSelected: (RouteOrExecutiveModel suggestion) {
                              salesManagerPro.selectRouteNumber(suggestion.displayName);
                              if (suggestion.type == 'route') {
                                mainPro.filterServiceAgreementsRouteWise(suggestion.displayName);
                              } else {
                                mainPro.filterServiceAgreementsExecutiveWise(suggestion.id,suggestion.displayName);
                              }
                              FocusScope.of(context).unfocus();
                            },
                          );
                        },
                      ),
                    ),

                    Container(
                      width: width / 2.25,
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
                  ],
                ),
                // SizedBox(
                //   height: 16,
                // ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Container(
                //       width: width / 2.25,
                //       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                //       decoration: BoxDecoration(
                //           color: blueDAEE,
                //           borderRadius: BorderRadius.circular(10)),
                //       child: Row(
                //         crossAxisAlignment: CrossAxisAlignment.center,
                //         children: [
                //           Image.asset(
                //             "assets/images/user-group.png",
                //             scale: 3,
                //             color: blue008E,
                //           ),
                //           const SizedBox(
                //             width: 5,
                //           ),
                //           Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text("4",
                //                   style: GoogleFonts.inter(
                //                     color: black1111,
                //                     fontWeight: FontWeight.w600,
                //                     fontSize: 16,
                //                   )),
                //               Text("Customers",
                //                   style: GoogleFonts.inter(
                //                     color: grey5454,
                //                     fontWeight: FontWeight.w500,
                //                     fontSize: 10,
                //                   )),
                //             ],
                //           )
                //         ],
                //       ),
                //     ),
                //     Container(
                //       width: width / 2.25,
                //       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                //       decoration: BoxDecoration(
                //           color: blueDAEE,
                //           borderRadius: BorderRadius.circular(10)),
                //       child: Row(
                //         crossAxisAlignment: CrossAxisAlignment.center,
                //         children: [
                //           Image.asset(
                //             "assets/images/waterbottle.png",
                //             scale: 3.6,
                //             color: blue008E,
                //           ),
                //           SizedBox(
                //             width: 5,
                //           ),
                //           Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text("8",
                //                   style: GoogleFonts.inter(
                //                     color: black1111,
                //                     fontWeight: FontWeight.w600,
                //                     fontSize: 16,
                //                   )),
                //               Text("5 Gallon Bottles",
                //                   style: GoogleFonts.inter(
                //                     color: grey5454,
                //                     fontWeight: FontWeight.w500,
                //                     fontSize: 10,
                //                   )),
                //             ],
                //           )
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                const SizedBox(
                  height: 16,
                ),
                Container(
                  width: width,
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
                            decoration: InputDecoration(
                              hintText: "Search Customer",
                              hintStyle: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                              border: InputBorder.none, // Remove default border
                            ),
                            style: GoogleFonts.poppins(
                              color: grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                            onChanged: (value) => categoryProvider
                                .searchServiceAgreementsSalesManagerCustomers(
                                    value),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Expanded(
                  child: ServiceAgreementForSalesManager(
                    userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                  ),
                  // child: getContentForSelectedCategoryForSalesManager(categoryProvider.selectedSalesManagerCategory,context),
                ),
              ],
            ),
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
