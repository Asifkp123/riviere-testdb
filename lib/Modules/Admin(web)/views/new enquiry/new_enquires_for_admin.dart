import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/all_new_enquiry_for_admin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../../widgets/filter_buttons_for_admin.dart';

// ignore: must_be_immutable
class NewEnquiresForAdmin extends StatelessWidget {
  NewEnquiresForAdmin({super.key});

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
  final List<FilterItem> statusItems = [
    FilterItem(name: 'Enquiries', count: 100),
    FilterItem(name: 'Approved Enquiries', count: 40),
    FilterItem(name: 'Converted Leads', count: 20),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final selectedCategory = Provider.of<AdminProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);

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
                                FilterItem(name: 'All', count: 15),
                                FilterItem(name: 'Abu Dhabi', count: 10),
                                FilterItem(name: 'Sharjah', count: 5),
                                FilterItem(name: 'Ajman', count: 5),
                                FilterItem(name: 'Al Ain', count: 5),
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
                                dateProvider.selectFromDate(context);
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
                                        text: dateProvider.fromDate != null
                                            ? DateFormat('dd/MM/yyyy')
                                                .format(dateProvider.fromDate!)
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
                                dateProvider.selectToDate(context);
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
                                        text: dateProvider.toDate != null
                                            ? DateFormat('dd/MM/yyyy')
                                                .format(dateProvider.toDate!)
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
                                    showTitle: false,
                                    title: "",
                                    hintText: "Select Routes",
                                    hintTextSize: 16,
                                    options: generateRoutes(),
                                    onSelected: (String selection) {},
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
                                    items: const [
                                      'Sales Executives',
                                      'Call Center',
                                      'SalesMan',
                                    ],
                                    showShadow: true,
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ],
                            ),
                          ),

                          // Search Executive Name TextField
                          Container(
                            width: 210,
                            height: 50,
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
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 10),
                                hintText: "Search Executive Name",
                                hintStyle: TextStyle(color: grey5454),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          // const SizedBox(width: 67),
                          Spacer(),
                          // Search Button
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 12, horizontal: 15),
                            decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(27)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search,
                                  color: whiteFFFF,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: 'Search',
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: whiteF4F4,
                                )
                              ],
                            ),
                          ),
                          const SizedBox(width: 15),
                          Container(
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
                          const SizedBox(width: 15),

                          // Download Button
                          Container(
                            height: 50,
                            width: 200,
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.width / 106.6),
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
                                    width: MediaQuery.of(context).size.width /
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
    );
  }

  Widget getContentForSelectedCategory(
      BuildContext context, String category, double width) {
    switch (category) {
      case "All":
        return allContent(context);
      case "Abu Dhabi":
        return const Text('Abu Dhabi');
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
