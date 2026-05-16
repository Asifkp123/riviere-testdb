import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/all_new_enquiry_for_admin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/pagination_provider.dart';
import '../../models/adminModels.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'dart:math' as math;

class NewEnquiresForAdmin extends StatelessWidget {
  String? from;
  NewEnquiresForAdmin({super.key, this.from});

  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  Timer? _debounce;
  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminWebProvider>(context);
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final selectedCategory = Provider.of<AdminWebProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);
    final pagePro = Provider.of<PaginationProvider>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          SizedBox(
            height: height / 1.13,
            child: Container(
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
                child: Column(
                  children: [
                    from == "gm"
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.pop(context); // back action
                                    },
                                    child: const Icon(
                                      Icons.arrow_back_ios_new,
                                      size: 20,
                                      color: black1111,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text_Widget(
                                    text: 'New Enquiry',
                                    fontSize: 22,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'New Enquiry',
                                fontSize: 22,
                                fontweight: wt500,
                                color: black1111,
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
                      child: Column(
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Consumer<AdminWebProvider>(
                              //     builder: (context1, adWebPro, _) {
                              //   return Expanded(
                              //     child: Align(
                              //       alignment: Alignment.centerLeft,
                              //       child: FilterButtonsForAdmin(
                              //         unSelectedColor: whiteFFFF,
                              //         borderColor: grey9B9B,
                              //         unSelectedTextColor: grey5454,
                              //         items: [
                              //           // Add 'All' filter item first
                              //           FilterItem(
                              //             name: 'All',
                              //             count: adWebPro.enquiryDocCount,
                              //           ),
                              //           // Generate filter items from regionList with route counts
                              //           // ...dateProvider.regionList.map((region) {
                              //           //   final int count = adminController.adminenquiriesList
                              //           //       .where((enq) => enq.region?.trim() == region.regionName)
                              //           //       .length;
                              //           //
                              //           //   return FilterItem(
                              //           //     name: region.regionName,
                              //           //     count: count,
                              //           //   );
                              //           // }).toList(),
                              //           ...dateProvider.regionList
                              //               .map((region) {
                              //             return FilterItem(
                              //               name: region.regionName,
                              //               count: adWebPro.enquiryDocCount,
                              //             );
                              //           }).toList(),
                              //         ],
                              //         onItemSelected: (item) {
                              //           // if (_debounce?.isActive ?? false) _debounce?.cancel();
                              //           //
                              //           // _debounce = Timer(const Duration(milliseconds: 500), () {
                              //           adWebPro.setSelectedCity(item.name);
                              //           // });
                              //         },
                              //       ),
                              //     ),
                              //   );
                              // }),
                              Container(
                                width: 310,
                                height: 50,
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
                                  controller: adminController.searchController,
                                  // onChanged: (value) {
                                  //   adminController.searchEnquiries(value); // Call search function on text change
                                  // },
                                  // textAlign: TextAlign.start,
                                  // textAlignVertical: TextAlignVertical.center,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 15),
                                    hintText: "Search here",
                                    hintStyle: TextStyle(
                                        color: grey5454,
                                        fontSize: 16,
                                        fontWeight: wt400),
                                    border: InputBorder.none,
                                    prefixIcon: const Icon(Icons.search,
                                        color: black1111),
                                  ),
                                ),
                              ),
                                                  const SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {
                                  adminController.selectDateFilter(context);
                                },
                                child: Container(
                                  width: 310,
                                  padding: EdgeInsets.only(
                                      top: width / 128,
                                      bottom: width / 128,
                                      left: width / 80,
                                      right: width / 80),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                        color: grey9B9B, width: 1),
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
                                    color: Colors.white,
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: adminController
                                                          .fromEnquiryDate !=
                                                      null &&
                                                  adminController
                                                          .toEnquiryDate !=
                                                      null
                                              ? (DateFormat('dd/MM/yyyy').format(
                                                          adminController
                                                              .fromEnquiryDate!) ==
                                                      DateFormat('dd/MM/yyyy')
                                                          .format(adminController
                                                              .toEnquiryDate!)
                                                  ? DateFormat('dd/MM/yyyy')
                                                      .format(adminController
                                                          .fromEnquiryDate!)
                                                  : '${DateFormat('dd/MM/yyyy').format(adminController.fromEnquiryDate!)} - ${DateFormat('dd/MM/yyyy').format(adminController.toEnquiryDate!)}')
                                              : 'Date Filter',
                                          fontSize: width / 91.83,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                        sizedBoxWT10,
                                        Icon(
                                          Icons.calendar_month,
                                          size: width / 53.33,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                                                  const SizedBox(width: 10),
                              SizedBox(
                                width: 210,
                                height: 50,
                                child: CustomDropdownWidget(
                                  title: '',
                                  showTitle: false,
                                  borderColor: grey9B9B,
                                  borderRadius: 30,
                                  width: 250,
                                  label: 'Select Region',
                                  textColor: grey5454,
                                  fontSize: 16,
                                  fontWeight: wt400,
                                  selectedValue: adminController
                                      .selectedCityRegion,
                                  onChanged: (val) async {
                                    selectedCategory
                                        .setSelectedCity(val!);
                                  },
                                  items: dateProvider.regionsList
                                      .map((e) => e.regionName ?? '')
                                      .toList(),
                                  showShadow: true,
                                ),
                              ),
                              const SizedBox(width: 10),
                              // sizedBoxWT10,
                              Consumer2<AdminWebProvider,
                                  AdminProvider>(
                                  builder:
                                      (context1, adWebPro, adPro, _) {
                                    return SizedBox(
                                      width: 210,
                                      height: 50, // Adjust width as needed
                                      child: CustomAutocompleteForRoute(
                                        controller:
                                        adWebPro.routeController,
                                        key: ValueKey(
                                            adWebPro.selectedCityRegion),
                                        showTitle: false,
                                        title: "",
                                        hintText: "Select Routes",
                                        hintTextSize: 16,
                                        options: adPro.getRoutesByRegion(
                                            context,
                                            adWebPro.selectedCityRegion),
                                        onSelected: (String? selection) {
                                          if (selection != null) {
                                            adWebPro.setSelectedRoute(
                                                selection);
                                            print(
                                                'Selected Route: $selection');
                                          }
                                        },
                                        onChanged: (value) {
                                          if (value.isEmpty) {
                                            adWebPro.setSelectedRoute('');
                                            adWebPro.routeController
                                                .clear();
                                            print('Route cleared');
                                          }
                                        },
                                        borderRadius: 30,
                                        borderColor: grey9B9B,
                                        showShadow: true,
                                      ),
                                    );
                                  }),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: 200,
                                height: 50,
                                child: CustomDropdownWidget(
                                  title: '',
                                  showTitle: false,
                                  borderColor: grey9B9B,
                                  borderRadius: 30,
                                  width: 250,
                                  label: 'Enquiry By',
                                  textColor: grey5454,
                                  fontSize: 16,
                                  fontWeight: wt400,
                                  selectedValue:
                                  adminController.selectedEnquiryBy,
                                  onChanged: (val) async {
                                    adminController
                                        .setSelectedEnquiryBy(val);
                                    await adminController
                                        .fetchExecutivesByRegion(
                                        adminController
                                            .selectedCityRegion,
                                        val!);
                                  },
                                  items: const [
                                    'Sales Executive',
                                    'Customer Care',
                                    'Salesman',
                                  ],
                                  showShadow: true,
                                ),
                              ),
                            ],
                                                    ),
                          ),
                        sizedBoxHT10,
                        SizedBox(
                          height: 60,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  children: [
                                 const SizedBox(width: 10),
                                    SizedBox(
                                      width: 210,
                                      height: 50,
                                      child: CustomDropdownWidget(
                                        title: '',
                                        showTitle: false,
                                        borderColor: grey9B9B,
                                        borderRadius: 30,
                                        width: 250,
                                        label: 'Search Staff Name',
                                        textColor: grey5454,
                                        fontSize: 16,
                                        fontWeight: wt400,
                                        selectedValue:
                                            adminController.selectedExecutive,
                                        onChanged: (val) => adminController
                                            .setSelectedExecutive(val),
                                        items: adminController
                                                .executiveList.isEmpty
                                            ? ['No staff found']
                                            : adminController.executiveList,
                                        showShadow: true,
                                      ),
                                    ),

                                    const SizedBox(width: 10),
                                    // Building Name Dropdown
                                    SizedBox(
                                      width: 210,
                                      height: 50,
                                      child: CustomAutocompleteForRoute(
                                        title: '',
                                        showTitle: false,
                                        borderColor: grey9B9B,
                                        borderRadius: 30,
                                        width: 250,
                                        hintText: 'Building Name',
                                        hintTextColor: grey5454,
                                        hintTextSize: 16,
                                        hintTextWeight: wt400,
                                        options: adminController.enquiryBuildingNameList,
                                        controller: adminController.buildingNameFilterController,
                                        onSelected: (val) {
                                          adminController.setSelectedEnquiryBuildingName(val);
                                        },
                                        onChanged: (val) {
                                          if (val.isEmpty) {
                                            adminController.setSelectedEnquiryBuildingName(null);
                                          }
                                        },
                                        showShadow: true,
                                      ),
                                    ),

                                    const SizedBox(width: 10),
                                    // Building Number Dropdown
                                    SizedBox(
                                      width: 210,
                                      height: 50,
                                      child: CustomAutocompleteForRoute(
                                        title: '',
                                        showTitle: false,
                                        borderColor: grey9B9B,
                                        borderRadius: 30,
                                        width: 250,
                                        hintText: 'Building Number',
                                        hintTextColor: grey5454,
                                        hintTextSize: 16,
                                        hintTextWeight: wt400,
                                        options: adminController.enquiryBuildingNumberList,
                                        controller: adminController.buildingNumberFilterController,
                                        onSelected: (val) {
                                          adminController.setSelectedEnquiryBuildingNumber(val);
                                        },
                                        onChanged: (val) {
                                          if (val.isEmpty) {
                                            adminController.setSelectedEnquiryBuildingNumber(null);
                                          }
                                        },
                                        showShadow: true,
                                      ),
                                    ),

                                    const SizedBox(width: 10),
                                    // Location Dropdown
                                    SizedBox(
                                      width: 210,
                                      height: 50,
                                      child: CustomAutocompleteForRoute(
                                        title: '',
                                        showTitle: false,
                                        borderColor: grey9B9B,
                                        borderRadius: 30,
                                        width: 250,
                                        hintText: 'Location',
                                        hintTextColor: grey5454,
                                        hintTextSize: 16,
                                        hintTextWeight: wt400,
                                        options: adminController.enquiryLocationList,
                                        controller: adminController.locationFilterController,
                                        onSelected: (val) {
                                          adminController.setSelectedEnquiryLocation(val);
                                        },
                                        onChanged: (val) {
                                          if (val.isEmpty) {
                                            adminController.setSelectedEnquiryLocation(null);
                                          }
                                        },
                                        showShadow: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Search Executive Name TextField

                              // const SizedBox(width: 67),
                              const Spacer(),

                              // Search Button
                              // In the NewEnquiresForAdmin widget, update the Search button
                              Consumer<AdminWebProvider>(
                                  builder: (context1, adWebPro, _) {
                                return GestureDetector(
                                  onTap: () {
                                    adWebPro.fetchInitialEnquiriesAlgolia(
                                      queryText:
                                          adWebPro.searchController.text,
                                      fromDate: adWebPro.fromEnquiryDate,
                                      toDate: adWebPro.toEnquiryDate,
                                      regionQuery:
                                          adWebPro.selectedCityRegion,
                                      routeQuery: adWebPro.selectedRoute,
                                      addedByType: adWebPro.selectedEnquiryBy,
                                      statusQuery: 'SAVED',
                                      salesExecutive:
                                          adWebPro.selectedExecutive,
                                      buildingNameQuery:
                                          adWebPro.selectedEnquiryBuildingName,
                                      buildingNumberQuery:
                                          adWebPro.selectedEnquiryBuildingNumber,
                                      locationQuery:
                                          adWebPro.selectedEnquiryLocation,
                                    );
                                    // final fromDate = adminController
                                    //     .fromEnquiryDate ??
                                    //     DateTime.now().subtract(const Duration(days: 30));
                                    // final toDate = adminController.toEnquiryDate ??
                                    //     DateTime.now();
                                    // final selectedRoute = adminController
                                    //     .selectedRoute;
                                    // final enquiryBy = adminController
                                    //     .selectedEnquiryBy;
                                    // final executiveName = adminController
                                    //     .selectedExecutiveName;
                                    // print(fromDate.toString() + toDate.toString());
                                    // adminController.performSearch(
                                    //   context: context,
                                    //   fromDate: fromDate,
                                    //   toDate: toDate,
                                    //   selectedRoute: selectedRoute,
                                    //   enquiryBy: enquiryBy,
                                    //   executiveName: executiveName,
                                    // );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 15),
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(27),
                                    ),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.search, color: whiteFFFF),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                              const SizedBox(width: 15),
                              Consumer2<AdminProvider, AdminWebProvider>(
                                  builder: (context3, adPro, adWebPro, _) {
                                return InkWell(
                                  onTap: () {
                                    adWebPro.refresh();
                                    adPro.setSelectedLocRegions(
                                        'All', context);
                                    adPro.getRoutesByRegion(context, "All");
                                    adWebPro.setSelectedCity("All");
                                    adWebPro.setSelectedEnquiryBuildingName(null);
                                    adWebPro.setSelectedEnquiryBuildingNumber(null);
                                    adWebPro.setSelectedEnquiryLocation(null);
                                  },
                                  child: Container(
                                      height: 50,
                                      width: 50,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: grey),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.replay,
                                          size: 30,
                                          color: black0000,
                                        ),
                                      )),
                                );
                              }),
                              const SizedBox(width: 15),

                              // Download Button
                              InkWell(
                                onTap: () async {
                                await  adminController
                                      .downloadFilteredEnquiriesAsExcel();
                                },
                                child: Container(
                                  height: 50,
                                  // width: 200,
                                  padding: EdgeInsets.symmetric(
                                      horizontal:
                                          MediaQuery.of(context).size.width /
                                              106.6),
                                  decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0xFF333333),
                                        offset: Offset(0, 4),
                                        blurRadius: 10,
                                        spreadRadius: -2,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/excel icon.png",
                                        width: 35,
                                        height: 35,
                                      ),
                                      // SizedBox(
                                      //     width: MediaQuery
                                      //         .of(context)
                                      //         .size
                                      //         .width /
                                      //         300),
                                      // Text_Widget(
                                      //   text: "Download",
                                      //   fontSize: 18,
                                      //   fontweight: wt500,
                                      //   color: whiteFFFF,
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Consumer<AdminWebProvider>(
                        builder: (context2, adWebPro, _) {
                      return Expanded(
                        child: allContent(context, adWebPro.selectedCityRegion),
                      );
                    }),
                    // Expanded(
                    //   child: SingleChildScrollView(
                    //     child: Center(
                    //       child: getContentForSelectedCategory(
                    //         context,
                    //         selectedCategory.selectedCity,
                    //         width,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT3,
          Consumer<AdminWebProvider>(builder: (context, adWebPro, _) {
            return adWebPro.filteradminEnquiriesList.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: _buildPagination(context))
                : const SizedBox();
          }),
        ],
      ),
    );
  }

  // Widget getContentForSelectedCategory(BuildContext context, String category, double width) {
  //   final adminController = Provider.of<AdminWebProvider>(context);
  //   final paginationProvider = Provider.of<PaginationProvider>(context);
  //   // final paginatedEnquiries = paginationProvider.getPaginatedEnquiries(adminController.filteradminEnquiriesList);
  //
  //   print('getContentForSelectedCategory called with category: $category');
  //
  //   switch (category) {
  //     case "All":
  //       return allContent(context, 'All',);
  //     case "Abu Dhabi":
  //       return allContent(context, 'Abu Dhabi',);
  //     case "Dubai":
  //       return allContent(context, 'Dubai',);
  //     case "Ajman":
  //       return allContent(context, 'Ajman',);
  //     case "Al Ain":
  //       return allContent(context, 'Al Ain', );
  //     default:
  //       return const Center(child: Text("No Orders Available"));
  //   }
  // }

  Widget _buildPagination(BuildContext context) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        final adminController =
            Provider.of<AdminWebProvider>(context, listen: false);
        final int totalItems = adminController.enquiryDocCount ?? 0;
        final int itemsPerPage = adminController.enquiryPageSize ?? 10;
        final int totalPages =
            totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
        final int currentPageIndex =
            adminController.enquiryCurrentPageIndex ?? 0;
        final int currentPageNumber = currentPageIndex + 1;

        print(
            'Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPageNumber');

        return Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width - 32,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPageButton(
                  icon: Icons.chevron_left,
                  onPressed: currentPageIndex > 0
                      ? () {
                          print(
                              'Previous button pressed, currentPage: $currentPageNumber');
                          adminController.fetchEnquiriesAtPageAlgolia(
                            currentPageIndex - 1,
                            queryText: adminController.searchController.text,
                            fromDate: adminController.fromEnquiryDate,
                            toDate: adminController.toEnquiryDate,
                            regionQuery: adminController.selectedCityRegion,
                            statusQuery: 'SAVED',
                            routeQuery: adminController.selectedRoute,
                            addedByType: adminController.selectedEnquiryBy,
                            salesExecutive: adminController.selectedExecutive,
                            buildingNameQuery: adminController.selectedEnquiryBuildingName,
                            buildingNumberQuery: adminController.selectedEnquiryBuildingNumber,
                            locationQuery: adminController.selectedEnquiryLocation,
                          );
                        }
                      : null,
                ),
                ...List.generate(
                  totalPages > 5 ? 5 : totalPages,
                  (index) {
                    int startPage =
                        currentPageNumber > 3 ? currentPageNumber - 2 : 1;
                    if (startPage + 4 > totalPages)
                      startPage = (totalPages - 4).clamp(1, totalPages);
                    final pageNumber = startPage + index;
                    return _buildPageButton(
                      text: pageNumber.toString(),
                      isSelected: pageNumber == currentPageNumber,
                      onPressed: () {
                        print('Selecting page: $pageNumber');
                        adminController.fetchEnquiriesAtPageAlgolia(
                          pageNumber - 1,
                          queryText: adminController.searchController.text,
                          fromDate: adminController.fromEnquiryDate,
                          toDate: adminController.toEnquiryDate,
                          regionQuery: adminController.selectedCityRegion,
                          statusQuery: 'SAVED',
                          routeQuery: adminController.selectedRoute,
                          addedByType: adminController.selectedEnquiryBy,
                          salesExecutive: adminController.selectedExecutive,
                          buildingNameQuery: adminController.selectedEnquiryBuildingName,
                          buildingNumberQuery: adminController.selectedEnquiryBuildingNumber,
                          locationQuery: adminController.selectedEnquiryLocation,
                        );
                      },
                    );
                  },
                ),
                _buildPageButton(
                  icon: Icons.chevron_right,
                  onPressed: currentPageIndex < totalPages - 1
                      ? () {
                          adminController.fetchEnquiriesAtPageAlgolia(
                            currentPageIndex + 1,
                            queryText: adminController.searchController.text,
                            fromDate: adminController.fromEnquiryDate,
                            toDate: adminController.toEnquiryDate,
                            regionQuery: adminController.selectedCityRegion,
                            statusQuery: 'SAVED',
                            routeQuery: adminController.selectedRoute,
                            addedByType: adminController.selectedEnquiryBy,
                            salesExecutive: adminController.selectedExecutive,
                            buildingNameQuery: adminController.selectedEnquiryBuildingName,
                            buildingNumberQuery: adminController.selectedEnquiryBuildingNumber,
                            locationQuery: adminController.selectedEnquiryLocation,
                          );
                        }
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    print('Building page button: text=$text, isSelected=$isSelected');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? blue3F9D : whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: grey9B9B),
          ),
          child: Center(
            child: text != null
                ? Text_Widget(
                    text: text,
                    fontSize: 16,
                    fontweight: FontWeight.w500,
                    color: isSelected ? whiteFFFF : black1111,
                  )
                : Icon(
                    icon,
                    color: isSelected ? whiteFFFF : black1111,
                    size: 24,
                  ),
          ),
        ),
      ),
    );
  }
}

Widget customerCategoryBadge(String text) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7.5),
      decoration: BoxDecoration(
          color: blueF3FF, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/user.png',
              width: 11, height: 11, color: blue3F9D),
          sizedBoxWT5,
          Text(text,
              style: GoogleFonts.poppins(
                  fontSize: 10, color: blue3F9D, fontWeight: wt500)),
        ],
      ),
    );
