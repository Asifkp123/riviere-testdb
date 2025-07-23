import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesManager_Alert_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../Customers/widgets/CustomCustomersTabBar.dart';
import 'assignToRoute_Screen.dart';
class AssignedToMeScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  String regionId;
  AssignedToMeScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion,required this.regionId,});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Tasks",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            finish(context);
            // Navigator.pushAndRemoveUntil(
            //   context,
            //   MaterialPageRoute(
            //       builder: (context) => SalesManagerNavBarScreen(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,salesmanRegion:addedRegion, sMRegionId: regionId,)),
            //       (route) => false,
            // );
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer2<MainProvider,SalesManagerHomeScreenProvider>(builder: (context, value,salesManagerProvider, _) {
            String selectedCategoryForAssignedToMe =
                value.selectedRouteCategoryForAssignedToMe;
            return Column(
              children: [
                CustomCustomerTabBar(
                  categories:  const ["Pending", "Assigned"],
                  selectedCategory: selectedCategoryForAssignedToMe,
                  onCategorySelected: (category) {
                    value.setRouteForAssignedToMeCategory(category);

                  },
                  onTabIndexChanged: (index) {
                    value.setPageIndex(index);
                    if (index == 0) {
                      salesManagerProvider.fetchCustomerTask(addedById);
                    } else if (index == 1) {
                      salesManagerProvider.fetchAssignedPhoneOrders(addedById);

                    }
                  },
                ),
                const SizedBox(
                  height: 16,
                ),
                _getContentForSelectedCategoryForSalesManagerRouter(
                    selectedCategoryForAssignedToMe, context,addedById,addedByName,addedByPhone,addedRegion,regionId),
              ],
            );
          }),
        ));
  }
}

///for shift Customer

Widget pending(BuildContext context, String addedById,
    String addedByName,
    String addedByPhone,
    String addedRegion,
    String regionId
    ) {

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  const String addedByType = "Customer Care";


  return Expanded(
    child: Consumer<SalesManagerHomeScreenProvider>(
        builder: (context, provider, child) {
          // Check if shift location data is loaded
          if (provider.pendingPhoneOrdersLoading) {
            return Center(
              child: Image.asset('assets/loading.gif', scale:5),
            );
          }

          return
            provider.filteredPendingCustomerCareList.isEmpty?
            Text("No Tasks"):
            ListView.builder(
            shrinkWrap: true,
            itemCount: provider.filteredPendingCustomerCareList.length,
            physics: const BouncingScrollPhysics(),
            // padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
            itemBuilder: (context, index) {
              final task = provider.filteredPendingCustomerCareList[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: blueFAFC,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                _getIconForCallType(task.callType),
                                color: blue2C3F,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                task.callType,
                                style: GoogleFonts.inter(
                                  color: blue2C3F,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "Customer Care",
                          style: GoogleFonts.inter(
                            color: Colors.blue[600],
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),
                    if (task.callType == 'SERVICE_REQUEST') ...[
                      Row(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.mainIssue ?? '-',
                                style: GoogleFonts.poppins(
                                  color: Color(0xff008ED0),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 17,
                                ),
                              ),
                              // Complaint Brief
                              Text(
                                task.complaintBrief ?? '-',
                                style: GoogleFonts.inter(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ),
                              ),
                              // Customer Message
                              Text(
                                (task.customerMessage == null || task.customerMessage.trim().isEmpty)
                                    ? 'No data'
                                    : task.customerMessage,
                                style: GoogleFonts.inter(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            task.date,
                            style: GoogleFonts.inter(
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                          sizedBoxWT10,
                          Text(
                            task.time,
                            style: GoogleFonts.inter(
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                    ],

                    if (task.callType == 'TICKET') ...[
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.shield_outlined,
                                  color: Colors.black,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    task.mainIssue ?? '-',
                                    style: GoogleFonts.inter(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.shield_outlined,
                                  color: Colors.black,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    task.subIssue ?? '-',
                                    style: GoogleFonts.inter(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.shield_outlined,
                                  color: Colors.black,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    task.subDetailsIssue ?? '-',
                                    style: GoogleFonts.inter(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],

                    // Location Details Rows
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/globeSearch.png",
                            width: 20,
                            height: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                             task.region,
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/globeSearch.png",
                            width: 20,
                            height: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              task.customerName,
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/location.png",
                            width: 20,
                            height: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              task.location,
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/road.png",
                            width: 20,
                            height: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              task.mainRoad,
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/streetBoard.png",
                            width: 20,
                            height: 20,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              task.streetName,
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/buildings.png",
                            width: 20,
                            height: 20,
                            color:Colors.black,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              task.buildingName,
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                          color: blue008E,
                          borderRadius: BorderRadius.circular(18)
                      ),
                      child: InkWell(
                        onTap: () {
                          print("Assign to route clicked for index: $index");
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/assignIcon.png",
                              scale: 3.5,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Assign to Route",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }
    ),
  );
}

Widget Assigned(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Consumer<SalesManagerHomeScreenProvider>(
        builder: (context, provider, child) {
          // Check if assigned shift location data is loaded
          if (provider.assignedPendingLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = provider.filteredAssignedCustomerList;
          print("sda $items");

          if (items.isEmpty) {
            return const Center(child: Text("No assigned requests found"));
          }

          return ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(height: 10);
              },
              itemCount: items.length,
              itemBuilder: (BuildContext context, int index) {

                final item = items[index];
                print("vjfjvfv "+item.docId);
                // String requestType = 'Shift Customer';
                String requestType = 'Phone Order';
                if (item.addedByType == 'NEW_ENQUIRY') {
                  requestType = 'New Enquiry';
                } else if (item.addedByType == 'PHONE_ORDER') {
                  requestType = 'Phone Order';
                }

                Map<String, String> locationIcons = {
                  'region': "assets/images/globeSearch.png",
                  'location': "assets/images/location.png",
                  'mainRoad': "assets/images/road.png",
                  'streetName': "assets/images/streetBoard.png",
                  'buildingName': "assets/images/buildings.png",
                };

                // Get location details to display
                List<Map<String, String>> locationDetails = [
                  {'key': 'region', 'value': item.region, 'icon': locationIcons['region']!},
                  {'key': 'location', 'value': item.location, 'icon': locationIcons['location']!},
                  {'key': 'mainRoad', 'value': item.mainRoad, 'icon': locationIcons['mainRoad']!},
                  {'key': 'streetName', 'value': item.streetName, 'icon': locationIcons['streetName']!},
                  {'key': 'buildingName', 'value': "${item.buildingName} - ${item.buildingNumber}", 'icon': locationIcons['buildingName']!},
                ];

                return InkWell(
                  onTap: () {
                    provider.toggle(index);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header row with requestType and addedByType
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                  color: requestType == 'New Enquiry'
                                      ? const Color(0xFFFFF5EC)
                                      : requestType == 'Phone Order'
                                      ? blueF0FF
                                      : blueFAFC,
                                  borderRadius: BorderRadius.circular(18)
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  requestType == 'New Enquiry'
                                      ? const Icon(
                                    Icons.person_outlined,
                                    color: blue2C3F,
                                    size: 20,
                                  )
                                      : const Icon(
                                    Icons.call_outlined,
                                    color: blue2C3F,
                                    size: 18,
                                  ),
                                  sizedBoxWT5,
                                  Text(
                                      requestType,
                                      style: GoogleFonts.inter(
                                        color: blue2C3F,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      )
                                  )
                                ],
                              ),
                            ),

                            // Added By Type indicator on the right
                            Text(
                                item.addedByType,
                                style: GoogleFonts.inter(
                                  color: blue2C3F,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                )
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),

                        ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, detailIndex) {
                              final detail = locationDetails[detailIndex];
                              return Row(
                                children: [
                                  Image.asset(
                                    detail['icon']!,
                                    scale: detail['icon'] == "assets/images/buildings.png" ? 4.5 : 2.9,
                                    color: Colors.black,
                                  ),
                                  sizedBoxWT15,
                                  Text(
                                      detail['value']!,
                                      style: GoogleFonts.poppins(
                                        color: detail['key'] == 'location' ? blue8ED0 : black0000,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      )
                                  ),
                                ],
                              );
                            },
                            separatorBuilder: (context, index) => sizedBoxHT10,
                            itemCount: locationDetails.length
                        ),

                        const SizedBox(height: 7),

                        // Expanded details section
                        if (provider.isExpanded(index))
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/buildings.png",
                                        scale: 4.5,
                                        color: black0000,
                                      ),
                                      const SizedBox(width: 5),
                                      Text_Widget(
                                        text: item.floor,
                                        fontSize: font12,
                                        color: Colors.black,
                                        fontweight: wt400,
                                      )
                                    ],
                                  ),
                                  const SizedBox(width: 10),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/iconservice.png",
                                        scale: 4,
                                      ),
                                      const SizedBox(width: 5),
                                      Text_Widget(
                                        text: item.roomNumber,
                                        fontSize: font12,
                                        color: Colors.black,
                                        fontweight: wt400,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              if (item.locationRemarks.isNotEmpty)
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.notes,
                                      size: 18,
                                      color: grey5454,
                                    ),
                                    const SizedBox(width: 5),
                                    Text_Widget(
                                      text: item.locationRemarks,
                                      fontSize: font12,
                                      color: grey5454,
                                    )
                                  ],
                                ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  const Icon(
                                    Icons.date_range,
                                    size: 18,
                                    color: grey5454,
                                  ),
                                  const SizedBox(width: 5),
                                  Text_Widget(
                                    text: DateFormat('dd MMM yyyy').format(DateTime.parse(item.date)),
                                    // DateFormat('dd MMM yyyy').format(item.date),
                                    fontSize: font12,
                                    color: grey5454,
                                  )
                                ],
                              ),
                            ],
                          ),

                        const SizedBox(height: 16),

                        // Show more/less details button
                        InkWell(
                          onTap: () {
                            provider.toggle(index);
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                color: greyEBEB,
                                borderRadius: BorderRadius.circular(18)
                            ),
                            child: Center(
                              child: Text(
                                  provider.isExpanded(index) ? "Show Less Details" : "Show More Details",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10,
                                  )
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
          );
        }
    ),
  );
}

Widget _getContentForSelectedCategoryForSalesManagerRouter(
    String category, BuildContext context,String addedById,
    String addedByName,
    String addedByPhone,
    String addedRegion,
    String regionId,
    ) {
  switch (category) {
    case "Pending":
      return pending(context,addedById,addedByName,addedByPhone,addedRegion,regionId);
    case "Assigned":
      return Assigned(context);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

IconData _getIconForCallType(String callType) {
  switch (callType) {
    case "SERVICE_REQUEST":
      return Icons.settings;

    case "TICKET":
      return Icons.confirmation_num;

    case "OTHERCALL":
      return Icons.phone;

    case "NEW_CONNECTION":
      return Icons.person_add_alt_outlined;

    case "SHIFT_LOCATION":
      return Icons.swap_horiz;

    default:
      return Icons.help_outline;
  }
}

//
// return ListView.separated(
// separatorBuilder: (BuildContext context, int index) {
// return const SizedBox(height: 10);
// },
// itemCount: items.length,
// itemBuilder: (BuildContext context, int index) {
// final item = items[index];
//
// // String requestType = 'Shift Customer';
// String requestType = 'Phone Order';
//
// Map<String, String> locationIcons = {
// 'region': "assets/images/globeSearch.png",
// 'location': "assets/images/location.png",
// 'mainRoad': "assets/images/road.png",
// 'streetName': "assets/images/streetBoard.png",
// 'buildingName': "assets/images/buildings.png",
// };
//
// // Get location details to display
// List<Map<String, String>> locationDetails = [
// {'key': 'region', 'value': item.region, 'icon': locationIcons['region']!},
// {'key': 'location', 'value': item.location, 'icon': locationIcons['location']!},
// {'key': 'mainRoad', 'value': item.mainRoad, 'icon': locationIcons['mainRoad']!},
// {'key': 'streetName', 'value': item.streetName, 'icon': locationIcons['streetName']!},
// {'key': 'buildingName', 'value': "${item.buildingName} - ${item.buildingNumber}", 'icon': locationIcons['buildingName']!},
// ];
//
// return InkWell(
// onTap: () {
// // provider.toggle(index);
// },
// child: AnimatedContainer(
// duration: const Duration(milliseconds: 300),
// padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// decoration: BoxDecoration(
// color: whiteFFFF,
// borderRadius: BorderRadius.circular(8)
// ),
// child: Column(
// mainAxisAlignment: MainAxisAlignment.spaceBetween,
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// // Header row with requestType and addedByType
// Row(
// mainAxisAlignment: MainAxisAlignment.spaceBetween,
// children: [
// Container(
// padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
// decoration: BoxDecoration(
// color: blueFAFC,
// borderRadius: BorderRadius.circular(18)
// ),
// child: Row(
// mainAxisSize: MainAxisSize.min,
// mainAxisAlignment: MainAxisAlignment.spaceBetween,
// children: [
// const Icon(
// Icons.call_outlined,
// color: blue2C3F,
// size: 18,
// ),
// sizedBoxWT5,
// Text(
// requestType,
// style: GoogleFonts.inter(
// color: blue2C3F,
// fontWeight: FontWeight.w500,
// fontSize: 12,
// )
// )
// ],
// ),
// ),
//
// // Added By Type indicator on the right
// Text(
// addedByType,
// style: GoogleFonts.inter(
// color: blue2C3F,
// fontWeight: FontWeight.w500,
// fontSize: 12,
// )
// ),
// ],
// ),
// const SizedBox(height: 15),
//
// ListView.separated(
// shrinkWrap: true,
// physics: const NeverScrollableScrollPhysics(),
// itemBuilder: (context, detailIndex) {
// final detail = locationDetails[detailIndex];
// return Row(
// children: [
// Image.asset(
// detail['icon']!,
// scale: detail['icon'] == "assets/images/buildings.png" ? 4.5 : 2.9,
// color: Colors.black,
// ),
// sizedBoxWT15,
// Text(
// detail['value']!,
// style: GoogleFonts.poppins(
// color: detail['key'] == 'location' ? blue8ED0 : black0000,
// fontWeight: FontWeight.w400,
// fontSize: 14,
// )
// ),
// ],
// );
// },
// separatorBuilder: (context, index) => sizedBoxHT10,
// itemCount: locationDetails.length
// ),
//
// const SizedBox(height: 16),
//
// InkWell(
// onTap: () {
// final NavigatorState navigator = Navigator.of(context);
//
// print(addedByType +" kkkkkkkkkkkk "+ item.docId);
//
// // if (addedByType == "Customer Care") {
//
// provider.assignPendingRequest(
// context,
// item.docId,
// addedById,
// addedByName,
// addedByPhone
// );
//
// // Use a safer approach for delayed navigation
// Timer(const Duration(seconds: 2), () {
// // Check if navigator is still mounted before using it
// if (navigator.mounted) {
// navigator.pushAndRemoveUntil(
// MaterialPageRoute(
// builder: (context) => AssignedToMeScreen(
// addedById: addedById,
// addedByName: addedByName,
// addedByPhone: addedByPhone,regionId: addedRegion,addedRegion: addedRegion,
// ),
// ),
// (route) => false, // Clear the stack
// );
// }
// });
// } else {
//   // Navigate with the current request ID as before
//   print("Pressed assign to route");
//   callNext(
//       AssignToRouteScreen(
//         requestId: item.docId,
//         addedById: addedById,
//         addedByName: addedByName,
//         addedByPhone: addedByPhone,
//       ),
//       context
//   );
// }
// },
// child: Container(
// width: width,
// padding: const EdgeInsets.symmetric(vertical: 10),
// decoration: BoxDecoration(
// color: blue008E,
// borderRadius: BorderRadius.circular(18)
// ),
// child: Center(
// child: Row(
// mainAxisAlignment: MainAxisAlignment.center,
// children: [
// Image.asset(
// "assets/images/assignIcon.png",
// scale: 3.5,
// ),
// const SizedBox(width: 5),
// Text(
// "Assign to Route",
// style: GoogleFonts.poppins(
// color: whiteFFFF,
// fontWeight: FontWeight.w500,
// fontSize: 14,
// )
// ),
// ],
// ),
// ),
// ),
// ),
// ],
// ),
// ),
// );
// }
// );