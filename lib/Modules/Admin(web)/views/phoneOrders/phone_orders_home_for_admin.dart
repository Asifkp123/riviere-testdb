import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/all_new_enquiry_for_admin.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';

import '../../controllers/admin_controllers.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'all_content_for_phone_orders.dart';

// class PhoneOrdersHomeForAdmin extends StatelessWidget {
//     PhoneOrdersHomeForAdmin({super.key});
//    List<String> generateRoutes() {
//      return List.generate(
//        55,
//            (index) => 'Route-${101 + index}',
//      );
//    }
//    List<String> enquiryBy = [
//      'Sales Executive',
//      'Call Center',
//      'Sales Man',
//    ];
//
//     final List<FilterItem> items = [
//       FilterItem(name: 'Pending', count: 250),
//       FilterItem(name: 'Delivered', count: 10),
//       FilterItem(name: 'Cancelled', count: 5),
//       FilterItem(name: 'Rescheduled', count: 5),
//     ];
//    @override
//    Widget build(BuildContext context) {
//
//      final width = MediaQuery.of(context).size.width;
//      final selectedCategory = Provider.of<AdminController>(context);
//      final dateProvider = Provider.of<AdminController>(context);
//
//
//      return Scaffold(
//        backgroundColor: whiteFFFF,
//        body: Container(
//          decoration: BoxDecoration(
//            color: whiteFFFF,
//            boxShadow: [
//              BoxShadow(
//                color: const Color(0xFF000000).withOpacity(0.1),
//                offset: const Offset(0, 10),
//                blurRadius: 10,
//                spreadRadius: -10,
//              ),
//              BoxShadow(
//                color: const Color(0xFF000000).withOpacity(0.2),
//                offset: const Offset(0, 20),
//                blurRadius: 20,
//                spreadRadius: -20,
//              ),
//            ],
//            borderRadius: BorderRadius.circular(10),
//          ),
//          child: Padding(
//            padding: const EdgeInsets.all(8.0),
//            child: Column(
//              children: [
//                Row(
//                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                  children: [
//                    Text_Widget(
//                      text: 'Phone Orders',
//                      fontSize: 22,
//                      fontweight: wt500,
//                      color: black1111,
//                    ),
//                    Container(
//                      width: width / 8,
//                      height: 44,
//                      padding: const EdgeInsets.fromLTRB(15, 10, 18, 10),
//                      decoration: BoxDecoration(
//                        color: whiteFFFF,
//                        border: Border.all(color: grey9B9B),
//                        borderRadius: BorderRadius.circular(30),
//                        boxShadow: const [
//                          BoxShadow(
//                            color: Color(0x1A000000),
//                            offset: Offset(0, 4),
//                            blurRadius: 10,
//                            spreadRadius: -2,
//                          ),
//                          BoxShadow(
//                            color: Color(0x33000000),
//                            offset: Offset(0, 4),
//                            blurRadius: 10,
//                            spreadRadius: -2,
//                          ),
//                        ],
//                      ),
//                      child: const TextField(
//                        textAlign: TextAlign.start,
//                        textAlignVertical: TextAlignVertical.center,
//                        decoration: InputDecoration(
//                          contentPadding: EdgeInsets.symmetric(vertical: 10),
//                          hintText: "Search here",
//                          hintStyle: TextStyle(color: grey5454),
//                          border: InputBorder.none,
//                          prefixIcon: Icon(Icons.search, color: black1111),
//                        ),
//                      ),
//                    ),
//                  ],
//                ),
//                sizedBoxHT10,
//                Container(
//                  padding: const EdgeInsets.all(16),
//                  decoration: const BoxDecoration(
//                    color: whiteFFFF,
//                    boxShadow: [
//                      BoxShadow(
//                        color: Color(0x1A000000),
//                        offset: Offset(1, 4),
//                        blurRadius: 15,
//                        spreadRadius: 0,
//                      ),
//                    ],
//                  ),
//                  child: Column(
//                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                    children: [
//                      Row(
//
//                        children: [
//                          Align(
//                            alignment: Alignment.centerLeft,
//                            child: FilterButtonsForAdmin(
//                              unSelectedTextColor: grey5454,
//                              borderColor: grey9B9B,
//                              unSelectedColor: whiteFFFF,
//                              items: [
//                                FilterItem(name: 'All', count: 250),
//                                FilterItem(name: 'Abu Dhabi', count: 10),
//                                FilterItem(name: 'Sharjah', count: 5),
//                                FilterItem(name: 'Ajman', count: 5),
//                                FilterItem(name: 'Al Ain', count: 5),
//                              ],
//                              onItemSelected: (item) {
//                                selectedCategory.setSelectedCity(item.name);
//                              },
//                            ),
//                          ),
//                          sizedBoxWT10,
//                          Expanded(
//                            child: Row(
//
//                              children: [
//                                Expanded(
//                                  child: CustomAutocomplete(
//                                 //   width: width / 6.90,
//                                    height: 44,
//                                    title: "",
//                                    hintText: "Routes",
//                                    options: generateRoutes(),
//                                    onSelected: (String selection) {},
//                                    borderRadius: 30,
//                                    borderColor: grey9B9B,
//                                    showShadow: true,
//                                    showTitle: false,
//                                  ),
//                                ),
//                                sizedBoxWT10,
//                                Expanded(
//                                  child: GestureDetector(
//                                    onTap: () {
//                                      dateProvider.selectFromDate(context);
//                                    },
//                                    child: Container(
//                                      height: 44,
//                                      padding: EdgeInsets.only( left: width / 80, right: width / 80),
//                                      decoration: BoxDecoration(
//                                        borderRadius: BorderRadius.circular(30),
//                                        border: Border.all(color: grey9B9B, width: 1),
//                                        boxShadow: const [
//                                          BoxShadow(
//                                            color: Color(0x1A000000),
//                                            offset: Offset(0, 4),
//                                            blurRadius: 10,
//                                            spreadRadius: -2,
//                                          ),
//                                          BoxShadow(
//                                            color: Color(0x33000000),
//                                            offset: Offset(0, 4),
//                                            blurRadius: 10,
//                                            spreadRadius: -2,
//                                          ),
//                                        ],
//                                        color: Colors.white,
//                                      ),
//                                      child: Row(
//                                        crossAxisAlignment: CrossAxisAlignment.center,
//                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                        children: [
//                                          Text_Widget(
//                                            text: dateProvider.fromDate != null
//                                                ? DateFormat('dd/MM/yyyy').format(dateProvider.fromDate!)
//                                                : 'From Date',
//                                            fontSize: width / 91.83,
//                                            fontweight: wt400,
//                                            color: grey5454,
//                                          ),
//
//                                          Icon(
//                                            Icons.calendar_month,
//                                            size: width / 53.33,
//                                            color: black1111,
//                                          ),
//                                        ],
//                                      ),
//                                    ),
//                                  ),
//                                ),
//                                sizedBoxWT10,
//                                Expanded(
//                                  child: GestureDetector(
//                                    onTap: () {
//                                      dateProvider.selectToDate(context);
//                                    },
//                                    child: Container(
//                                      height: 44,
//                                      padding: EdgeInsets.only( left: width / 80, right: width / 80),
//                                      decoration: BoxDecoration(
//                                        borderRadius: BorderRadius.circular(30),
//                                        border: Border.all(color: grey9B9B, width: 1),
//                                        boxShadow: const [
//                                          BoxShadow(
//                                            color: Color(0x1A000000),
//                                            offset: Offset(0, 4),
//                                            blurRadius: 10,
//                                            spreadRadius: -2,
//                                          ),
//                                          BoxShadow(
//                                            color: Color(0x33000000),
//                                            offset: Offset(0, 4),
//                                            blurRadius: 10,
//                                            spreadRadius: -2,
//                                          ),
//                                        ],
//                                        color: Colors.white,
//                                      ),
//                                      child: Center(
//                                        child: Row(
//                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                          crossAxisAlignment: CrossAxisAlignment.center,
//                                          children: [
//                                            Text_Widget(
//                                              text: dateProvider.toDate != null
//                                                  ? DateFormat('dd/MM/yyyy').format(dateProvider.toDate!)
//                                                  : 'To Date',
//                                              fontSize: width / 91.83,
//                                              fontweight: wt400,
//                                              color: grey5454,
//                                            ),
//                                            Icon(
//                                              Icons.calendar_month,
//                                              size: width / 53.33,
//                                              color: black1111,
//                                            ),
//                                          ],
//                                        ),
//                                      ),
//                                    ),
//                                  ),
//                                ),
//                              ],
//                            ),
//                          ),
//                        ],
//                      ),
//                      sizedBoxHT20,
//                      Row(
//                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                        crossAxisAlignment: CrossAxisAlignment.end,
//                        children: [
//                          Expanded(
//                            child: Row(
//                              children: [
//                                Align(
//                                  alignment: Alignment.centerLeft,
//                                  child: FilterButtonsForAdmin(
//                                    unSelectedTextColor: black0000,
//                                    unSelectedColor: whiteF3F3,
//                                    borderColor: Colors.transparent,
//                                    borderRadius: 8,
//                                    items: items,
//                                    onItemSelected: (item) {
//                                      int index = items.indexOf(item); // Get index of selected status
//                                      selectedCategory.setSelectedIndex(index);
//                                    },
//                                  ),
//                                ),
//                              ],
//                            ),
//                          ),
//                          Container(
//                            width: width / 9.14,
//                            padding: EdgeInsets.symmetric(horizontal: width / 106.6, vertical: width / 128),
//                            decoration: BoxDecoration(
//                              color: blue3F9D,
//                              borderRadius: BorderRadius.circular(30),
//                              boxShadow: const [
//                                BoxShadow(
//                                  color: Color(0xFF333333),
//                                  offset: Offset(0, 4),
//                                  blurRadius: 10,
//                                  spreadRadius: -2,
//                                ),
//                              ],
//                            ),
//                            child: Row(
//                              mainAxisAlignment: MainAxisAlignment.center,
//                              children: [
//                                Image.asset("assets/images/excel icon.png", width: width / 53.33, height: width / 53.33),
//                                SizedBox(width: width / 300),
//                                Text_Widget(
//                                  text: "Download",
//                                  fontSize: width / 80,
//                                  fontweight: wt500,
//                                  color: whiteFFFF,
//                                ),
//                              ],
//                            ),
//                          ),
//                        ],
//                      ),
//                    ],
//                  ),
//
//                ),
//                sizedBoxHT10,
//                Expanded(
//                  child: SingleChildScrollView(
//                    child: Center(
//                      child: getContentForSelectedCategory(
//                        context,
//                        selectedCategory.selectedCity,
//                        selectedCategory.selectedIndex,
//                        width,
//                      ),
//                    ),
//                  ),
//                ),
//              ],
//            ),
//          ),
//        ),
//      );
//    }
//
//    // Widget getContentForSelectedCategory(
//    //     BuildContext context, String category, double width) {
//    //   switch (category) {
//    //     case "Pending":
//    //       return allContentForPhoneOrders(context);
//    //     case "Delivered":
//    //       return const Text('Abu Dhabi');
//    //     case "Cancelled":
//    //       return const Text('Dubai');
//    //     case "Rescheduled":
//    //       return const Text('Sharjah');
//    //     case "Ajman":
//    //       return const Text('Ajman');
//    //     case "Al Ain":
//    //       return const Text('Al Ain');
//    //     default:
//    //       return const Center(child: Text("No Orders Available"));
//    //   }
//    // }
//
//     Widget getContentForSelectedCategory(
//         BuildContext context, String city, int index, double width) {
//       if (city == "All" || (index == 0 && city == "Pending")) {
//         // Display all content when "All" or "Pending" is selected
//         return otherContentForPhoneOrders(context, index);
//       } else {
//         // Display specific content for other cities or filters
//         switch (city) {
//           case "Abu Dhabi":
//             return const Text('Abu Dhabi Orders');
//           case "Sharjah":
//             return const Text('Sharjah Orders');
//           case "Ajman":
//             return const Text('Ajman Orders');
//           case "Al Ain":
//             return const Text('Al Ain Orders');
//           default:
//             return const Center(child: Text("No Orders Available"));
//         }
//       }
//     }
//
//
//     Widget otherContentForPhoneOrders(BuildContext context, int index) {
//       // Return the content based on the selected status/index
//       switch (index) {
//         case 0: // Pending
//           return allContentForPhoneOrders(context);
//         case 1: // Delivered
//           return const Text('Delivered Orders');
//         case 2: // Cancelled
//           return const Text('Cancelled Orders');
//         default:
//           return const Center(child: Text("No Orders Available"));
//       }
//     }
//
//
// }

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

  final List<FilterItem> cityItems = [
    FilterItem(name: 'All', count: 250),
    FilterItem(name: 'Abu Dhabi', count: 10),
    FilterItem(name: 'Sharjah', count: 5),
    FilterItem(name: 'Ajman', count: 5),
    FilterItem(name: 'Al Ain', count: 5),
  ];

  final List<FilterItem> statusItems = [
    FilterItem(name: 'Pending', count: 250),
    FilterItem(name: 'Delivered', count: 10),
    FilterItem(name: 'Cancelled', count: 5),
    FilterItem(name: 'Rescheduled', count: 5),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final adminController = Provider.of<AdminController>(context);
    final dateProvider = Provider.of<AdminController>(context);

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
                    text: 'Phone Orders',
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
                    // City filters and other filters row
                    Row(
                      children: [
                        // City filters
                        Align(
                          alignment: Alignment.centerLeft,
                          child: FilterButtonsForAdmin(
                            unSelectedTextColor: grey5454,
                            borderColor: grey9B9B,
                            unSelectedColor: whiteFFFF,
                            items: cityItems,
                            onItemSelected: (item) {
                              adminController.setSelectedCity(item.name);
                            },
                            isStatusFilter: false,
                          ),
                        ),
                        sizedBoxWT10,
                        // Routes and date filters
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomAutocomplete(
                                  height: 44,
                                  title: "",
                                  hintText: "Routes",
                                  options: generateRoutes(),
                                  onSelected: (String selection) {},
                                  borderRadius: 30,
                                  borderColor: grey9B9B,
                                  showShadow: true,
                                  showTitle: false,
                                ),
                              ),
                              sizedBoxWT10,
                              // From date picker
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
                                              ? DateFormat('dd/MM/yyyy')
                                              .format(dateProvider.fromDate!)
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
                              Align(
                                alignment: Alignment.centerLeft,
                                child: FilterButtonsForAdmin(
                                  unSelectedTextColor: black0000,
                                  unSelectedColor: whiteF3F3,
                                  borderColor: Colors.transparent,
                                  borderRadius: 8,
                                  items: statusItems,
                                  onItemSelected: (item) {
                                    int index = statusItems.indexOf(item);
                                    adminController.setSelectedIndex(index);
                                  },
                                  isStatusFilter: true,
                                ),
                              ),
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
      case 0: // Pending
        return allContentForPhoneOrders(context);
      case 1: // Delivered
        return const Text('Delivered Orders');
      case 2: // Cancelled
        return const Text('Cancelled Orders');
      case 3: // Rescheduled
        return const Text('Rescheduled Orders');
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}