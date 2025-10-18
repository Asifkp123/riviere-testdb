import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/pagination_provider.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'all_content_for_phone_orders.dart';


class PhoneOrdersHomeForAdmin extends StatelessWidget {
  PhoneOrdersHomeForAdmin({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  final List<FilterItem> cityItemss = [
    FilterItem(name: 'All', count: 250),
    FilterItem(name: 'Abu Dhabi', count: 10),
    FilterItem(name: 'Sharjah', count: 5),
    FilterItem(name: 'Ajman', count: 5),
    FilterItem(name: 'Al Ain', count: 5),
  ];

  final List<FilterItem> statusItems = [
    FilterItem(name: 'PENDING', count: 250),
    FilterItem(name: 'COMPLETED', count: 10),
    FilterItem(name: 'CANCELLED', count: 5),
    FilterItem(name: 'RESHEDULED', count: 5),
  ];
  
List<String> statusItems2 =[
  "PENDING",
  'COMPLETED',
  'CANCELLED',
  'RESHEDULED',
];
List<String> cityItems =[
  "All",
  'Abu Dhabi',
  'Sharjah',
  'Ajman',
  'Al Ain',
  'Dubai'
];
Timer? _debounce;
  
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final adminController = Provider.of<AdminProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);
    final selectedCategory = Provider.of<AdminWebProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);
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
          child: Column(
            children: [
              // Header with search
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Phone Order',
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
                    child:  TextField(
                      controller: adminController.searchPhoneOrderController,
                      onChanged: (value) {
                        // adminController.searchPhoneOrders(value); // Call search function on text change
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
              // Filters container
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       flex: 2,
                    //       child: SingleChildScrollView(
                    //         scrollDirection: Axis.horizontal,
                    //         child: FilterButtonsForAdmin(
                    //           unSelectedColor: whiteFFFF,
                    //           borderColor: grey9B9B,
                    //           unSelectedTextColor: grey5454,
                    //           items: [
                    //             FilterItem(
                    //               name: 'All',
                    //               count: adminController.adminPhoneOrdersList.length,
                    //             ),
                    //             ...dateProvider.regionList.map((region) {
                    //               final int count = adminController.adminPhoneOrdersList
                    //                   .where((enq) => enq.region?.trim() == region.regionName)
                    //                   .length;
                    //
                    //               return FilterItem(
                    //                 name: region.regionName,
                    //                 count: count,
                    //               );
                    //             }).toList(),
                    //           ],
                    //           onItemSelected: (item) {
                    //             if (_debounce?.isActive ?? false) _debounce?.cancel();
                    //
                    //             _debounce = Timer(const Duration(milliseconds: 500), () {
                    //               final index = [
                    //                 FilterItem(
                    //                   name: 'All',
                    //                   count: adminController.adminPhoneOrdersList.length,
                    //                 ),
                    //                 ...dateProvider.regionList.map((region) {
                    //                   final int count = adminController.adminPhoneOrdersList
                    //                       .where((enq) => enq.region?.trim() == region.regionName)
                    //                       .length;
                    //                   return FilterItem(name: region.regionName, count: count);
                    //                 })
                    //               ].indexWhere((e) => e.name == item.name);
                    //
                    //               adminController.setSelectedCityIndex(index, item.name);
                    //             });
                    //           },
                    //         ),
                    //       ),
                    //     ),
                    //
                    //     sizedBoxWT10,
                    //     Expanded(
                    //       flex: 3,
                    //       child: Row(
                    //         children: [
                    //           Consumer<AdminProvider>(
                    //             builder: (context, adminController, child) {
                    //               final routeOptions = adminController.getRoutesByRegionsss(context, adminController.selectedCitys);
                    //               print('Selected City: ${adminController.selectedCitys}');
                    //               print('Route Options for CustomAutocomplete: $routeOptions');
                    //               return Expanded(
                    //                 child: CustomAutocomplete(
                    //                   key: ValueKey(adminController.selectedCitys),
                    //                   height: 44,
                    //                   title: "",
                    //                   hintText: "Routes",
                    //                   options: routeOptions,
                    //                   onSelected: (String? selection) {
                    //                     if (selection != null) {
                    //                       adminController.setSelectedRouteForPhoneOrder(selection);
                    //                       print('Selected Route: $selection');
                    //                     }
                    //                   },
                    //                   borderRadius: 30,
                    //                   borderColor: grey9B9B,
                    //                   showShadow: true,
                    //                   showTitle: false,
                    //                 ),
                    //               );
                    //             },
                    //           ),
                    //           sizedBoxWT10,
                    //
                    //           Expanded(
                    //             child: GestureDetector(
                    //               onTap: () {
                    //                 dateProvider.selectFromDatePhoneOrder(context);
                    //               },
                    //               child: Container(
                    //                 height: 44,
                    //                 padding: EdgeInsets.only(
                    //                   left: width / 80,
                    //                   right: width / 80,
                    //                 ),
                    //                 decoration: BoxDecoration(
                    //                   borderRadius: BorderRadius.circular(30),
                    //                   border: Border.all(
                    //                     color: grey9B9B,
                    //                     width: 1,
                    //                   ),
                    //                   boxShadow: const [
                    //                     BoxShadow(
                    //                       color: Color(0x1A000000),
                    //                       offset: Offset(0, 4),
                    //                       blurRadius: 10,
                    //                       spreadRadius: -2,
                    //                     ),
                    //                     BoxShadow(
                    //                       color: Color(0x33000000),
                    //                       offset: Offset(0, 4),
                    //                       blurRadius: 10,
                    //                       spreadRadius: -2,
                    //                     ),
                    //                   ],
                    //                   color: Colors.white,
                    //                 ),
                    //                 child: Row(
                    //                   crossAxisAlignment: CrossAxisAlignment.center,
                    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                   children: [
                    //                     Text_Widget(
                    //                       text: dateProvider.fromPhoneOrderDate != null
                    //                           ? DateFormat('dd/MM/yyyy').format(
                    //                           dateProvider.fromPhoneOrderDate!)
                    //                           : 'From Date',
                    //                       fontSize: width / 110.83,
                    //                       fontweight: wt400,
                    //                       color: grey5454,
                    //                     ),
                    //                     Icon(
                    //                       Icons.calendar_month,
                    //                       size: width / 70.33,
                    //                       color: black1111,
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //           sizedBoxWT10,
                    //           // To date picker
                    //           Expanded(
                    //             child: GestureDetector(
                    //               onTap: () {
                    //                 dateProvider.selectToDatePhoneOrder(context);
                    //               },
                    //               child: Container(
                    //                 height: 44,
                    //                 padding: EdgeInsets.only(
                    //                   left: width / 70,
                    //                   right: width / 70,
                    //                 ),
                    //                 decoration: BoxDecoration(
                    //                   borderRadius: BorderRadius.circular(30),
                    //                   border: Border.all(
                    //                     color: grey9B9B,
                    //                     width: 1,
                    //                   ),
                    //                   boxShadow: const [
                    //                     BoxShadow(
                    //                       color: Color(0x1A000000),
                    //                       offset: Offset(0, 4),
                    //                       blurRadius: 10,
                    //                       spreadRadius: -2,
                    //                     ),
                    //                     BoxShadow(
                    //                       color: Color(0x33000000),
                    //                       offset: Offset(0, 4),
                    //                       blurRadius: 10,
                    //                       spreadRadius: -2,
                    //                     ),
                    //                   ],
                    //                   color: Colors.white,
                    //                 ),
                    //                 child: Row(
                    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                   crossAxisAlignment: CrossAxisAlignment.center,
                    //                   children: [
                    //                     Text_Widget(
                    //                       text: dateProvider.toPhoneOrderDate != null
                    //                           ? DateFormat('dd/MM/yyyy')
                    //                           .format(dateProvider.toPhoneOrderDate!)
                    //                           : 'To Date',
                    //                       fontSize: width / 110.83,
                    //                       fontweight: wt400,
                    //                       color: grey5454,
                    //                     ),
                    //                     Icon(
                    //                       Icons.calendar_month,
                    //                       size: width / 70.33,
                    //                       color: black1111,
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    Row(
                      children: [
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  // color: Colors.red,
                                  height: 80,
                                  padding: const EdgeInsets.all(16),
                                  child: Consumer<AdminProvider>(
                                    builder: (context, value, child) {
                                      final selectedRegion = value.selectedRegions;
                                      var width = MediaQuery.of(context).size.width;

                                      return Row(
                                        children: [
                                          ///  Manually added "All" button
                                          Padding(
                                            padding: EdgeInsets.only(right: width / 80),
                                            child: InkWell(
                                              onTap: () async {
                                                // await value.fetchDsrStatusCounts(regionId: "All");
                                                // final selectedStatus = value.getSelectedStatus(); // you need this method or property
                                                // // await value.fetchDsrClearanceRequestsAdmin(
                                                // //   selectedStatus,
                                                // //   selectedRegion: "All",
                                                // // );
                                                value.setSelectedRegionForDSR("All");

                                                // value.setSelectedLocRegions("All", context);
                                                print("hsdcjshdk");
                                              },
                                              child: Container(
                                                height: 41,
                                                padding: EdgeInsets.symmetric(horizontal: width / 80),
                                                decoration: BoxDecoration(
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
                                                  border: Border.all(
                                                    color: value.selectedRegionForDSR == "All" ? blue3F9D : grey9B9B,
                                                    // color: selectedRegion == "All" ? blue3F9D : grey9B9B,
                                                    width: 1,
                                                  ),
                                                  color: value.selectedRegionForDSR == "All" ? blue3F9D : whiteFFFF,
                                                ),
                                                child: Center(
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        "All",
                                                        style: GoogleFonts.poppins(
                                                          textStyle: TextStyle(
                                                            fontSize: 15,
                                                            color: value.selectedRegionForDSR == "All" ? whiteFFFF : grey5454,
                                                            fontWeight: wt400,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Visibility(
                                                        visible: value.selectedRegionForDSR == "All",
                                                        child: Container(
                                                          width: width / 41.23,
                                                          height: 22,
                                                          padding: const EdgeInsets.symmetric(horizontal: 2),
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(18),
                                                            color: const Color(0x26FFFFFF),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              '${value.filterAdminPhoneOrdersList.length}',
                                                              // '${value.routeDocCount}',

                                                              style: GoogleFonts.poppins(
                                                                textStyle: TextStyle(
                                                                  color: whiteFFFF,
                                                                  fontSize: 15,
                                                                  fontWeight: wt400,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),


                                          SizedBox(
                                            width: width * 0.6, // Fixed width to prevent overflow
                                            height: 60,
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              scrollDirection: Axis.horizontal,
                                              itemCount: value.allRegionsList.length,
                                              itemBuilder: (context, index) {
                                                String currentStatus = index == 0 ? 'PENDING' : 'DSR_CLEARED';
                                                final item = value.allRegionsList[index];
                                                final bool isSelected = value.selectedRegionForDSR == item.regionID;

                                                return Padding(
                                                  padding: EdgeInsets.only(right: width / 80),
                                                  child: InkWell(
                                                    onTap: () async {
                                                      // await value.fetchDsrStatusCounts(regionId: item.regionID);

                                                      // final selectedStatus = value.getSelectedStatus();
                                                      // await value.fetchDsrClearanceRequestsAdmin(
                                                      //   selectedStatus,
                                                      //   selectedRegion: item.regionID,
                                                      // );
                                                      value.setSelectedRegionForDSR(item.regionID);
                                                      // await value.fetchDsrClearanceRequestsAdmin(
                                                      //   currentStatus,
                                                      //   selectedRegion: item.regionID,
                                                      // );
                                                    },
                                                    child: Container(
                                                      height: 41,
                                                      padding: EdgeInsets.symmetric(horizontal: width / 80),
                                                      decoration: BoxDecoration(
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
                                                        border: Border.all(
                                                          color: isSelected ? blue3F9D : grey9B9B,
                                                          width: 1,
                                                        ),
                                                        color: isSelected ? blue3F9D : whiteFFFF,
                                                      ),
                                                      child: Center(
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              item.regionName,
                                                              style: GoogleFonts.poppins(
                                                                textStyle: TextStyle(
                                                                  fontSize: 15,
                                                                  color: isSelected ? whiteFFFF : grey5454,
                                                                  fontWeight: wt400,
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(width: 8),
                                                            if (isSelected)
                                                              Container(
                                                                width: width / 41.23,
                                                                height: 22,
                                                                padding: const EdgeInsets.symmetric(horizontal: 2),
                                                                decoration: BoxDecoration(
                                                                  borderRadius: BorderRadius.circular(18),
                                                                  color: const Color(0x26FFFFFF),
                                                                ),
                                                                child: Center(
                                                                  child: Text(
                                                                    '${value.filterAdminPhoneOrdersList.length}',
                                                                    style: GoogleFonts.poppins(
                                                                      textStyle: TextStyle(
                                                                        color: whiteFFFF,
                                                                        fontSize: 15,
                                                                        fontWeight: wt400,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    dateProvider.selectFromDate(context);
                                  },
                                  child: Container(
                                    height: 44,

                                    padding: EdgeInsets.only(
                                      left: width / 80,
                                      right: width / 80,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: grey9B9B,
                                        width: 1,
                                      ),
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
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: dateProvider.fromDate != null
                                              ? DateFormat('dd/MM/yyyy').format(
                                              dateProvider.fromDate!)
                                              : 'From Date',
                                          fontSize: width / 91.83,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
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
                              // To date picker
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    dateProvider.selectToDate(context);
                                  },
                                  child: Container(
                                    height: 44,
                                    padding: EdgeInsets.only(
                                      left: width / 80,
                                      right: width / 80,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: grey9B9B,
                                        width: 1,
                                      ),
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
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text_Widget(
                                          text: dateProvider.toDate != null
                                              ? DateFormat('dd/MM/yyyy')
                                              .format(dateProvider.toDate!)
                                              : 'To Date',
                                          fontSize: width / 91.83,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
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
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    // Status filters and download button row
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      // crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 41,
                          child: Consumer<AdminProvider>(
                            builder: (context, adminProvider, child) {
                              return ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: statusItems2.length, // Add "ALL" option
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context, int index) {
                                  final String status =  statusItems2[index];
                                  final bool isSelected = adminProvider.selectedPhoneOrderStatusIndex == index;
                                  var width = MediaQuery.of(context).size.width;

                                  return GestureDetector(
                                    onTap: () {
                                      // adminProvider.filterPhoneOrdersByCityAndStatus();
                                      adminProvider.setSelectedPhoneOrderStatusIndex(index, status);
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(right: width / 80),
                                      child: Container(
                                        height: 41,
                                        padding: EdgeInsets.symmetric(horizontal: width / 80),
                                        decoration: BoxDecoration(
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
                                          border: Border.all(
                                            color: isSelected ? blue3F9D : Colors.grey,
                                            width: 1,
                                          ),
                                          color: isSelected ? blue3F9D : Colors.white,
                                        ),
                                        child: Center(
                                          child: Text(
                                            status,
                                            style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              color: isSelected ? Colors.white : Colors.black87,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),



          // Row(
                          //   children: [
                          //     Align(
                          //       alignment: Alignment.centerLeft,
                          //       child: FilterButtonsForAdmin(
                          //         unSelectedTextColor: black0000,
                          //         unSelectedColor: whiteF3F3,
                          //         borderColor: Colors.transparent,
                          //         borderRadius: 8,
                          //         items: statusItems,
                          //         onItemSelected: (item) {
                          //           int index = statusItems.indexOf(item);
                          //           adminController.setSelectedIndex(index);
                          //         },
                          //         isStatusFilter: true,
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        Spacer(),

                        Consumer<AdminProvider>(
                            builder: (context1, adminPro, _) {
                              return GestureDetector(
                                onTap: () {
                                  print('fjbkhbghskg');
                                  adminPro.fetchInitialPhoneOrdersAlgolia(
                                    regionQuery: adminPro.selectedRegionForDSR,
                                    queryText: adminPro.searchPhoneOrderController.text,
                                    fromDate: adminPro.fromDate,
                                    toDate: adminPro.toDate,
                                    statusQuery: adminPro.selectedStatus,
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
                        // Download button
                        Consumer<AdminProvider>(
                          builder: (context, adminController, child) {
                            return InkWell(
                              onTap: adminController.isDownloading
                                  ? null
                                  : () async {
                                try {
                                  await adminController.downloadFilteredPhoneordersAsExcel();
                                  // Show success message
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Excel file downloaded successfully!'),
                                      backgroundColor: Colors.green,
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                } catch (e) {
                                  // Show error message
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Error downloading file: ${e.toString()}'),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 3),
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                width: width / 9.14,
                                padding: EdgeInsets.symmetric(
                                  horizontal: width / 106.6,
                                  vertical: width / 128,
                                ),
                                decoration: BoxDecoration(
                                  color: adminController.isDownloading ? Colors.grey : blue3F9D,
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: adminController.isDownloading
                                      ? []
                                      : const [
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
                                    if (adminController.isDownloading)
                                      SizedBox(
                                        width: width / 53.33,
                                        height: width / 53.33,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor: AlwaysStoppedAnimation<Color>(whiteFFFF),
                                        ),
                                      )
                                    else
                                      Image.asset(
                                        "assets/images/excel icon.png",
                                        width: width / 53.33,
                                        height: width / 53.33,
                                      ),
                                    SizedBox(width: width / 300),
                                    Text_Widget(
                                      text: adminController!.isDownloading ? "Downloading..." : "Download",
                                      fontSize: width / 80,
                                      fontweight: wt500,
                                      color: whiteFFFF,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              // Content area
              Expanded(
                child:
                // SingleChildScrollView(
                //   child: Center(
                //     child:
                //     getContentForSelectedCategory(
                //       context,
                //       adminController.selectedCity,
                //       adminController.selectedIndex,
                //       width,
                //     ),
                //   ),
                // ),
                SingleChildScrollView(
                    child: Consumer<AdminProvider>(
                      builder: (context,value,child) {
                        // final paginatedPhoneOrder = paginationProvider.getPaginatedPhoneorders( value.filterAdminPhoneOrdersList);
                        return

                          Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: whiteEBEB),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: _buildHeaderItems(width),
                              ),
                            ),
                            sizedBoxHT10,

                            value.filterAdminPhoneOrdersList.isEmpty?
                                Center(child: Text("No data found")):
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: value.filterAdminPhoneOrdersList.length,
                              itemBuilder: (context, index) {
                                final order = value.filterAdminPhoneOrdersList[index];
                                Color containerColor;
                                String imagePath;
                                Color textColor;
                                Color imageColor;
                                double imageScale = 2;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: whiteEBEB),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: blueF3FF,
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Image.asset(
                                                          'assets/images/user.png',
                                                          scale: imageScale,
                                                          color: blue3F9D,
                                                        ),
                                                        sizedBoxWT5,
                                                        Text(
                                                          order.customerCategory,
                                                          style: GoogleFonts.poppins(
                                                              fontSize: width / 100,
                                                              color: blue3F9D,
                                                              fontWeight: wt500),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Image.asset(
                                                    'assets/icons/personWithCircle.png',
                                                    width: width / 67.36,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text(
                                                    order.customerName,
                                                    style: GoogleFonts.poppins(
                                                      fontSize: width / 85,
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                  ),
                                                  const Stack(
                                                    children: [
                                                      SizedBox(
                                                        width: 30,
                                                        child: Icon(
                                                          Icons.circle,
                                                          size: 14,
                                                          color: greenCF08,
                                                        ),
                                                      ),
                                                      Positioned(
                                                        right: 0,
                                                        child: Icon(
                                                          Icons.remove_circle,
                                                          size: 14,
                                                          color: red30000,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/buildingblackicon.png',
                                                        width: width / 67.36,
                                                        color:blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Building Name:',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.buildingName,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  // Row(
                                                  //   children: [
                                                  //     _buildInfoRow(
                                                  //       'Building Name',
                                                  //       'Building Name',
                                                  //       order['buildingName'],
                                                  //       'assets/icons/buildingblackicon.png',
                                                  //       width,
                                                  //     ),
                                                  //   ],
                                                  // ),

                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/mage_building-b.png',
                                                        width: width / 67.36,
                                                        color: blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Building No:',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color:  black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.buildingNumber,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  // Row(
                                                  //   children: [
                                                  //     _buildInfoRow(
                                                  //       'Building No',
                                                  //       'Building No',
                                                  //       order['buildingNo'],
                                                  //       'assets/icons/mage_building-b.png',
                                                  //       width,
                                                  //     ),
                                                  //   ],
                                                  // ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Row(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/call.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Phone:',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.customerPhone,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  // _buildInfoRow(
                                                  //   'Phone',
                                                  //   'Phone',
                                                  //   order['phone'],
                                                  //   'assets/icons/call.png',
                                                  //   width,
                                                  // ),
                                                  sizedBoxWT10,
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/customer id.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Customer ID',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.customerId,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  // _buildInfoRow(
                                                  //   'Customer ID',
                                                  //   'Customer ID',
                                                  //   order['customerId'],
                                                  //   'assets/icons/customer id.png',
                                                  //   width,
                                                  // ),
                                                  sizedBoxWT10,
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/price.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Price:',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.customerPrice.toString(),
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  // _buildInfoRow(
                                                  //   'Price',
                                                  //   'Price',
                                                  //   order['price'],
                                                  //   'assets/icons/price.png',
                                                  //   width,
                                                  // ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Row(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/emptyGallonBottleNew.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'DSR',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.dsr.toString(),
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  // _buildInfoRow(
                                                  //   'DSR',
                                                  //   'DSR',
                                                  //   order['dsr'],
                                                  //   'assets/icons/emptyGallonBottleNew.png',
                                                  //   width,
                                                  // ),

                                                  sizedBoxWT10,
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/floor.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Floor:',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.floor,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  // _buildInfoRow(
                                                  //   'Floor',
                                                  //   'Floor',
                                                  //   order['floor'],
                                                  //   'assets/icons/floor.png',
                                                  //   width,
                                                  // ),
                                                  sizedBoxWT10,
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/images/bed.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Room',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.roomNumber,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  // _buildInfoRow(
                                                  //   'Room',
                                                  //   'Room',
                                                  //   order['room'],
                                                  //   'assets/images/bed.png',
                                                  //   width,
                                                  // ),
                                                  sizedBoxWT10,
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/images/location.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Region:',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.region,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  // _buildInfoRow('Region', 'Region', order['region'],
                                                  //     'assets/images/location.png', width,
                                                  //     isBlue: true),
                                                  sizedBoxWT10,
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/icons/routeIcon.png',
                                                        width: width / 67.36,
                                                        color:  blue8ED0,
                                                      ),
                                                      sizedBoxWT5,
                                                      Text(
                                                        'Route:',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt400,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text(
                                                        order.route,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: width / 85,
                                                          fontWeight: wt600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  // _buildInfoRow(
                                                  //   'Route',
                                                  //   'Route',
                                                  //   order['route'],
                                                  //   'assets/icons/routeIcon.png',
                                                  //   width,
                                                  // ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Row(
                                                children: [
                                                  Text('Ordered By',
                                                      style: GoogleFonts.poppins(
                                                          textStyle: TextStyle(
                                                              fontSize: width / 85,
                                                              fontWeight: wt400,
                                                              color: grey5454))),
                                                  sizedBoxWT3,
                                                  // Text(order.orderByDesignation,
                                                  //     style: GoogleFonts.poppins(
                                                  //         textStyle: TextStyle(
                                                  //             fontSize: width / 80,
                                                  //             fontWeight: wt500,
                                                  //             color: black1111))),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                        'Five Gallon : ${order.fiveGallonBottle}',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 100,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                sizedBoxWT10,
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 4,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: redFEBEB,
                                                    borderRadius: BorderRadius.circular(42),
                                                  ),
                                                  child: Text(
                                                    order.phoneOrderStatus,
                                                    style: GoogleFonts.poppins(
                                                        fontSize: width / 106.66,
                                                        color: red30000,
                                                        fontWeight: wt500),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT10,
                                            Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, ref, child) {
                                                var customerName;
                                                return ref.isUpdateDeliveryTime == true &&
                                                    customerName == 'Customer Name 1'
                                                    ? EditDeliveryTimeButton(deliveryTime: '', customerId: '', phoneOrderId: '',)
                                                    : UpdateDeliveryTimeButton(deliveryTime: '', customerId: '', phoneOrderId: '');
                                              },
                                            ),
                                            sizedBoxHT10,
                                            // Row(
                                            //   children: [
                                            //     Image.asset(
                                            //       'assets/mapButton.png',
                                            //       scale: 3,
                                            //     ),
                                            //     sizedBoxWT8,
                                            //     Image.asset(
                                            //       'assets/whatsAppButton.png',
                                            //       scale: 3,
                                            //     ),
                                            //     sizedBoxWT8,
                                            //     Image.asset(
                                            //       'assets/callButton.png',
                                            //       scale: 3,
                                            //     ),
                                            //   ],
                                            // ),
                                            sizedBoxHT10,
                                            Text(DateFormat('dd/MM/yyyy hh:mm a').format(order.dateTime),
                                                style: GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                        fontSize: width / 91.42, color: black1111))),
                                            sizedBoxHT10,
                                            Text( '${order.orderByDesignation} - ${order.orderByName}',
                                                style: GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                        fontSize: width / 91.42, color: black1111))),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        );
                      }
                    ),
                    // allPendingContentForPhoneOrders(context),
                )
              ),
              sizedBoxHT3,
              Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: _buildPagination(context)
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(
    BuildContext context,
    String city,
    int index,
    double width,
  ) {
    if (city == "All" || (index == 0 && city == "Pending")) {
      return otherContentForPhoneOrders(context, index);
    } else {
      switch (city) {
        case "Abu Dhabi":
          return const Text('Abu Dhabi Orders');
        case "Sharjah":
          return const Text('Sharjah Orders');
        case "Ajman":
          return const Text('Ajman Orders');
        case "Al Ain":
          return const Text('Al Ain Orders');
        default:
          return const Center(child: Text("No Orders Available"));
      }
    }
  }

  Widget otherContentForPhoneOrders(BuildContext context, int index) {

    switch (index) {
      case 0:
        return allPendingContentForPhoneOrders(context);
      case 1:
        return allDeliveredForPhoneOrders(context);
      case 2:
        return allCancelledForPhoneOrders(context);
      case 3:
        return allRescheduledForPhoneOrders(context);
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
  Widget _buildPagination(BuildContext context) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        final adminController = Provider.of<AdminProvider>(context,listen: false);
        final int totalItems = adminController.phoneOrderDocCount ?? 0;
        final int itemsPerPage = adminController.phoneOrderPageSize ?? 10;
        final int totalPages =
        totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
        final int currentPageIndex =
            adminController.phoneOrderCurrentPageIndex ?? 0;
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
                    adminController.fetchPhoneOrdersAtPageAlgolia(
                      currentPageIndex - 1,
                      regionQuery: adminController.selectedRegionForDSR,
                      queryText: adminController.searchPhoneOrderController.text,
                      fromDate: adminController.fromDate,
                      toDate: adminController.toDate,
                      statusQuery: adminController.selectedStatus,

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
                        adminController.fetchPhoneOrdersAtPageAlgolia(
                          pageNumber - 1,
                          regionQuery: adminController.selectedRegionForDSR,
                          queryText: adminController.searchPhoneOrderController.text,
                          fromDate: adminController.fromDate,
                          toDate: adminController.toDate,
                          statusQuery: adminController.selectedStatus,
                          );
                      },
                    );
                  },
                ),
                _buildPageButton(
                  icon: Icons.chevron_right,
                  onPressed: currentPageIndex < totalPages - 1
                      ? () {
                    adminController.fetchPhoneOrdersAtPageAlgolia(
                      currentPageIndex + 1,
                      regionQuery: adminController.selectedRegionForDSR,
                      queryText: adminController.searchPhoneOrderController.text,
                      fromDate: adminController.fromDate,
                      toDate: adminController.toDate,
                      statusQuery: adminController.selectedStatus,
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
List<Row> _buildHeaderItems(double width) {
  final headerItems = [
    {'icon': 'assets/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/icons/price.png', 'text': 'Price'},
  ];

  return headerItems
      .expand((item) => [
    Row(
      children: [
        Image.asset(item['icon']!, width: width / 67.36),
        sizedBoxWT5,
        Text(item['text']!,
            style: GoogleFonts.poppins(
                textStyle: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        fontSize: width / 110.42,
                        fontWeight: FontWeight.w400)))),
        sizedBoxWT5,
      ],
    ),
  ])
      .toList();
}
