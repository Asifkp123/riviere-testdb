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
                      salesManagerProvider.getPhoneOrderAssignedFromCustomerCare(addedById);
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
            return const Center(child: CircularProgressIndicator());
          }



          final items = provider.filteredPendingCustomerCareList;
          if (items.isEmpty) {
            return  Center(child: Text("No tasks found",style: GoogleFonts.poppins(
              fontSize: 15
            ),));
          }
          return ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(height: 10);
              },
              itemCount: items.length,
              itemBuilder: (BuildContext context, int index) {
                final item = items[index];

                // String requestType = 'Shift Customer';
                String requestType = 'Phone Order';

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
                    // provider.toggle(index);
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
                                  color: blueFAFC,
                                  borderRadius: BorderRadius.circular(18)
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Icon(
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
                                addedByType,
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

                        const SizedBox(height: 16),

                        InkWell(
                          onTap: () {
                            final NavigatorState navigator = Navigator.of(context);

                            print(addedByType +" kkkkkkkkkkkk "+ item.docId);

                            // if (addedByType == "Customer Care") {

                              provider.assignPendingRequest(
                                  context,
                                  item.docId,
                                  addedById,
                                  addedByName,
                                  addedByPhone
                              );

                              // Use a safer approach for delayed navigation
                              Timer(const Duration(seconds: 2), () {
                                // Check if navigator is still mounted before using it
                                if (navigator.mounted) {
                                  navigator.pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (context) => AssignedToMeScreen(
                                        addedById: addedById,
                                        addedByName: addedByName,
                                        addedByPhone: addedByPhone,regionId: addedRegion,addedRegion: addedRegion,
                                      ),
                                    ),
                                        (route) => false, // Clear the stack
                                  );
                                }
                              });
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
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                color: blue008E,
                                borderRadius: BorderRadius.circular(18)
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/assignIcon.png",
                                    scale: 3.5,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                      "Assign to Route",
                                      style: GoogleFonts.poppins(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      )
                                  ),
                                ],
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



///
// class AssignedToMeScreen extends StatelessWidget {
//   String addedById;
//   String addedByName;
//   String addedByPhone;
//    AssignedToMeScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//         backgroundColor: whiteF7F7,
//         appBar: Appbar_Widget(
//           title: "Tasks",
//           fontSize: 16,
//           fontWeight: wt500,
//           onBackPressed: () {
//             Navigator.pushAndRemoveUntil(
//               context,
//               MaterialPageRoute(
//                   builder: (context) => SalesManagerNavBarScreen(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,)),
//               (route) => false,
//             );
//           },
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Consumer2<MainProvider,SalesManagerMainProvider>(builder: (context, value,salesManagerProvider, _) {
//             String selectedCategoryForAssignedToMe =
//                 value.selectedRouteCategoryForAssignedToMe;
//             return Column(
//               children: [
//                 CustomCustomerTabBar(
//                   categories: const ["Pending", "Assigned"],
//                   selectedCategory: selectedCategoryForAssignedToMe,
//                   onCategorySelected: (category) {
//                     value.setRouteForAssignedToMeCategory(category);
//
//                   },
//                   onTabIndexChanged: (index) {
//                     value.setPageIndex(index);
//                     if (index == 0) {
//                       salesManagerProvider.fetchShiftLocationRequests();
//                     } else if (index == 1) {
//                       salesManagerProvider.fetchAssignedShiftLocationRequests();
//                     }
//                   },
//                 ),
//                 const SizedBox(
//                   height: 16,
//                 ),
//                 _getContentForSelectedCategoryForSalesManagerRouter(
//                     selectedCategoryForAssignedToMe, context,addedById,addedByName,addedByPhone),
//               ],
//             );
//           }),
//         ));
//   }
// }
//
// // // Widget pending(BuildContext context) {
// // //   List<String> assignType = [
// // //     'New Enquiry',
// // //     'Phone Order',
// // //     'Shift Customer',
// // //     'Shift Customer',
// // //     'Shift Customer'
// // //   ];
// // //   List<String> icons = [
// // //     "assets/images/globeSearch.png",
// // //     "assets/images/location.png",
// // //     "assets/images/road.png",
// // //     "assets/images/streetBoard.png",
// // //     "assets/images/buildings.png",
// // //   ];
// // //   List<String> details = [
// // //     "Dubai",
// // //     "12.401370, 75.716531",
// // //     "Main Road name",
// // //     "Street name",
// // //     "Shadiya Building - 101 A",
// // //   ];
// // //
// // //   var height = MediaQuery.of(context).size.height;
// // //   var width = MediaQuery.of(context).size.width;
// // //   return Expanded(
// // //     child:
// // //         Consumer<ServiceAgreementProvider>(builder: (context, provider, child) {
// // //       return ListView.separated(
// // //           separatorBuilder: (BuildContext context, int index) {
// // //             return const SizedBox(
// // //               height: 10,
// // //             );
// // //           },
// // //           itemCount: 5,
// // //           itemBuilder: (BuildContext context, int index) {
// // //             return InkWell(
// // //               onTap: () {
// // //                 provider.toggle(index);
// // //               },
// // //               child: AnimatedContainer(
// // //                 duration: const Duration(milliseconds: 300),
// // //                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// // //                 decoration: BoxDecoration(
// // //                     color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
// // //                 child: Column(
// // //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // //                   children: [
// // //                     Container(
// // //                       // width:
// // //                       //     index == 0 || index == 1 ? width / 2.8 : width / 2.5,
// // //                       padding: EdgeInsets.symmetric(horizontal: 9, vertical: 4),
// // //                       decoration: BoxDecoration(
// // //                           color: assignType[index] == 'New Enquiry'
// // //                               ? Color(0xFFFFF5EC)
// // //                               : assignType[index] == 'Phone Order'
// // //                                   ? blueF0FF
// // //                                   : blueFAFC,
// // //                           borderRadius: BorderRadius.circular(18)),
// // //                       child: Row(
// // //                         mainAxisSize: MainAxisSize.min,
// // //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //                         children: [
// // //                           assignType[index] == 'New Enquiry'
// // //                               ? Icon(
// // //                                   Icons.person_outlined,
// // //                                   color: blue2C3F,
// // //                                   size: 20,
// // //                                 )
// // //                               : assignType[index] == 'Phone Order'
// // //                                   ? Icon(
// // //                                       Icons.call_outlined,
// // //                                       color: blue2C3F,
// // //                                       size: 18,
// // //                                     )
// // //                                   : Icon(
// // //                                       Icons.call_outlined,
// // //                                       color: blue2C3F,
// // //                                       size: 18,
// // //                                     ),
// // //                           sizedBoxWT5,
// // //                           Text(assignType[index],
// // //                               style: GoogleFonts.inter(
// // //                                 color: blue2C3F,
// // //                                 fontWeight: FontWeight.w500,
// // //                                 fontSize: 12,
// // //                               ))
// // //                         ],
// // //                       ),
// // //                     ),
// // //                     SizedBox(
// // //                       height: 15,
// // //                     ),
// // //
// // //                     ListView.separated(
// // //                         shrinkWrap: true,
// // //                         physics: NeverScrollableScrollPhysics(),
// // //                         itemBuilder: (context, index) => Row(
// // //                               children: [
// // //                                 Image.asset(
// // //                                   icons[index],
// // //                                   scale: icons[index] ==
// // //                                           "assets/images/buildings.png"
// // //                                       ? 4.5
// // //                                       : 2.9,
// // //                                   color: Colors.black,
// // //                                 ),
// // //                                 sizedBoxWT15,
// // //                                 Text(details[index],
// // //                                     style: GoogleFonts.poppins(
// // //                                       color: details[index] ==
// // //                                               "12.401370, 75.716531"
// // //                                           ? blue8ED0
// // //                                           : black0000,
// // //                                       fontWeight: FontWeight.w400,
// // //                                       fontSize: 14,
// // //                                     )),
// // //                               ],
// // //                             ),
// // //                         separatorBuilder: (context, index) => sizedBoxHT10,
// // //                         itemCount: icons.length),
// // //
// // //                     SizedBox(
// // //                       height: 7,
// // //                     ),
// // //                     if (provider.isExpanded(index))
// // //                       Column(
// // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // //                         children: [
// // //                           Row(
// // //                             children: [
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/buildings.png",
// // //                                     scale: 4.5,
// // //                                     color: black0000,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "80",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 10,
// // //                               ),
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/iconservice.png",
// // //                                     scale: 4,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "5",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 10,
// // //                               ),
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/bed.png",
// // //                                     scale: 4,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "306",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 10,
// // //                               ),
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/waterbottle.png",
// // //                                     scale: 4.7,
// // //                                     color: black1111,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "2",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                             ],
// // //                           ),
// // //                           sizedBoxHT5,
// // //                           Row(
// // //                             children: [
// // //                               Image.asset(
// // //                                 "assets/images/user 2.png",
// // //                                 scale: 3,
// // //                                 color: grey5454,
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 5,
// // //                               ),
// // //                               Text_Widget(
// // //                                 text: "Muhammed Irfan",
// // //                                 fontSize: font12,
// // //                                 color: grey5454,
// // //                               )
// // //                             ],
// // //                           ),
// // //                           sizedBoxHT5,
// // //                           Row(
// // //                             children: [
// // //                               Icon(
// // //                                 Icons.call_outlined,
// // //                                 size: 18,
// // //                                 color: grey5454,
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 5,
// // //                               ),
// // //                               Text_Widget(
// // //                                 text: "7896755432",
// // //                                 fontSize: font12,
// // //                                 color: grey5454,
// // //                               )
// // //                             ],
// // //                           ),
// // //                         ],
// // //                       ),
// // //
// // //                     // SizedBox(height: 9,),
// // //                     //
// // //                     // Container(
// // //                     //   width: width,
// // //                     //   padding: EdgeInsets.symmetric(vertical: 10),
// // //                     //   decoration: BoxDecoration(
// // //                     //       color: greyEBEB,
// // //                     //       borderRadius: BorderRadius.circular(18)
// // //                     //   ),
// // //                     //   child: Center(
// // //                     //     child: Text("show More Details",
// // //                     //         style: GoogleFonts.poppins(
// // //                     //           color: black1111,
// // //                     //           fontWeight: FontWeight.w500,
// // //                     //           fontSize: 10,
// // //                     //         )),
// // //                     //   ),
// // //                     // ),
// // //                     SizedBox(
// // //                       height: 16,
// // //                     ),
// // //                     InkWell(
// // //                       onTap: () {
// // //                         callNext(AssignToRouteScreen(), context);
// // //                       },
// // //                       child: Container(
// // //                         width: width,
// // //                         padding: EdgeInsets.symmetric(vertical: 10),
// // //                         decoration: BoxDecoration(
// // //                             color: blue008E,
// // //                             borderRadius: BorderRadius.circular(18)),
// // //                         child: Center(
// // //                           child: Row(
// // //                             mainAxisAlignment: MainAxisAlignment.center,
// // //                             children: [
// // //                               Image.asset(
// // //                                 "assets/images/assignIcon.png",
// // //                                 scale: 3.5,
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 5,
// // //                               ),
// // //                               Text("Assign to Route",
// // //                                   style: GoogleFonts.poppins(
// // //                                     color: whiteFFFF,
// // //                                     fontWeight: FontWeight.w500,
// // //                                     fontSize: 14,
// // //                                   )),
// // //                             ],
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             );
// // //           });
// // //     }),
// // //   );
// // // }
// //
// // for shift Customer
//
// Widget pending(BuildContext context, String addedById,
//     String addedByName,
//     String addedByPhone) {
//
//   var height = MediaQuery.of(context).size.height;
//   var width = MediaQuery.of(context).size.width;
//
//   const String addedByType = "SALESMAN";
//
//   return Expanded(
//     child: Consumer<SalesManagerMainProvider>(
//         builder: (context, provider, child) {
//           // Check if shift location data is loaded
//           if (provider.shiftLocationRequestLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//
//           final items = provider.filteredShiftLocationRequestList;
//
//           return ListView.separated(
//               separatorBuilder: (BuildContext context, int index) {
//                 return const SizedBox(height: 10);
//               },
//               itemCount: items.length,
//               itemBuilder: (BuildContext context, int index) {
//                 final item = items[index];
//
//                 String requestType = 'Shift Customer';
//
//                 Map<String, String> locationIcons = {
//                   'region': "assets/images/globeSearch.png",
//                   'location': "assets/images/location.png",
//                   'mainRoad': "assets/images/road.png",
//                   'streetName': "assets/images/streetBoard.png",
//                   'buildingName': "assets/images/buildings.png",
//                 };
//
//                 // Get location details to display
//                 List<Map<String, String>> locationDetails = [
//                   {'key': 'region', 'value': item.region, 'icon': locationIcons['region']!},
//                   {'key': 'location', 'value': item.location, 'icon': locationIcons['location']!},
//                   {'key': 'mainRoad', 'value': item.mainRoad, 'icon': locationIcons['mainRoad']!},
//                   {'key': 'streetName', 'value': item.streetName, 'icon': locationIcons['streetName']!},
//                   {'key': 'buildingName', 'value': "${item.buildingName} - ${item.buildingNumber}", 'icon': locationIcons['buildingName']!},
//                 ];
//
//                 return InkWell(
//                   onTap: () {
//                     // provider.toggle(index);
//                   },
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 300),
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(8)
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Header row with requestType and addedByType
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
//                               decoration: BoxDecoration(
//                                   color: blueFAFC,
//                                   borderRadius: BorderRadius.circular(18)
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const Icon(
//                                     Icons.call_outlined,
//                                     color: blue2C3F,
//                                     size: 18,
//                                   ),
//                                   sizedBoxWT5,
//                                   Text(
//                                       requestType,
//                                       style: GoogleFonts.inter(
//                                         color: blue2C3F,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       )
//                                   )
//                                 ],
//                               ),
//                             ),
//
//                             // Added By Type indicator on the right
//                             Text(
//                                 addedByType,
//                                 style: GoogleFonts.inter(
//                                   color: blue2C3F,
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 12,
//                                 )
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 15),
//
//                         ListView.separated(
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             itemBuilder: (context, detailIndex) {
//                               final detail = locationDetails[detailIndex];
//                               return Row(
//                                 children: [
//                                   Image.asset(
//                                     detail['icon']!,
//                                     scale: detail['icon'] == "assets/images/buildings.png" ? 4.5 : 2.9,
//                                     color: Colors.black,
//                                   ),
//                                   sizedBoxWT15,
//                                   Text(
//                                       detail['value']!,
//                                       style: GoogleFonts.poppins(
//                                         color: detail['key'] == 'location' ? blue8ED0 : black0000,
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 14,
//                                       )
//                                   ),
//                                 ],
//                               );
//                             },
//                             separatorBuilder: (context, index) => sizedBoxHT10,
//                             itemCount: locationDetails.length
//                         ),
//
//                         const SizedBox(height: 16),
//
//                         InkWell(
//                           onTap: () {
//                             final NavigatorState navigator = Navigator.of(context);
//
//                             if (addedByType == "SALESMAN") {
//                               print(addedByType);
//
//                               provider.assignShiftLocationRequest(
//                                   context,
//                                   item.requestId,
//                                   addedById,
//                                   addedByName,
//                                   addedByPhone
//                               );
//
//                               // Use a safer approach for delayed navigation
//                               Timer(const Duration(seconds: 2), () {
//                                 // Check if navigator is still mounted before using it
//                                 if (navigator.mounted) {
//                                   navigator.pushAndRemoveUntil(
//                                     MaterialPageRoute(
//                                       builder: (context) => AssignedToMeScreen(
//                                         addedById: addedById,
//                                         addedByName: addedByName,
//                                         addedByPhone: addedByPhone,
//                                       ),
//                                     ),
//                                         (route) => false, // Clear the stack
//                                   );
//                                 }
//                               });
//                             } else {
//                               // Navigate with the current request ID as before
//                               callNext(
//                                   AssignToRouteScreen(
//                                     requestId: item.requestId,
//                                     addedById: addedById,
//                                     addedByName: addedByName,
//                                     addedByPhone: addedByPhone,
//                                   ),
//                                   context
//                               );
//                             }
//                           },
//                           child: Container(
//                             width: width,
//                             padding: const EdgeInsets.symmetric(vertical: 10),
//                             decoration: BoxDecoration(
//                                 color: blue008E,
//                                 borderRadius: BorderRadius.circular(18)
//                             ),
//                             child: Center(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Image.asset(
//                                     "assets/images/assignIcon.png",
//                                     scale: 3.5,
//                                   ),
//                                   const SizedBox(width: 5),
//                                   Text(
//                                       "Assign to Route",
//                                       style: GoogleFonts.poppins(
//                                         color: whiteFFFF,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 14,
//                                       )
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }
//           );
//         }
//     ),
//   );
// }
// // // Widget Assigned(BuildContext context) {
// // //   List<String> assignType = [
// // //     'New Enquiry',
// // //     'Phone Order',
// // //     'Shift Customer',
// // //     'Shift Customer',
// // //     'Shift Customer'
// // //   ];
// // //   List<String> icons = [
// // //     "assets/images/globeSearch.png",
// // //     "assets/images/location.png",
// // //     "assets/images/road.png",
// // //     "assets/images/streetBoard.png",
// // //     "assets/images/buildings.png",
// // //   ];
// // //   List<String> details = [
// // //     "Dubai",
// // //     "12.401370, 75.716531",
// // //     "Main Road name",
// // //     "Street name",
// // //     "Shadiya Building - 101 A",
// // //   ];
// // //   var height = MediaQuery.of(context).size.height;
// // //   var width = MediaQuery.of(context).size.width;
// // //   return Expanded(
// // //     child:
// // //         Consumer<ServiceAgreementProvider>(builder: (context, provider, child) {
// // //       return ListView.separated(
// // //           separatorBuilder: (BuildContext context, int index) {
// // //             return SizedBox(
// // //               height: 10,
// // //             );
// // //           },
// // //           itemCount: 5,
// // //           itemBuilder: (BuildContext context, int index) {
// // //             return InkWell(
// // //               onTap: () {
// // //                 provider.toggle(index);
// // //               },
// // //               child: AnimatedContainer(
// // //                 duration: const Duration(milliseconds: 300),
// // //                 padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// // //                 decoration: BoxDecoration(
// // //                     color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
// // //                 child: Column(
// // //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // //                   children: [
// // //                     Container(
// // //                       padding: EdgeInsets.symmetric(horizontal: 9, vertical: 4),
// // //                       decoration: BoxDecoration(
// // //                           color: assignType[index] == 'New Enquiry'
// // //                               ? Color(0xFFFFF5EC)
// // //                               : assignType[index] == 'Phone Order'
// // //                                   ? blueF0FF
// // //                                   : blueFAFC,
// // //                           borderRadius: BorderRadius.circular(18)),
// // //                       child: Row(
// // //                         mainAxisSize: MainAxisSize.min,
// // //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //                         children: [
// // //                           assignType[index] == 'New Enquiry'
// // //                               ? Icon(
// // //                                   Icons.person_outlined,
// // //                                   color: blue2C3F,
// // //                                   size: 20,
// // //                                 )
// // //                               : assignType[index] == 'Phone Order'
// // //                                   ? Icon(
// // //                                       Icons.call_outlined,
// // //                                       color: blue2C3F,
// // //                                       size: 18,
// // //                                     )
// // //                                   : Icon(
// // //                                       Icons.call_outlined,
// // //                                       color: blue2C3F,
// // //                                       size: 18,
// // //                                     ),
// // //                           sizedBoxWT5,
// // //                           Text(assignType[index],
// // //                               style: GoogleFonts.inter(
// // //                                 color: blue2C3F,
// // //                                 fontWeight: FontWeight.w500,
// // //                                 fontSize: 12,
// // //                               ))
// // //                         ],
// // //                       ),
// // //                     ),
// // //                     SizedBox(
// // //                       height: 15,
// // //                     ),
// // //
// // //                     ListView.separated(
// // //                         shrinkWrap: true,
// // //                         physics: NeverScrollableScrollPhysics(),
// // //                         itemBuilder: (context, index) => Row(
// // //                               children: [
// // //                                 Image.asset(
// // //                                   icons[index],
// // //                                   scale: icons[index] ==
// // //                                           "assets/images/buildings.png"
// // //                                       ? 4.5
// // //                                       : 2.9,
// // //                                   color: Colors.black,
// // //                                 ),
// // //                                 sizedBoxWT15,
// // //                                 Text(details[index],
// // //                                     style: GoogleFonts.poppins(
// // //                                       color: details[index] ==
// // //                                               "12.401370, 75.716531"
// // //                                           ? blue8ED0
// // //                                           : black0000,
// // //                                       fontWeight: FontWeight.w400,
// // //                                       fontSize: 14,
// // //                                     )),
// // //                               ],
// // //                             ),
// // //                         separatorBuilder: (context, index) => sizedBoxHT10,
// // //                         itemCount: icons.length),
// // //
// // //                     SizedBox(
// // //                       height: 7,
// // //                     ),
// // //                     if (provider.isExpanded(index))
// // //                       Column(
// // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // //                         children: [
// // //                           Row(
// // //                             children: [
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/buildings.png",
// // //                                     scale: 4.5,
// // //                                     color: black0000,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "80",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 10,
// // //                               ),
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/iconservice.png",
// // //                                     scale: 4,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "5",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 10,
// // //                               ),
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/bed.png",
// // //                                     scale: 4,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "306",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 10,
// // //                               ),
// // //                               Row(
// // //                                 children: [
// // //                                   Image.asset(
// // //                                     "assets/images/waterbottle.png",
// // //                                     scale: 4.7,
// // //                                     color: black1111,
// // //                                   ),
// // //                                   SizedBox(
// // //                                     width: 5,
// // //                                   ),
// // //                                   Text_Widget(
// // //                                     text: "2",
// // //                                     fontSize: font12,
// // //                                     color: Colors.black,
// // //                                     fontweight: wt400,
// // //                                   )
// // //                                 ],
// // //                               ),
// // //                             ],
// // //                           ),
// // //                           sizedBoxHT5,
// // //                           Row(
// // //                             children: [
// // //                               Image.asset(
// // //                                 "assets/images/user 2.png",
// // //                                 scale: 3,
// // //                                 color: grey5454,
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 5,
// // //                               ),
// // //                               Text_Widget(
// // //                                 text: "Muhammed Irfan",
// // //                                 fontSize: font12,
// // //                                 color: grey5454,
// // //                               )
// // //                             ],
// // //                           ),
// // //                           sizedBoxHT5,
// // //                           Row(
// // //                             children: [
// // //                               Icon(
// // //                                 Icons.call_outlined,
// // //                                 size: 18,
// // //                                 color: grey5454,
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 5,
// // //                               ),
// // //                               Text_Widget(
// // //                                 text: "7896755432",
// // //                                 fontSize: font12,
// // //                                 color: grey5454,
// // //                               )
// // //                             ],
// // //                           ),
// // //                         ],
// // //                       ),
// // //
// // //                     // SizedBox(height: 9,),
// // //                     //
// // //                     // Container(
// // //                     //   width: width,
// // //                     //   padding: EdgeInsets.symmetric(vertical: 10),
// // //                     //   decoration: BoxDecoration(
// // //                     //       color: greyEBEB,
// // //                     //       borderRadius: BorderRadius.circular(18)
// // //                     //   ),
// // //                     //   child: Center(
// // //                     //     child: Text("show More Details",
// // //                     //         style: GoogleFonts.poppins(
// // //                     //           color: black1111,
// // //                     //           fontWeight: FontWeight.w500,
// // //                     //           fontSize: 10,
// // //                     //         )),
// // //                     //   ),
// // //                     // ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             );
// // //           });
// // //     }),
// // //   );
// // // }
// Widget Assigned(BuildContext context) {
//   var height = MediaQuery.of(context).size.height;
//   var width = MediaQuery.of(context).size.width;
//
//   return Expanded(
//     child: Consumer<SalesManagerMainProvider>(
//         builder: (context, provider, child) {
//           // Check if assigned shift location data is loaded
//           if (provider.assignedShiftLocationRequestLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           final items = provider.filteredAssignedShiftLocationRequestList;
//
//           if (items.isEmpty) {
//             return const Center(child: Text("No assigned requests found"));
//           }
//
//           return ListView.separated(
//               separatorBuilder: (BuildContext context, int index) {
//                 return const SizedBox(height: 10);
//               },
//               itemCount: items.length,
//               itemBuilder: (BuildContext context, int index) {
//                 final item = items[index];
//
//                 String requestType = 'Shift Customer';
//                 if (item.addedByType == 'NEW_ENQUIRY') {
//                   requestType = 'New Enquiry';
//                 } else if (item.addedByType == 'PHONE_ORDER') {
//                   requestType = 'Phone Order';
//                 }
//
//                 Map<String, String> locationIcons = {
//                   'region': "assets/images/globeSearch.png",
//                   'location': "assets/images/location.png",
//                   'mainRoad': "assets/images/road.png",
//                   'streetName': "assets/images/streetBoard.png",
//                   'buildingName': "assets/images/buildings.png",
//                 };
//
//                 // Get location details to display
//                 List<Map<String, String>> locationDetails = [
//                   {'key': 'region', 'value': item.region, 'icon': locationIcons['region']!},
//                   {'key': 'location', 'value': item.location, 'icon': locationIcons['location']!},
//                   {'key': 'mainRoad', 'value': item.mainRoad, 'icon': locationIcons['mainRoad']!},
//                   {'key': 'streetName', 'value': item.streetName, 'icon': locationIcons['streetName']!},
//                   {'key': 'buildingName', 'value': "${item.buildingName} - ${item.buildingNumber}", 'icon': locationIcons['buildingName']!},
//                 ];
//
//                 return InkWell(
//                   onTap: () {
//                     provider.toggle(index);
//                   },
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 300),
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(8)
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Header row with requestType and addedByType
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
//                               decoration: BoxDecoration(
//                                   color: requestType == 'New Enquiry'
//                                       ? const Color(0xFFFFF5EC)
//                                       : requestType == 'Phone Order'
//                                       ? blueF0FF
//                                       : blueFAFC,
//                                   borderRadius: BorderRadius.circular(18)
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   requestType == 'New Enquiry'
//                                       ? const Icon(
//                                     Icons.person_outlined,
//                                     color: blue2C3F,
//                                     size: 20,
//                                   )
//                                       : const Icon(
//                                     Icons.call_outlined,
//                                     color: blue2C3F,
//                                     size: 18,
//                                   ),
//                                   sizedBoxWT5,
//                                   Text(
//                                       requestType,
//                                       style: GoogleFonts.inter(
//                                         color: blue2C3F,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12,
//                                       )
//                                   )
//                                 ],
//                               ),
//                             ),
//
//                             // Added By Type indicator on the right
//                             Text(
//                                 item.addedByType,
//                                 style: GoogleFonts.inter(
//                                   color: blue2C3F,
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 12,
//                                 )
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 15),
//
//                         ListView.separated(
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             itemBuilder: (context, detailIndex) {
//                               final detail = locationDetails[detailIndex];
//                               return Row(
//                                 children: [
//                                   Image.asset(
//                                     detail['icon']!,
//                                     scale: detail['icon'] == "assets/images/buildings.png" ? 4.5 : 2.9,
//                                     color: Colors.black,
//                                   ),
//                                   sizedBoxWT15,
//                                   Text(
//                                       detail['value']!,
//                                       style: GoogleFonts.poppins(
//                                         color: detail['key'] == 'location' ? blue8ED0 : black0000,
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 14,
//                                       )
//                                   ),
//                                 ],
//                               );
//                             },
//                             separatorBuilder: (context, index) => sizedBoxHT10,
//                             itemCount: locationDetails.length
//                         ),
//
//                         const SizedBox(height: 7),
//
//                         // Expanded details section
//                         if (provider.isExpanded(index))
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Image.asset(
//                                         "assets/images/buildings.png",
//                                         scale: 4.5,
//                                         color: black0000,
//                                       ),
//                                       const SizedBox(width: 5),
//                                       Text_Widget(
//                                         text: item.floor,
//                                         fontSize: font12,
//                                         color: Colors.black,
//                                         fontweight: wt400,
//                                       )
//                                     ],
//                                   ),
//                                   const SizedBox(width: 10),
//                                   Row(
//                                     children: [
//                                       Image.asset(
//                                         "assets/images/iconservice.png",
//                                         scale: 4,
//                                       ),
//                                       const SizedBox(width: 5),
//                                       Text_Widget(
//                                         text: item.roomNumber,
//                                         fontSize: font12,
//                                         color: Colors.black,
//                                         fontweight: wt400,
//                                       )
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                               sizedBoxHT5,
//                               if (item.locationRemarks.isNotEmpty)
//                                 Row(
//                                   children: [
//                                     const Icon(
//                                       Icons.notes,
//                                       size: 18,
//                                       color: grey5454,
//                                     ),
//                                     const SizedBox(width: 5),
//                                     Text_Widget(
//                                       text: item.locationRemarks,
//                                       fontSize: font12,
//                                       color: grey5454,
//                                     )
//                                   ],
//                                 ),
//                               sizedBoxHT5,
//                               Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.date_range,
//                                     size: 18,
//                                     color: grey5454,
//                                   ),
//                                   const SizedBox(width: 5),
//                                   Text_Widget(
//                                     text: DateFormat('dd MMM yyyy').format(item.requestedDate),
//                                     fontSize: font12,
//                                     color: grey5454,
//                                   )
//                                 ],
//                               ),
//                             ],
//                           ),
//
//                         const SizedBox(height: 16),
//
//                         // Show more/less details button
//                         InkWell(
//                           onTap: () {
//                             provider.toggle(index);
//                           },
//                           child: Container(
//                             width: width,
//                             padding: const EdgeInsets.symmetric(vertical: 10),
//                             decoration: BoxDecoration(
//                                 color: greyEBEB,
//                                 borderRadius: BorderRadius.circular(18)
//                             ),
//                             child: Center(
//                               child: Text(
//                                   provider.isExpanded(index) ? "Show Less Details" : "Show More Details",
//                                   style: GoogleFonts.poppins(
//                                     color: black1111,
//                                     fontWeight: FontWeight.w500,
//                                     fontSize: 10,
//                                   )
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }
//           );
//         }
//     ),
//   );
// }
//
// Widget _getContentForSelectedCategoryForSalesManagerRouter(
//     String category, BuildContext context,String addedById,
//     String addedByName,
//     String addedByPhone) {
//   switch (category) {
//     case "Pending":
//       return pending(context,addedById,addedByName,addedByPhone);
//     case "Assigned":
//       return Assigned(context);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
