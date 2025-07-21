

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/subscriptionPrizeScreen/allContentForDSRClearance.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../controllers/admin_controllers.dart';
import '../widgets/filter_buttons_for_admin.dart';
import 'manageNotificationScreen/manageNotificationsScreee.dart';

class Dsrclearanceforadmin extends StatelessWidget {
   Dsrclearanceforadmin({Key? key}) : super(key: key);
   List<String> generateRoutes() {
     return List.generate(
       55,
           (index) => 'Route-${101 + index}',
     );
   }final List<FilterItem> cityItems = [
     FilterItem(name: 'All', count: 250),
     FilterItem(name: 'Abu Dhabi', count: 10),
     FilterItem(name: 'Sharjah', count: 5),
     FilterItem(name: 'Ajman', count: 5),
     FilterItem(name: 'Al Ain', count: 5),
   ];

   final List<FilterItem> statusItems = [
     FilterItem(name: 'Pending', count: 250),
     FilterItem(name: 'Dsr Cleared', count: 10),

   ];

   @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final adminController = Provider.of<AdminProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);
    return Scaffold(
      body:Container(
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
                    text: 'DSR Clearance',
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
                    Row(
                      children: [
                        Container(
                          // padding: const EdgeInsets.all(16),
                          // decoration: const BoxDecoration(
                          //   color: whiteFFFF,
                          //   boxShadow: [
                          //     BoxShadow(
                          //       color: Color(0x1A000000),
                          //       offset: Offset(1, 4),
                          //       blurRadius: 15,
                          //       spreadRadius: 0,
                          //     ),
                          //   ],
                          // ),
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
                                          /// ✅ Manually added "All" button
                                          Padding(
                                            padding: EdgeInsets.only(right: width / 80),
                                            child: InkWell(
                                              onTap: () async {

                                                await value.fetchDsrStatusCounts(regionId: "All");
                                                final selectedStatus = value.getSelectedStatus(); // you need this method or property
                                                await value.fetchDsrClearanceRequestsAdmin(
                                                  selectedStatus,
                                                  selectedRegion: "All",
                                                );
                                                value.setSelectedRegionForDSR("All"); // ✅ Update selected region

                                                value.setSelectedLocRegions("All", context);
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
                                                      Visibility(visible: value.selectedRegionForDSR == "All",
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
                                                              '${value.fetchDsrStatusCounts(regionId: "All") ?? 0}',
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

                                          /// ✅ List of dynamic region buttons
                                          ListView.builder(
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


                                                    // 🟢 Fetch count of each DSR status for that region
                                                    await value.fetchDsrStatusCounts(regionId: item.regionID);

                                                    // 🟢 Fetch list for currently selected status
                                                    final selectedStatus = value.getSelectedStatus(); // you need this method or property
                                                    await value.fetchDsrClearanceRequestsAdmin(
                                                      selectedStatus,
                                                      selectedRegion: item.regionID,
                                                    );
                                                    value.setSelectedRegionForDSR(item.regionID); // ✅ Update selected region
                                                    // await value.fetchDsrClearanceRequestsAdmin(
                                                    //   currentStatus, // ✅ PENDING or DSR_CLEARED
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
                                                                  '${value.fetchDsrStatusCounts(regionId:item.regionID) ?? 0}',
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

                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              // Consumer<AdminProvider>(
                              //   builder: (context, value, child) {
                              //     List<String> routeOptions = [];
                              //     if (value.selectedRegions.trim().isNotEmpty) {
                              //       if (value.selectedRegions == 'All') {
                              //         routeOptions = value.filteradminViewRoutesList
                              //             .map((e) => 'Route ${e.routeNo}')
                              //             .toSet()
                              //             .toList();
                              //       } else {
                              //         routeOptions = value.filteradminViewRoutesList
                              //             .where((e) =>
                              //         e.regionName.trim().toLowerCase() ==
                              //             value.selectedRegions.trim().toLowerCase())
                              //             .map((e) => 'Route ${e.routeNo}')
                              //             .toSet()
                              //             .toList();
                              //       }
                              //     }
                              //
                              //     return SizedBox(
                              //       width: width / 9.21,
                              //       child: CustomAutocomplete(
                              //
                              //         onChanged: (val) {
                              //           if (val == '') {
                              //             // Reset to original route list (based on selected region)
                              //             value.resetRouteFilter();
                              //           }
                              //         },
                              //         height: 44,
                              //         title: "",
                              //         hintText: "Select Routes",
                              //         options: routeOptions,
                              //         onSelected: (String selection) {
                              //           print("Selected Route: $selection");
                              //           // Remove the 'Route ' prefix before filtering
                              //           final actualRouteNo = selection.replaceFirst('Route ', '');
                              //           value.filterWithRouteNo(actualRouteNo);
                              //           print("Filtered by Route No: $actualRouteNo");
                              //         },
                              //         borderRadius: 30,
                              //         borderColor: grey9B9B,
                              //         showShadow: true,
                              //         showTitle: false,
                              //       ),
                              //     );
                              //   },
                              // ),
                            ],
                          ),
                        ),
                        // Align(
                        //   alignment: Alignment.centerLeft,
                        //   child: FilterButtonsForAdmin(
                        //     unSelectedTextColor: grey5454,
                        //     borderColor: grey9B9B,
                        //     unSelectedColor: whiteFFFF,
                        //     items: cityItems,
                        //     onItemSelected: (item) {
                        //       adminController.setSelectedCity(item.name);
                        //     },
                        //     isStatusFilter: false,
                        //   ),
                        // ),
                        // sizedBoxWT10,
                        // Routes and date filters
                        Expanded(
                          child: Row(
                            children: [
                              // Expanded(
                              //   child: CustomAutocomplete(
                              //     height: 44,
                              //     title: "",
                              //     hintText: "Routes",
                              //     options: generateRoutes(),
                              //     onSelected: (String selection) {},
                              //     borderRadius: 30,
                              //     borderColor: grey9B9B,
                              //     showShadow: true,
                              //     showTitle: false,
                              //   ),
                              // ),
                              // sizedBoxWT10,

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
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Consumer<AdminProvider>(
                                builder: (context, admin, _) {
                                  return Align(
                                    alignment: Alignment.centerLeft,
                                    child: FilterButtonsForAdmin(
                                      unSelectedTextColor: black0000,
                                      unSelectedColor: whiteF3F3,
                                      borderColor: Colors.transparent,
                                      borderRadius: 8,
                                      items: admin.statusItems, // 🟢 dynamically populated
                                      onItemSelected: (item) async {
                                        int index = admin.statusItems.indexOf(item);
                                        admin.setSelectedIndexs(index);

                                        await admin.fetchDsrClearanceRequestsAdmin(
                                          item.name,
                                          selectedRegion: admin.selectedRegionForDSR,
                                        );
                                      },
                                      isStatusFilter: true,
                                    ),
                                  );
                                },
                              )
                            ],
                          ),
                        ),

                        // Download button
                        Container(
                          width: width / 9.14,
                          padding: EdgeInsets.symmetric(
                            horizontal: width / 106.6,
                            vertical: width / 128,
                          ),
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
                                width: width / 53.33,
                                height: width / 53.33,
                              ),
                              SizedBox(width: width / 300),
                              Text_Widget(
                                text: "Download",
                                fontSize: width / 80,
                                fontweight: wt500,
                                color: whiteFFFF,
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
              // Content area
              Expanded(
                child: SingleChildScrollView(
                  child: Center(
                    child: getContentForSelectedCategory(
                      context,
                      adminController.selectedCity,
                      adminController.selectedIndex,
                      width,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

    );
  }
}
Widget getContentForSelectedCategory(
    BuildContext context,
    String city,
    int index,
    double width,
    ) {

    return otherContentForPhoneOrders(context, index);
  }
  // else {
  //   switch (city) {
  //     case "Abu Dhabi":
  //       return const Text('Abu Dhabi Content');
  //     case "Sharjah":
  //       return const Text('Sharjah Content');
  //     case "Ajman":
  //       return const Text('Ajman Content');
  //     case "Al Ain":
  //       return const Text('Al Ain Content');
  //     default:
  //       return const Text('No data available for this selection.');
  //   }
  // }
// }

Widget otherContentForPhoneOrders(BuildContext context, int index) {
  return Consumer<AdminProvider>(
    builder: (context, provider, _) {
      final list = provider.dsrClearanceRequestsListAdmin;
      final isLoading = provider.isDSRLoading;

      if (isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      if (list.isEmpty) {
        return const Center(child: Text("No DSRs found."));
      }

      return index == 0
          ? allPendingContentForDSRRequest(context)
          : allClearedForDSRRequest(context);
    },
  );
}


