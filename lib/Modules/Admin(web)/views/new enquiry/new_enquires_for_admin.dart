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

class NewEnquiresForAdmin extends StatefulWidget {
  final String? from;
  const NewEnquiresForAdmin({super.key, this.from});

  @override
  State<NewEnquiresForAdmin> createState() => _NewEnquiresForAdminState();
}

class _NewEnquiresForAdminState extends State<NewEnquiresForAdmin> {
  final List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminController = Provider.of<AdminWebProvider>(context, listen: false);
      if (adminController.fromEnquiryDate == null || adminController.toEnquiryDate == null) {
        final now = DateTime.now();
        adminController.fromEnquiryDate = DateTime(now.year, now.month, now.day);
        adminController.toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
        adminController.selectedEnquiryPeriod = 'Today';
      }

      if (adminController.filteradminEnquiriesList.isEmpty && !adminController.isLoadingEnquiries) {
        adminController.fetchInitialEnquiriesAlgolia(
          queryText: adminController.searchController.text,
          fromDate: adminController.fromEnquiryDate,
          toDate: adminController.toEnquiryDate,
          regionQuery: adminController.selectedCityRegion,
          routeQuery: adminController.selectedRoute,
          addedByType: adminController.selectedEnquiryBy,
          statusQuery: 'All',
          salesExecutive: adminController.selectedExecutive,
          buildingNameQuery: adminController.selectedEnquiryBuildingName,
          buildingNumberQuery: adminController.selectedEnquiryBuildingNumber,
          locationQuery: adminController.selectedEnquiryLocation,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final adminController =
          Provider.of<AdminWebProvider>(context, listen: false);
      adminController.fetchNextPageEnquiries();
    }
  }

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
          Expanded(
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
                    widget.from == "gm"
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

                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Row 1
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(

                              children: [
                                //search
                                SizedBox(
                                  width: 310,
                                  height: 50,
                                  child: TextField(
                                    controller: adminController.searchController,
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.symmetric(
                                          vertical: 15),
                                      hintText: "Search here",
                                      hintStyle: TextStyle(
                                          color: grey5454,
                                          fontSize: 16,
                                          fontWeight: wt400),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide(color: grey9B9B),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide(color: grey9B9B),
                                      ),
                                      prefixIcon: const Icon(Icons.search,
                                          color: black1111),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                //date
                                GestureDetector(
                                  onTap: () {
                                    adminController.selectDateFilter(context);
                                  },
                                  child: Container(
                                    width: 310,
                                    height: 50,
                                    padding: EdgeInsets.only(
                                        top: width / 128,
                                        bottom: width / 128,
                                        left: width / 80,
                                        right: width / 80),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      border:
                                          Border.all(color: grey9B9B, width: 1),
                                      boxShadow: const [
                                        BoxShadow(
                                            color: Color(0x1A000000),
                                            offset: Offset(0, 4),
                                            blurRadius: 10,
                                            spreadRadius: -2),
                                        BoxShadow(
                                            color: Color(0x33000000),
                                            offset: Offset(0, 4),
                                            blurRadius: 10,
                                            spreadRadius: -2),
                                      ],
                                      color: Colors.white,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: adminController.fromEnquiryDate !=
                                                      null &&
                                                  adminController.toEnquiryDate !=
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
                                              : 'Select Date Range',
                                          fontSize: width / 91.83,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                        sizedBoxWT10,
                                        Icon(Icons.calendar_month,
                                            size: width / 53.33,
                                            color: black1111),
                                      ],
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
                                    selectedValue:
                                        adminController.selectedCityRegion,
                                    onChanged: (val) async {
                                      selectedCategory.setSelectedEnquiryBuildingName(null);
                                      selectedCategory.setSelectedEnquiryBuildingNumber(null);
                                      selectedCategory.setSelectedEnquiryLocation(null);
                                      selectedCategory.buildingNameFilterController.clear();
                                      selectedCategory.buildingNumberFilterController.clear();
                                      selectedCategory.locationFilterController.clear();
                                      selectedCategory.setSelectedCity(val!);
                                    },
                                    items: dateProvider.regionsList
                                        .map((e) => e.regionName ?? '')
                                        .toList(),
                                    showShadow: true,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                 Consumer<AdminWebProvider>(
                                     builder: (context1, adWebPro, _) {
                                   final isRegionSelected = adWebPro.selectedCityRegion != 'All' &&
                                       adWebPro.selectedCityRegion.isNotEmpty;
                                   return AbsorbPointer(
                                     absorbing: !isRegionSelected,
                                     child: SizedBox(
                                       width: 210,
                                       height: 50,
                                       child: CustomAutocompleteForRoute(
                                         controller: adWebPro.routeController,
                                         key: ValueKey('${adWebPro.selectedCityRegion}_${isRegionSelected}'),
                                         showTitle: false,
                                         title: "",
                                         hintText: "Select Routes",
                                         hintTextSize: 16,
                                         options: adWebPro.routeNumbersList,
                                         onSelected: (String? selection) {
                                           if (selection != null) {
                                             adWebPro.setSelectedRoute(selection);
                                           }
                                         },
                                         onChanged: (value) {
                                           if (value.isEmpty) {
                                             adWebPro.setSelectedRoute('');
                                             adWebPro.routeController.clear();
                                           }
                                         },
                                         borderRadius: 30,
                                         borderColor: isRegionSelected ? grey9B9B : Colors.grey[300],
                                         backgroundColor: isRegionSelected ? Colors.white : Colors.grey[100],
                                         showShadow: isRegionSelected,
                                       ),
                                     ),
                                   );
                                 }),
                                const SizedBox(width: 10),
                                Consumer<AdminWebProvider>(
                                    builder: (context1, adWebPro, _) {
                                    return SizedBox(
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
                                          adminController.setSelectedEnquiryBy(val);
                                          await adminController
                                              .fetchExecutivesByRegionRoute(
                                                  adminController.selectedCityRegion,
                                                  val!,
                                            adWebPro.routeController.text,
                                          );
                                        },
                                        items: const [
                                          'Sales Executive',
                                          'Customer Care',
                                          'Salesman'
                                        ],
                                        showShadow: true,
                                      ),
                                    );
                                  }
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          // Row 2
                          Row(
                            children: [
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
                                  onChanged: (val) =>
                                      adminController.setSelectedExecutive(val),
                                  items: adminController.executiveList.isEmpty
                                      ? ['No staff found']
                                      : adminController.executiveList,
                                  showShadow: true, 
                                ),
                              ),
                              const SizedBox(width: 10),
                              if ((adminController.selectedCityRegion != 'All' &&
                                  adminController.selectedCityRegion.isNotEmpty) ||
                                  (adminController.selectedEnquiryLocation != null &&
                                  adminController.selectedEnquiryLocation!.isNotEmpty)) ...[
                                SizedBox(
                                  width: 210,
                                  height: 50,
                                  child: CustomAutocompleteForRoute(
                                    key: ValueKey('${adminController.selectedCityRegion}_${adminController.selectedEnquiryLocation}'),
                                    title: '',
                                    showTitle: false,
                                    borderColor: grey9B9B,
                                    borderRadius: 30,
                                    width: 250,
                                    hintText: 'Building Name',
                                    hintTextColor: grey5454,
                                    hintTextSize: 16,
                                    hintTextWeight: wt400,
                                    options:
                                        adminController.enquiryBuildingNameList,
                                    controller: adminController
                                        .buildingNameFilterController,
                                    onSelected: (val) {
                                      adminController
                                          .setSelectedEnquiryBuildingName(val);
                                    },
                                    onChanged: (val) {
                                      if (val.isEmpty) {
                                        adminController
                                            .setSelectedEnquiryBuildingName(null);
                                      }
                                    },
                                    showShadow: true,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  width: 210,
                                  height: 50,
                                  child: CustomAutocompleteForRoute(
                                    key: ValueKey('${adminController.selectedCityRegion}_${adminController.selectedEnquiryLocation}'),
                                    title: '',
                                    showTitle: false,
                                    borderColor: grey9B9B,
                                    borderRadius: 30,
                                    width: 250,
                                    hintText: 'Building Number',
                                    hintTextColor: grey5454,
                                    hintTextSize: 16,
                                    hintTextWeight: wt400,
                                    options:
                                        adminController.enquiryBuildingNumberList,
                                    controller: adminController
                                        .buildingNumberFilterController,
                                    onSelected: (val) {
                                      adminController
                                          .setSelectedEnquiryBuildingNumber(val);
                                    },
                                    onChanged: (val) {
                                      if (val.isEmpty) {
                                        adminController
                                            .setSelectedEnquiryBuildingNumber(
                                                null);
                                      }
                                    },
                                    showShadow: true,
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ] else ...[
                                const SizedBox(),
                              ],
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
                                  controller:
                                      adminController.locationFilterController,
                                  onSelected: (val) {
                                    adminController
                                        .setSelectedEnquiryLocation(val);
                                  },
                                  onChanged: (val) {
                                    if (val.isEmpty) {
                                      adminController
                                          .setSelectedEnquiryLocation(null);
                                    }
                                  },
                                  showShadow: true,
                                ),
                              ),
                              const Spacer(),
                              // Search Button
                              Consumer<AdminWebProvider>(
                                  builder: (context1, adWebPro, _) {
                                return GestureDetector(
                                  onTap: () {
                                    adWebPro.fetchInitialEnquiriesAlgolia(
                                      queryText: adWebPro.searchController.text,
                                      fromDate: adWebPro.fromEnquiryDate,
                                      toDate: adWebPro.toEnquiryDate,
                                      regionQuery: adWebPro.selectedCityRegion,
                                      routeQuery: adWebPro.selectedRoute,
                                      addedByType: adWebPro.selectedEnquiryBy,
                                      statusQuery: 'All',
                                      salesExecutive:
                                          adWebPro.selectedExecutive,
                                      buildingNameQuery:
                                          adWebPro.selectedEnquiryBuildingName,
                                      buildingNumberQuery: adWebPro
                                          .selectedEnquiryBuildingNumber,
                                      locationQuery:
                                          adWebPro.selectedEnquiryLocation,
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 15),
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(27),
                                    ),
                                    child: const Icon(Icons.search,
                                        color: whiteFFFF),
                                  ),
                                );
                              }),
                              const SizedBox(width: 15),
                              Consumer2<AdminProvider, AdminWebProvider>(
                                  builder: (context3, adPro, adWebPro, _) {
                                return InkWell(
                                  onTap: () {
                                    adWebPro.refresh();
                                    adPro.setSelectedLocRegions('All', context);
                                    adPro.getRoutesByRegion(context, "All");
                                    adWebPro.setSelectedCity("All");
                                    adWebPro
                                        .setSelectedEnquiryBuildingName(null);
                                    adWebPro
                                        .setSelectedEnquiryBuildingNumber(null);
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
                                      child: Icon(Icons.replay,
                                          size: 30, color: black0000),
                                    ),
                                  ),
                                );
                              }),
                              const SizedBox(width: 15),
                              // Download Button
                              InkWell(
                                onTap: () async {
                                  print("excel list "+adminController.filteradminEnquiriesList.length.toString());
                                  await adminController
                                      .downloadFilteredEnquiriesAsExcelApi();
                                },
                                child: Container(
                                  height: 50,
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                          "assets/web/images/excel icon.png",
                                          width: 35,
                                          height: 35),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Consumer<AdminWebProvider>(
                        builder: (context2, adWebPro, _) {
                      return Expanded(
                        child: allContent(context, adWebPro.selectedCityRegion,
                            _scrollController),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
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
