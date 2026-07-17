import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/all_new_enquiry_for_admin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:math' as math;

import '../../../../../Constants/fontWeights.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../Admin(web)/controllers/pagination_provider.dart';
import '../../../../Admin(web)/widgets/custom_dropdown_widget.dart';
import '../../../../Admin(web)/widgets/filter_buttons_for_admin.dart';
import '../../../../SalesManager/Widgets/custom_autocomplete_search.dart';

class BranchNewEnquiries extends StatelessWidget {
  String routeNo,regionID,regionName;
  BranchNewEnquiries({super.key,required this.routeNo,required this.regionID,required this.regionName});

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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(onPressed: (){
                          finish(context);
                        }, icon: Icon(Icons.arrow_back_ios)),
                        SizedBox(width: 20,),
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
                          sizedBoxHT10,
                          SizedBox(
                            height: 60,
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 210,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          border: Border.all(color: grey9B9B),
                                          borderRadius:
                                          BorderRadius.circular(30),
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
                                          controller:
                                          adminController.searchController,
                                          // onChanged: (value) {
                                          //   adminController.searchEnquiries(value); // Call search function on text change
                                          // },
                                          // textAlign: TextAlign.start,
                                          // textAlignVertical: TextAlignVertical.center,
                                          decoration: InputDecoration(
                                            contentPadding:
                                            const EdgeInsets.symmetric(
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

                                      // Enquiry By Dropdown
                                      SizedBox(
                                        width: 210,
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
                                                .fetchExecutivesByRegionRoute(
                                               regionID,
                                                val!,routeNo);
                                          },
                                          items: const [
                                            'Sales Executive',
                                            'Customer Care',
                                            'Salesman',
                                          ],
                                          showShadow: true,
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
                                          borderRadius: 30, width: 250,
                                          label: 'Search Executive Name',
                                          textColor: grey5454, fontSize: 16,
                                          fontWeight: wt400,
                                          selectedValue: adminController.selectedExecutive,
                                          onChanged: (val) => adminController.setSelectedExecutive(val),
                                          items: adminController .executiveList.isEmpty ? ['No staff found'] : adminController.executiveList, showShadow: true, ),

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
                                            fromDate: adWebPro.fromEnquiryDate ??
                                                DateTime.now().subtract(Duration(
                                                    hours: DateTime.now().hour,
                                                    minutes:
                                                    DateTime.now().minute,
                                                    seconds:
                                                    DateTime.now().second)),
                                            toDate: adWebPro.toEnquiryDate ??
                                                DateTime.now(),
                                            regionQuery:
                                            adWebPro.selectedCityRegion,
                                            routeQuery: adWebPro.selectedRoute,
                                            addedByType:
                                            adWebPro.selectedEnquiryBy.toString().toLowerCase(),
                                            statusQuery: 'SAVED',
                                            salesExecutive: adWebPro.selectedExecutive,
                                          );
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
                                Consumer<AdminProvider>(
                                    builder: (context3, adPro, _) {
                                      return InkWell(
                                        onTap: () {
                                          adminController.refreshRouteWise(routeNo,regionID,regionName);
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
                                  onTap: () {
                                    adminController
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
                                          "assets/web/images/excel icon.png",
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
                            child: SingleChildScrollView(
                              child: Center(
                                child: allContent(
                                    context, adWebPro.selectedCityRegion),
                              ),
                            ),
                          );
                        }),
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


    Widget _buildPagination(BuildContext context) {
      return Consumer<PaginationProvider>(
        builder: (context, paginationProvider, child) {
          final adminController = Provider.of<AdminWebProvider>(context, listen: false);
          final int totalItems = adminController.enquiryDocCount ?? 0;
          final int itemsPerPage = adminController.enquiryPageSize ?? 10;
          final int totalPages = totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
          final int currentPageIndex = adminController.enquiryCurrentPageIndex ?? 0;
          final int currentPageNumber = currentPageIndex + 1;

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
                      adminController.fetchSavedEnquiriesForRegionAndRoute(
                        adminController.selectedCityRegion ?? '',
                        adminController.selectedRoute ?? '',
                        adminController.fromEnquiryDate ?? DateTime.now().subtract(Duration(
                          hours: DateTime.now().hour,
                          minutes: DateTime.now().minute,
                          seconds: DateTime.now().second,
                        )),
                        adminController.toEnquiryDate ?? DateTime.now(),
                        pageIndex: currentPageIndex - 1,
                      );
                    }
                        : null,
                  ),
                  ...List.generate(
                    totalPages > 5 ? 5 : totalPages,
                        (index) {
                      int startPage = currentPageNumber > 3 ? currentPageNumber - 2 : 1;
                      if (startPage + 4 > totalPages)
                        startPage = (totalPages - 4).clamp(1, totalPages);
                      final pageNumber = startPage + index;
                      return _buildPageButton(
                        text: pageNumber.toString(),
                        isSelected: pageNumber == currentPageNumber,
                        onPressed: () {
                          adminController.fetchSavedEnquiriesForRegionAndRoute(
                            regionID,
                            routeNo,
                            adminController.fromEnquiryDate ?? DateTime.now().subtract(Duration(
                              hours: DateTime.now().hour,
                              minutes: DateTime.now().minute,
                              seconds: DateTime.now().second,
                            )),
                            adminController.toEnquiryDate ?? DateTime.now(),
                            pageIndex: pageNumber - 1,
                          );
                        },
                      );
                    },
                  ),
                  _buildPageButton(
                    icon: Icons.chevron_right,
                    onPressed: currentPageIndex < totalPages - 1
                        ? () {
                      print((currentPageIndex + 1));
                      print(' KJFNRJKFKRF '+adminController.selectedCityRegion+' '+adminController.selectedRoute.toString());
                      adminController.fetchSavedEnquiriesForRegionAndRoute(
                        adminController.selectedCityRegion ?? '',  // ← Use controller's stored value
                        adminController.selectedRoute ?? '',
                        adminController.fromEnquiryDate ?? DateTime.now().subtract(Duration(
                          hours: DateTime.now().hour,
                          minutes: DateTime.now().minute,
                          seconds: DateTime.now().second,
                        )),
                        adminController.toEnquiryDate ?? DateTime.now(),
                        pageIndex: currentPageIndex + 1,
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
    }  Widget _buildPageButton({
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
class BranchNewEnquiriesGM extends StatelessWidget {
  String routeNo,regionID,regionName;
  BranchNewEnquiriesGM({super.key,required this.routeNo,required this.regionID,required this.regionName});

  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  Timer? _debounce;
  @override
  Widget build(BuildContext context) {
    print("regionIdpasssssssssssssssssss"+regionID);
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(onPressed: (){
                          finish(context);
                        }, icon: Icon(Icons.arrow_back_ios)),
                        SizedBox(width: 20,),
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
                          sizedBoxHT10,
                          SizedBox(
                            height: 60,
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 210,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          border: Border.all(color: grey9B9B),
                                          borderRadius:
                                          BorderRadius.circular(30),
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
                                          controller:
                                          adminController.searchController,
                                          // onChanged: (value) {
                                          //   adminController.searchEnquiries(value); // Call search function on text change
                                          // },
                                          // textAlign: TextAlign.start,
                                          // textAlignVertical: TextAlignVertical.center,
                                          decoration: InputDecoration(
                                            contentPadding:
                                            const EdgeInsets.symmetric(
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

                                      // Enquiry By Dropdown
                                      SizedBox(
                                        width: 210,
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
                                                .fetchExecutivesByRegionRoute(
                                               regionID,
                                                val!,routeNo);
                                          },
                                          items: const [
                                            'Sales Executive',
                                            'Customer Care',
                                            'Salesman',
                                          ],
                                          showShadow: true,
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
                                          borderRadius: 30, width: 250,
                                          label: 'Search Executive Name',
                                          textColor: grey5454, fontSize: 16,
                                          fontWeight: wt400,
                                          selectedValue: adminController.selectedExecutive,
                                          onChanged: (val) => adminController.setSelectedExecutive(val),
                                          items: adminController .executiveList.isEmpty ? ['No staff found'] : adminController.executiveList, showShadow: true, ),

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
                                         print("reouteeeeeeeeeeeeeeeeee"+adWebPro.selectedRoute.toString(),);
                                         print("reouteeeeeeeeeeeeeeeeee"+adWebPro.selectedRoute.toString(),);
                                         final cleanAddedByType = adWebPro.selectedEnquiryBy?.toString().toLowerCase();
                                         final isValidAddedByType = cleanAddedByType != null &&
                                             cleanAddedByType.isNotEmpty &&
                                             cleanAddedByType != "null";
                                          adWebPro.fetchInitialEnquiriesAlgoliaGM(
                                            queryText:
                                            adWebPro.searchController.text,
                                            fromDate: adWebPro.fromEnquiryDate ??
                                                DateTime.now().subtract(Duration(
                                                    hours: DateTime.now().hour,
                                                    minutes:
                                                    DateTime.now().minute,
                                                    seconds:
                                                    DateTime.now().second)),
                                            toDate: adWebPro.toEnquiryDate ??
                                                DateTime.now(),
                                            regionQuery:
                                            adWebPro.selectedCityRegion,
                                            routeQuery: adWebPro.selectedRoute,
                                            addedByType: isValidAddedByType ? cleanAddedByType : null,
                                            statusQuery: 'SAVED',
                                            salesExecutive: adWebPro.selectedExecutive,
                                          );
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
                                Consumer<AdminProvider>(
                                    builder: (context3, adPro, _) {
                                      return InkWell(
                                        onTap: () {
                                          adminController.refreshRouteWiseGM(routeNo,regionID,regionName);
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
                                  onTap: () {
                                    adminController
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
                                          "assets/web/images/excel icon.png",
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
                            child: SingleChildScrollView(
                              child: Center(
                                child: allContent(
                                    context, adWebPro.selectedCityRegion),
                              ),
                            ),
                          );
                        }),
                  ],
                ),
              ),
            ),
          ),
          // sizedBoxHT3,
          // Consumer<AdminWebProvider>(builder: (context, adWebPro, _) {
          //   return adWebPro.filteradminEnquiriesList.isNotEmpty
          //       ? Padding(
          //       padding: const EdgeInsets.only(top: 10),
          //       child: _buildPagination(context))
          //       : const SizedBox();
          // }),
        ],
      ),
    );
  }


    Widget _buildPagination(BuildContext context) {
      return Consumer<PaginationProvider>(
        builder: (context, paginationProvider, child) {
          final adminController = Provider.of<AdminWebProvider>(context, listen: false);
          final int totalItems = adminController.enquiryDocCount ?? 0;
          final int itemsPerPage = adminController.enquiryPageSize ?? 10;
          final int totalPages = totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
          final int currentPageIndex = adminController.enquiryCurrentPageIndex ?? 0;
          final int currentPageNumber = currentPageIndex + 1;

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
                      adminController.fetchSavedEnquiriesForRegionAndRoute(
                        adminController.selectedCityRegion ?? '',
                        adminController.selectedRoute ?? '',
                        adminController.fromEnquiryDate ?? DateTime.now().subtract(Duration(
                          hours: DateTime.now().hour,
                          minutes: DateTime.now().minute,
                          seconds: DateTime.now().second,
                        )),
                        adminController.toEnquiryDate ?? DateTime.now(),
                        pageIndex: currentPageIndex - 1,
                      );
                    }
                        : null,
                  ),
                  ...List.generate(
                    totalPages > 5 ? 5 : totalPages,
                        (index) {
                      int startPage = currentPageNumber > 3 ? currentPageNumber - 2 : 1;
                      if (startPage + 4 > totalPages)
                        startPage = (totalPages - 4).clamp(1, totalPages);
                      final pageNumber = startPage + index;
                      return _buildPageButton(
                        text: pageNumber.toString(),
                        isSelected: pageNumber == currentPageNumber,
                        onPressed: () {
                          adminController.fetchSavedEnquiriesForRegionAndRoute(
                            regionID,
                            routeNo,
                            adminController.fromEnquiryDate ?? DateTime.now().subtract(Duration(
                              hours: DateTime.now().hour,
                              minutes: DateTime.now().minute,
                              seconds: DateTime.now().second,
                            )),
                            adminController.toEnquiryDate ?? DateTime.now(),
                            pageIndex: pageNumber - 1,
                          );
                        },
                      );
                    },
                  ),
                  _buildPageButton(
                    icon: Icons.chevron_right,
                    onPressed: currentPageIndex < totalPages - 1
                        ? () {
                      print((currentPageIndex + 1));
                      print(' KJFNRJKFKRF '+adminController.selectedCityRegion+' '+adminController.selectedRoute.toString());
                      adminController.fetchSavedEnquiriesForRegionAndRoute(
                        adminController.selectedCityRegion ?? '',  // ← Use controller's stored value
                        adminController.selectedRoute ?? '',
                        adminController.fromEnquiryDate ?? DateTime.now().subtract(Duration(
                          hours: DateTime.now().hour,
                          minutes: DateTime.now().minute,
                          seconds: DateTime.now().second,
                        )),
                        adminController.toEnquiryDate ?? DateTime.now(),
                        pageIndex: currentPageIndex + 1,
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
    }  Widget _buildPageButton({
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
