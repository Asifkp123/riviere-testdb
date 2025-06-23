import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/filter_buttons_for_admin.dart';

class RouteHomeScreenForAdmin extends StatelessWidget {
  RouteHomeScreenForAdmin({super.key});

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

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);

    // Fetch route details when the screen is built
    adminProvider.getRouteDetails();
    final width = MediaQuery.of(context).size.width;
    final selectedCategory = Provider.of<AdminProvider>(context);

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Routes',
                    fontSize: 22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                  Container(
                    width: width / 8.53,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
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
                                      value.setSelectedLocRegions("All", context);
                                      await value.fetchAdminRoutes();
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
                                          color: selectedRegion == "All" ? blue3F9D : grey9B9B,
                                          width: 1,
                                        ),
                                        color: selectedRegion == "All" ? blue3F9D : whiteFFFF,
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
                                                  color: selectedRegion == "All" ? whiteFFFF : grey5454,
                                                  fontWeight: wt400,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Visibility(visible: selectedRegion == "All",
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
                                                    '${value.routeDocCount}',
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
                                    final item = value.allRegionsList[index];
                                    final bool isSelected = selectedRegion == item.regionName;

                                    return Padding(
                                      padding: EdgeInsets.only(right: width / 80),
                                      child: InkWell(
                                        onTap: () async {
                                          value.clearRoutePagination();
                                          value.setSelectedLocRegions(item.regionName, context);
                                          await value.fetchAdminRoutes( regionId: item.regionID);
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
                                              mainAxisAlignment: MainAxisAlignment.start,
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
                                                if (isSelected) ...[
                                                  const SizedBox(width: 8),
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
                                                        '${item.routesCount}',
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
                                                ]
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
                    Consumer<AdminProvider>(
                      builder: (context, value, child) {
                        List<String> routeOptions = [];
                        if (value.selectedRegions.trim().isNotEmpty) {
                          if (value.selectedRegions == 'All') {
                            routeOptions = value.filteradminViewRoutesList
                                .map((e) => 'Route ${e.routeNo}')
                                .toSet()
                                .toList();
                          } else {
                            routeOptions = value.filteradminViewRoutesList
                                .where((e) =>
                            e.regionName.trim().toLowerCase() ==
                                value.selectedRegions.trim().toLowerCase())
                                .map((e) => 'Route ${e.routeNo}')
                                .toSet()
                                .toList();
                          }
                        }

                        return SizedBox(
                          width: width / 9.21,
                          child: CustomAutocomplete(

                            onChanged: (val) {
                              if (val == '') {
                                // Reset to original route list (based on selected region)
                                value.resetRouteFilter();
                              }
                            },
                            height: 44,
                            title: "",
                            hintText: "Select Routes",
                            options: routeOptions,
                            onSelected: (String selection) {
                              print("Selected Route: $selection");
                              // Remove the 'Route ' prefix before filtering
                              final actualRouteNo = selection.replaceFirst('Route ', '');
                              value.filterWithRouteNo(actualRouteNo);
                              print("Filtered by Route No: $actualRouteNo");
                            },
                            borderRadius: 30,
                            borderColor: grey9B9B,
                            showShadow: true,
                            showTitle: false,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
    // allRegionsList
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
    );
  }

  Widget getContentForSelectedCategory(
      BuildContext context, String category, double width) {
    switch (category) {
      case "All":
        return abuDhabiContent(context);
      case "Abu Dhabi":
        return abuDhabiContent(context);
      case "Dubai":
        return const Text('Dubai');
      case "Sharjah":
        return const Text('Sharjah');
      case "Ajman":
        return const Text('Ajman');
      case "Al Ain":
        return const Text('Al Ain');
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

Widget abuDhabiContent(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
  final adminProvider = Provider.of<AdminProvider>(context);
  final paginatedRoutes = adminProvider.filteradminViewRoutesList;

  var width = MediaQuery.of(context).size.width;

  return Column(
    children: [
      Consumer<AdminProvider>(
        builder: (context, value, child) {
          return Column(
            children: [
              // Content Area - Fixed height to prevent layout shifts
              Container(
                constraints: BoxConstraints(
                  minHeight: 200, // Minimum height to prevent jumping
                ),
                child: value.isLoadingRoutes
                    ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 50),
                    child: SizedBox(
                      width: 50,
                      height: 50,
                      child: CircularProgressIndicator(color: blue0DED),
                    ),
                  ),
                )
                    : paginatedRoutes.isEmpty
                    ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 50),
                    child: Text(
                      'No routes found',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                )
                    : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: paginatedRoutes.length,
                  itemBuilder: (context, index) {
                    final routeData = paginatedRoutes[index];

                    return InkWell(
                      onTap: () {
                        provider.showRouteScreen();
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      _buildInfoItem(
                                        icon: 'assets/icons/routeIcon.png',
                                        label: 'Route ${routeData.routeNo}',
                                        width: width,
                                      ),
                                      _buildInfoItem(
                                        icon: 'assets/images/location.png',
                                        label: '${routeData.regionName}',
                                        width: width,
                                      ),
                                      _buildInfoItem(
                                        icon: 'assets/icons/buildingblackicon.png',
                                        label: 'Buildings',
                                        value: 'buildings',
                                        width: width,
                                      ),
                                      _buildInfoItem(
                                        icon: 'assets/icons/personWithCircle.png',
                                        label: 'Customers',
                                        value: 'customers',
                                        width: width,
                                      ),
                                      Spacer(),
                                      IconButton(
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AlertDialog(
                                                title: Text('Delete Route'),
                                                content: Text(
                                                    'Are you sure you want to delete this route?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () {
                                                      adminProvider.deleteRoute(
                                                          routeData.routID);
                                                      Navigator.of(context)
                                                          .pop();
                                                    },
                                                    child: Text('Delete'),
                                                  ),
                                                  TextButton(
                                                    onPressed: () {
                                                      Navigator.of(context)
                                                          .pop();
                                                    },
                                                    child: Text('Cancel'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },
                                        icon: Icon(Icons.delete),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              _buildStaffRow('Driver', routeData.driversList),
                              _buildStaffRow('Salesman', routeData.salesmanList),
                              _buildStaffRow('Sales Executive', routeData.salesExecutiveList),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Pagination Controls - Always at the bottom, outside the loading area
              if (adminProvider.getTotalPages() > 1)
               if(!adminProvider.isLoadingRoutes)
                 Container(
                   padding: const EdgeInsets.symmetric(vertical: 20),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       // ⬅️ Previous Page Button
                       _buildPageButton(
                         icon: Icons.chevron_left,
                         isSelected: false,
                         onPressed: (adminProvider.canGoToPreviousPage() && !value.isLoadingRoutes)
                             ? () => adminProvider.goToPreviousPage()
                             : null,
                       ),

                       const SizedBox(width: 8),

                       // 🔢 Page Numbers (e.g., 1, 2, 3...)
                       for (int i = 0; i < adminProvider.getTotalPages(); i++)
                         _buildPageButton(
                           text: (i + 1).toString(),
                           isSelected: i == adminProvider.routeCurrentPageIndex,
                           onPressed: () => adminProvider.fetchRoutesAtPage(i),
                         ),

                       const SizedBox(width: 8),

                       // ➡️ Next Page Button
                       _buildPageButton(
                         icon: Icons.chevron_right,
                         isSelected: false,
                         onPressed: (adminProvider.canGoToNextPage() && !value.isLoadingRoutes)
                             ? () => adminProvider.goToNextPage()
                             : null,
                       ),
                     ],
                   ),
                 )

            ],
          );
        },
      ),
    ],
  );
}

// Helper method to build staff rows (reduces code duplication)
Widget _buildStaffRow(String title, List<dynamic> staffList) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Text_Widget(text: title, fontSize: 12),
              sizedBoxWT15,
              Expanded(
                child: Container(
                  height: 33,
                  decoration: BoxDecoration(
                    color: whiteFAFA,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6),
                    child: Text_Widget(
                      text: staffList.map((e) => e.toString()).join(', '),
                      fontSize: 14,
                      fontweight: wt500,
                      color: black0000,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}Widget _buildInfoItem({
  required String icon,
  required String label,
  String? value,
  required double width,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: 20),
    child: Row(
      children: [
        Image.asset(
          icon,
          height: width / 64,
          width: width / 64,
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (value != null) ...[
          const SizedBox(width: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: whiteFAFA,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

TableRow _buildTableRow(
  String label1,
  String value1,
  String label2,
  String value2,
) {
  TextStyle labelStyle = GoogleFonts.poppins(
      textStyle: const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.black54,
  ));
  TextStyle valueStyle = GoogleFonts.poppins(
      textStyle: const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  ));

  return TableRow(
    children: [
      Expanded(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(label1, style: labelStyle),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                height: 33,
                decoration: BoxDecoration(
                    color: whiteFAFA, borderRadius: BorderRadius.circular(18)),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6),
                  child: Text(value1, style: valueStyle),
                ),
              ),
            ),
          ],
        ),
      ),
      sizedBoxWT3,
      Expanded(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(label2, style: labelStyle),
            ),
            Container(
              height: 33,
              decoration: BoxDecoration(
                  color: whiteFAFA, borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6),
                child: Text(value2, style: valueStyle),
              ),
            ),
          ],
        ),
      ),
    ],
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
