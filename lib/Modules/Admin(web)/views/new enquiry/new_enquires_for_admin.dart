import 'package:flutter/material.dart';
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
import '../../widgets/custom_dropdown_widget.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'dart:math' as math;

class NewEnquiresForAdmin extends StatelessWidget {
  NewEnquiresForAdmin({super.key});

  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  final List<FilterItem> statusItems = [
    FilterItem(name: 'Enquiries', count: 100),
    FilterItem(name: 'Approved Enquiries', count: 40),
    FilterItem(name: 'Converted Leads', count: 20),
  ];

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminWebProvider>(context);
    final width = MediaQuery
        .of(context)
        .size
        .width;
    final height = MediaQuery
        .of(context)
        .size
        .height;
    final selectedCategory = Provider.of<AdminWebProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);
    final pagePro = Provider.of<PaginationProvider>(context);



    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          SizedBox(
            height: height/1.13,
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'New Enquires',
                          fontSize: 22,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        Container(
                          width: width / 8,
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
                          child: const TextField(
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
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: FilterButtonsForAdmin(
                                    unSelectedColor: whiteFFFF,
                                    borderColor: grey9B9B,
                                    unSelectedTextColor: grey5454,
                                    items: [
                                      FilterItem(name: 'All',
                                          count: adminController.enquiriesList
                                              .length),
                                      FilterItem(name: 'Abu Dhabi',
                                          count: adminController.enquiriesList
                                              .length),
                                      FilterItem(name: 'Dubai',
                                          count: adminController.enquiriesList
                                              .length),
                                      FilterItem(name: 'Ajman',
                                          count: adminController.enquiriesList
                                              .length),
                                      FilterItem(name: 'Al Ain',
                                          count: adminController.enquiriesList
                                              .length),
                                    ],
                                    onItemSelected: (item) {
                                      selectedCategory.setSelectedCity(item.name);
                                    },
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      adminController.selectFromDate(context);
                                    },
                                    child: Container(
                                      width: width / 6.90,
                                      padding: EdgeInsets.only(
                                          top: width / 128,
                                          bottom: width / 128,
                                          left: width / 80,
                                          right: width / 80),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(color: grey9B9B, width: 1),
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
                                          // mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text_Widget(
                                              text: adminController.fromEnquiryDate !=
                                                  null
                                                  ? DateFormat('dd/MM/yyyy').format(
                                                  adminController.fromEnquiryDate!)
                                                  : 'From Date',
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
                                  sizedBoxWT10,
                                  GestureDetector(
                                    onTap: () {
                                      adminController.selectToDate(context);
                                    },
                                    child: Container(
                                      width: width / 6.90,
                                      padding: EdgeInsets.only(
                                          top: width / 128,
                                          bottom: width / 128,
                                          left: width / 80,
                                          right: width / 80),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(color: grey9B9B, width: 1),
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
                                          // mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text_Widget(
                                              text: adminController.toEnquiryDate !=
                                                  null
                                                  ? DateFormat('dd/MM/yyyy')
                                                  .format(
                                                  adminController.toEnquiryDate!)
                                                  : 'To Date',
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
                                ],
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          SizedBox(
                            height:
                            60, // Set a definite height to avoid unbounded issues
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    children: [
                                      // Select Routes
                                      SizedBox(
                                        width: 210, // Adjust width as needed
                                        child: CustomAutocomplete(
                                          key: ValueKey(
                                              adminController.selectedCityRegion),
                                          showTitle: false,
                                          title: "",
                                          hintText: "Select Routes",
                                          hintTextSize: 16,
                                          options: dateProvider.getRoutesByRegion(
                                              context,
                                              adminController.selectedCityRegion),
                                          onSelected: (String? selection) {
                                            if (selection != null) {
                                              adminController.setSelectedRoute(
                                                  selection);
                                              print('Selected Route: $selection');
                                            }
                                          },
                                          borderRadius: 30,
                                          borderColor: grey9B9B,
                                          showShadow: true,
                                        ),
                                      ),
                                      const SizedBox(width: 10),

                                      // Enquiry By Dropdown
                                      SizedBox(
                                        width: 210,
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
                                          selectedValue: adminController
                                              .selectedEnquiryBy,
                                          onChanged: (val) =>
                                              adminController.setSelectedEnquiryBy(
                                                  val),
                                          items: const [
                                            'Sales Executive',
                                            'Call Center',
                                            'SalesMan',
                                          ],
                                          showShadow: true,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      SizedBox(
                                        width: 210,

                                        child:

                                        CustomDropdownWidget(
                                          title: '',
                                          showTitle: false,
                                          borderColor: grey9B9B,
                                          borderRadius: 30,
                                          width: 250,
                                          label: 'Search Executive Name',
                                          textColor: grey5454,
                                          fontSize: 16,
                                          fontWeight: wt400,
                                          selectedValue: adminController
                                              .selectedExecutiveName,
                                          onChanged: (val) =>
                                              adminController
                                                  .setSelectedExecutiveName(val),
                                          items: adminController.executiveList.isEmpty
                                              ? [
                                            'No staff found'
                                          ] // Pass a list with a placeholder string
                                              : adminController.executiveList,
                                          showShadow: true,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Search Executive Name TextField

                                // const SizedBox(width: 67),
                                Spacer(),
                                // Search Button
                                // In the NewEnquiresForAdmin widget, update the Search button
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 15),
                                  decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(27),
                                  ),
                                  child: GestureDetector(
                                    onTap: () {
                                      final fromDate = adminController
                                          .fromEnquiryDate ??
                                          DateTime.now().subtract(Duration(days: 30));
                                      final toDate = adminController.toEnquiryDate ??
                                          DateTime.now();
                                      final selectedRoute = adminController
                                          .selectedRoute;
                                      final enquiryBy = adminController
                                          .selectedEnquiryBy;
                                      final executiveName = adminController
                                          .selectedExecutiveName;
                                      print(fromDate.toString() + toDate.toString());
                                      adminController.performSearch(
                                        context: context,
                                        fromDate: fromDate,
                                        toDate: toDate,
                                        selectedRoute: selectedRoute,
                                        enquiryBy: enquiryBy,
                                        executiveName: executiveName,
                                      );
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.search, color: whiteFFFF),
                                        sizedBoxWT5,
                                        Text_Widget(
                                          text: 'Search',
                                          fontSize: 15,
                                          fontweight: FontWeight.w500,
                                          color: whiteF4F4,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 15),
                                InkWell(
                                  onTap: (){
                                    adminController.refresh(context);

                                  },
                                  child: Container(
                                      height: 50,
                                      width: 50,
                                      padding: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: grey),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.replay,
                                          size: 30,
                                          color: black0000,
                                        ),
                                      )),
                                ),
                                const SizedBox(width: 15),

                                // Download Button
                                InkWell(
                                  onTap: (){
                                    adminController.downloadFilteredEnquiriesAsExcel();
                                  },
                                  child: Container(
                                    height: 50,
                                    width: 200,
                                    padding: EdgeInsets.symmetric(
                                        horizontal:
                                        MediaQuery
                                            .of(context)
                                            .size
                                            .width / 106.6),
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
                                          "assets/images/excel icon.png",
                                          width: 35,
                                          height: 35,
                                        ),
                                        SizedBox(
                                            width: MediaQuery
                                                .of(context)
                                                .size
                                                .width /
                                                300),
                                        Text_Widget(
                                          text: "Download",
                                          fontSize: 18,
                                          fontweight: wt500,
                                          color: whiteFFFF,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: FilterButtonsForAdminWithCount(
                                        unSelectedTextColor: black0000,
                                        unSelectedColor: whiteF3F3,
                                        borderColor: Colors.transparent,
                                        borderRadius: 8,
                                        items: statusItems,
                                        onItemSelected: (item) {
                                          int index = statusItems.indexOf(item);
                                          dateProvider.setSelectedIndex(index);
                                        },
                                        isStatusFilter: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Expanded(
                      child: SingleChildScrollView(
                        child: Center(
                          child: getContentForSelectedCategory(
                            context,
                            selectedCategory.selectedCity,
                            width,
                          ),
                        ),
                      ),
                    ),


                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT3,
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: _buildPagination(context)
          ),
        ],
      ),
    );
  }

  Widget getContentForSelectedCategory(BuildContext context, String category, double width) {
    final adminController = Provider.of<AdminWebProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);
    final paginatedEnquiries = paginationProvider.getPaginatedEnquiries(adminController.filterEnquiriesList);
    print('getContentForSelectedCategory called with category: $category');

    switch (category) {
      case "All":
        return allContent(context, 'All', paginatedEnquiries);
      case "Abu Dhabi":
        return allContent(context, 'Abu Dhabi', paginatedEnquiries);
      case "Dubai":
        return allContent(context, 'Dubai', paginatedEnquiries);
      case "Ajman":
        return allContent(context, 'Ajman', paginatedEnquiries);
      case "Al Ain":
        return allContent(context, 'Al Ain', paginatedEnquiries);
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }

  Widget _buildPagination(BuildContext context) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        final adminController = Provider.of<AdminWebProvider>(context);
        final int totalItems = adminController.filterEnquiriesList.length;
        final int itemsPerPage = 10;
        final int totalPages = (totalItems / itemsPerPage).ceil();
        final int currentPage = paginationProvider.currentPage;

        print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');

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
                  onPressed: currentPage > 1
                      ? () {
                    print('Previous button pressed, currentPage: $currentPage');
                    paginationProvider.previousPage(totalItems: totalItems);
                  }
                      : null,
                ),
                ...List.generate(
                  totalPages > 5 ? 5 : totalPages,
                      (index) {
                    int startPage = currentPage > 3 ? currentPage - 2 : 1;
                    if (startPage + 4 > totalPages) startPage = (totalPages - 4).clamp(1, totalPages);
                    final pageNumber = startPage + index;
                    return _buildPageButton(
                      text: pageNumber.toString(),
                      isSelected: pageNumber == currentPage,
                      onPressed: () {
                        print('Selecting page: $pageNumber');
                        paginationProvider.setPage(pageNumber, totalItems: totalItems);
                      },
                    );
                  },
                ),
                _buildPageButton(
                  icon: Icons.chevron_right,
                  onPressed: currentPage < totalPages
                      ? () {
                    print('Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
                    paginationProvider.nextPage(totalItems);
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