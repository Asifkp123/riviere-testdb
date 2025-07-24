import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import 'package:flutter/scheduler.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'activites_ticketraised_tab_screen_for_care.dart';
import 'activities_all_tab_screen_for_care.dart';
import 'activities_existingcustomer_tab_screen_for_care.dart';
import 'activities_locationshifted_tab_screen_for_care.dart';
import 'activities_newcustomer_tab_screen_for_care.dart';
import 'activities_onvacation_tab_screen_for_care.dart';
import 'activities_other_tab_screen_for_care.dart';
import 'activities_pending_tab_screen_for_care.dart';
import 'activities_phoneorders_tab_screen_for_care.dart';
import 'activities_splitaccount_tab_screen_for_care.dart';
import 'activity_newConnection_tab_screen_for_care.dart';
import 'activity_serviceRequest_tab_screen_for-care.dart';

class ActivitiesCustomTabCareWeb extends StatefulWidget {
  const ActivitiesCustomTabCareWeb({super.key});

  @override
  State<ActivitiesCustomTabCareWeb> createState() =>
      _ActivitiesCustomTabCareWebState();
}

class _ActivitiesCustomTabCareWebState
    extends State<ActivitiesCustomTabCareWeb> {
  DateTime? enquiryDate;
  DateTime? followUpDate;
  TextEditingController searchController = TextEditingController();


  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context,carePro,child) {

              if (carePro.dateRanges.isNotEmpty &&
                  !carePro.dateRanges.contains(carePro.selectedWeek)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  carePro.selectCusWeekDate(carePro.dateRanges.first);
                });
              }
              if (![
                "Select Month",
                "January",
                "February",
                "March",
                "April",
                "May",
                "June",
                "July",
                "August",
                "September",
                "October",
                "November",
                "December"
              ].contains(carePro.selectedActivityMonth)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  carePro.selectMonth("Select Month");
                });
              }
              return Column(
                children: [
                  sizedBoxHT3,
                  // Updated Filter Bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        // Back Arrow
                        InkWell(
                          onTap: () {
                            back(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 15,
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Activities Title
                        const Text_Widget(
                          text: "Activities",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: black1111,
                        ),
                        const SizedBox(width: 10),
                        // Dropdown for selecting the tab (Activity Type)
                        // Container(
                        //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     borderRadius: BorderRadius.circular(30),
                        //     border: Border.all(color: Colors.grey.shade400),
                        //   ),
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.symmetric(vertical: 4.0),
                        //         child: Text(
                        //           'Tickets Raised',
                        //           style: GoogleFonts.poppins(
                        //             fontSize: 14,
                        //             color: Colors.black,
                        //             fontWeight: FontWeight.bold,
                        //           ),
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        SizedBox(
                          width: width/1.11,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                IconDropDown(),
                                SizedBox(width: 10),
                                // Search Customer Name/ID
                                SizedBox(
                                  height: 40,
                                  width: 210,
                                  child: TextFormField(
                                    controller: searchController,
                                    onChanged: (value) {
                                      carePro.activitySearchController.text = value;
                                    },
                                    decoration: InputDecoration(
                                      prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
                                      hintText: "Search Customer Name , Id",
                                      hintStyle: GoogleFonts.poppins(
                                      color: const Color(0xFF545454),
                                      fontWeight: FontWeight.w500,
                                      fontSize: width/125,
                                    ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide(color: Colors.grey.shade400),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide(color: Colors.grey.shade400),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: const BorderSide(color: Colors.blue),
                                      ),
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                // Enquiry Date Picker
                                // GestureDetector(
                                //   onTap: () async {
                                //     await carePro.selectCusFromDate(context);
                                //     // setState(() {
                                //     //   enquiryDate = carePro.fromDate;
                                //     // });
                                //   },
                                //   child: Container(
                                //     height: 40,
                                //
                                //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                //     decoration: BoxDecoration(
                                //       border: Border.all(color: Colors.grey.shade400),
                                //       borderRadius: BorderRadius.circular(30),
                                //     ),
                                //     child: Row(
                                //       children: [
                                //         const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                                //         const SizedBox(width: 5),
                                //         Text(
                                //           carePro.fromDate != null
                                //               ? "${carePro.fromDate!.day}/${carePro.fromDate!.month}/${carePro.fromDate!.year}"
                                //               : "Enquiry Date",
                                //           style: TextStyle(
                                //             fontSize: 14,
                                //             color: carePro.fromDate != null ? Colors.black : Colors.grey,
                                //           ),
                                //         ),
                                //       ],
                                //     ),
                                //   ),
                                // ),
                                // const SizedBox(width: 10),
                                // // Follow-Up Date Picker
                                // GestureDetector(
                                //   onTap: () async {
                                //     await carePro.selectCusToDate(context);
                                //     // setState(() {
                                //     //   followUpDate = carePro.toDate;
                                //     // });
                                //   },
                                //   child: Container(
                                //     height: 40,
                                //     width: 142,
                                //
                                //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                //     decoration: BoxDecoration(
                                //       border: Border.all(color: Colors.grey.shade400),
                                //       borderRadius: BorderRadius.circular(30),
                                //     ),
                                //     child: Row(
                                //       children: [
                                //          Icon(Icons.calendar_today, size: 16, color: Colors.grey.shade400),
                                //         const SizedBox(width: 5),
                                //         Text(
                                //           carePro.toDate != null
                                //               ? "${ carePro.toDate!.day}/${ carePro.toDate!.month}/${ carePro.toDate!.year}"
                                //               : "Follow Up Date",
                                //           style: TextStyle(
                                //             fontSize: 14,
                                //             color:  carePro.toDate != null ? Colors.black : Colors.grey,
                                //           ),
                                //         ),
                                //       ],
                                //     ),
                                //   ),
                                // ),
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text(" Date  "),
                                        content: SizedBox(
                                          height: 300,
                                          width: 300,
                                          child: SfDateRangePicker(
                                            selectionMode: DateRangePickerSelectionMode.range,
                                            onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                              if (args.value is PickerDateRange) {
                                                carePro.setActivityAllDate(args);
                                              }
                                            },
                                            initialSelectedRange: PickerDateRange(carePro.fromDate, carePro.toDate),
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              carePro.setActivityAllDateClear();
                                              finish(context);
                                            },
                                            child: const Text("Clear"),
                                          ),
                                          TextButton(
                                            onPressed: () => Navigator.pop(context),
                                            child: const Text("OK"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 40,
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey.shade400,width: 1),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.calendar_month, size: 16, color: Colors.black),
                                        const SizedBox(width: 5),
                                        Text(
                                          carePro.fromDate != null && carePro.toDate != null
                                              ? "${carePro.fromDate!.day}/${carePro.fromDate!.month}/${carePro.fromDate!.year} - ${carePro.toDate!.day}/${carePro.toDate!.month}/${carePro.toDate!.year}"
                                              : " Date ",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: carePro.fromDate != null && carePro.toDate != null ? Colors.black : const Color(0xFF545454),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                // Region Dropdown
                                Container(
                                  width: 142,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Colors.grey.shade400,width: 1),
                                    // boxShadow: [
                                    //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                    //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                    // ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Center(
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton2<dynamic>(
                                          iconStyleData: IconStyleData(
                                            icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black, size: 16),
                                          ),
                                          isExpanded: true,
                                          items: carePro.dateRanges.map((item) {
                                            return DropdownMenuItem(
                                              value: item,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
                                                  const Divider(color: clF2F2F2, thickness: 1),
                                                ],
                                              ),
                                            );
                                          }).toList(),
                                          value: carePro.selectedWeek,
                                          onChanged: (value) {
                                            carePro.selectCusWeekDate(value);
                                            carePro.weekClear();
                                          },
                                          buttonStyleData: ButtonStyleData(width: width / 8),
                                          dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                                          menuItemStyleData: MenuItemStyleData(height: height / 12),
                                          selectedItemBuilder: (BuildContext context) {
                                            return carePro.dateRanges.map((item) {
                                              return Container(
                                                alignment: Alignment.centerLeft,
                                                child: Text(
                                                  item,
                                                  style: GoogleFonts.poppins(
                                                    color: carePro.selectedWeek == "Select Week" ? const Color(0xFF545454) : Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 125,
                                                  ),
                                                ),
                                              );
                                            }).toList();
                                          },
                                          onMenuStateChange: (isOpen) {
                                            if (!isOpen) {}
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                                Container(
                                  width: width / 9.3,
                                  height:40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Colors.grey.shade400,width: 1),
                                    // boxShadow: [
                                    //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                    //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                    // ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Center(
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton2<dynamic>(
                                          iconStyleData: IconStyleData(
                                            icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black, size: 16),
                                          ),
                                          isExpanded: true,
                                          items: [
                                            "Select Month",
                                            "January",
                                            "February",
                                            "March",
                                            "April",
                                            "May",
                                            "June",
                                            "July",
                                            "August",
                                            "September",
                                            "October",
                                            "November",
                                            "December"
                                          ].map((item) {
                                            return DropdownMenuItem(
                                              value: item,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(item, style: TextStyle(fontSize: width / 125,
                                                      color:  Colors.black
                                                  )),
                                                  const Divider(color: clF2F2F2, thickness: 1),
                                                ],
                                              ),
                                            );
                                          }).toList(),
                                          value: carePro.selectedActivityMonth,
                                          style: GoogleFonts.poppins(
                                            color: carePro.selectedActivityMonth =="Select Month" ? const Color(0xFF545454):Colors.black
                                          ),
                                          onChanged: (value) {
                                            carePro.selectMonth(value);
                                            carePro.monthClear();
                                          },
                                          buttonStyleData: ButtonStyleData(height: height / 5, width: width / 8),
                                          dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                                          menuItemStyleData: const MenuItemStyleData(),
                                          selectedItemBuilder: (BuildContext context) {
                                            return [
                                              "Select Month",
                                              "January",
                                              "February",
                                              "March",
                                              "April",
                                              "May",
                                              "June",
                                              "July",
                                              "August",
                                              "September",
                                              "October",
                                              "November",
                                              "December"
                                            ].map((item) {
                                              return Container(
                                                height: height / 18,
                                                alignment: Alignment.centerLeft,
                                                child: Text(
                                                  item,
                                                  style: GoogleFonts.poppins(
                                                    color: carePro.selectedActivityMonth == "Select Month" ? const Color(0xFF545454) : Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 125,
                                                  ),
                                                ),
                                              );
                                            }).toList();
                                          },
                                          onMenuStateChange: (isOpen) {
                                            if (!isOpen) {}
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                // Status Dropdown (Placeholder - Add actual status list if available)
                                // Consumer<CustomerCareWebMainProvider>(
                                //   builder: (context, provider, child) {
                                //     return Container(
                                //       padding: const EdgeInsets.symmetric(horizontal: 10),
                                //       decoration: BoxDecoration(
                                //         color: Colors.white,
                                //         borderRadius: BorderRadius.circular(8),
                                //         border: Border.all(color: Colors.grey.shade300),
                                //       ),
                                //       child: DropdownButtonHideUnderline(
                                //         child: DropdownButton2<String>(
                                //           value: null, // Replace with provider.selectedStatus.value if available
                                //           hint: const Text("Status", style: TextStyle(fontSize: 14, color: Colors.grey)),
                                //           underline: const SizedBox(),
                                //           iconStyleData: const IconStyleData(icon: Icon(Icons.arrow_drop_down, color: Colors.grey)),
                                //           items: const [], // Replace with actual status list
                                //           onChanged: (String? newValue) {},
                                //         ),
                                //       ),
                                //     );
                                //   },
                                // ),
                                // const SizedBox(width: 10),
                                // Search Button
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [

                                        // sizedBoxWT5,
                                        buildDropdownField(
                                          'Select region',
                                          carePro.activityRegionList.map((e) => e.regionName).toList(),
                                          carePro.selectedActivityRegion,
                                              (value) {
                                            carePro.selectedActivityRegionn = value;
                                            WidgetsBinding.instance.addPostFrameCallback((_) {
                                              carePro.fetchRoutesByRegion(value!);
                                            });
                                            print("Selected status: $value");
                                          },
                                          width / 9.3,
                                          height / 17,
                                          width / 125,
                                          16,
                                        ),
                                        sizedBoxWT5,
                                        buildDropdownField(
                                          ' Route',
                                          carePro.routeList,
                                          carePro.selectedActivityRoute,
                                              (value) {
                                            carePro.selectedActivityRoutee = value;


                                          },
                                          100,
                                          height / 17,
                                          width / 125,
                                          16,
                                        ),

                                        const SizedBox(width: 10),

                                        carePro. tabOptions[ carePro. selectedTabIndex]['label']=="Phone Orders"?
                                        buildProductDropdownField(
                                          'Products',
                                          carePro.allProductNames, // List of categories
                                          carePro.selectedProductName, // ValueNotifier for selected category
                                              (value) {
                                            carePro.selectedProductName.value = value; // Update selected category
                                          },
                                          110, // Width
                                          40, // Height
                                          width / 125, // Font size
                                          16, // Icon size
                                        ):const SizedBox(),

                                        carePro.tabOptions[ carePro. selectedTabIndex]['label']=="Tickets Raised"?
                                        // Call the widget
                                        buildComplaintTypeDropdownField(
                                          'Complaint',
                                          carePro.complaintTypes, // List of ComplaintType objects
                                          carePro.selectedComplaintType, // ValueNotifier for selected complaint type
                                              (value) {
                                            carePro.selectedComplaintType.value = value; // Update selected complaint type
                                          },
                                          110, // Width
                                          40, // Height
                                          width / 125,
                                          16, // Icon size
                                        ):SizedBox(),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        sizedBoxWT10,
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            elevation: 0,
                                            padding: EdgeInsets.zero,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                          ),
                                          onPressed: () {
                                            carePro.fetchInitalActivitySearch(carePro.tabOptions[ carePro. selectedTabIndex]['tab']);
                                          },
                                          child: Container(
                                            width: 80,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: carePro.isActivityFilterActive?blue3F9D:Colors.grey,
                                              borderRadius: BorderRadius.circular(28),
                                              // boxShadow: [
                                              //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                              //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                              // ],
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                // const Icon(Icons.search, color: whiteFFFF,size: 15, ),
                                                // sizedBoxWT5,
                                                Text_Widget(text: "Apply", fontSize: width / 118, fontweight: wt500, color: Colors.white),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            elevation: 0,
                                            padding: EdgeInsets.zero,
                                            // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                            shape: const CircleBorder()
                                          ),
                                          onPressed: () {


                                              searchController.clear();

                                            carePro.resetAndFetchActivities(carePro.tabOptions[ carePro. selectedTabIndex]['tab']);
                                          },
                                          child: Container(
                                            width:50,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: blue3F9D,
                                              // boxShadow: [
                                              //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                              //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                              // ],
                                            ),
                                            child: Icon(Icons.replay, color: whiteFFFF, size: width / 60),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )

                        //
                        // ElevatedButton(
                        //   onPressed: () {
                        //     carePro.fetchInitalActivitySearch(tabOptions[selectedTabIndex]['label'].toString().toUpperCase().replaceAll(" ", "_"));
                        //   },
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: Colors.blue,
                        //     shape: RoundedRectangleBorder(
                        //       borderRadius: BorderRadius.circular(8),
                        //     ),
                        //     padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                        //   ),
                        //   child: const Row(
                        //     children: [
                        //       Icon(Icons.search, color: Colors.white, size: 16),
                        //       SizedBox(width: 5),
                        //       Text(
                        //         "Search",
                        //         style: TextStyle(color: Colors.white, fontSize: 14),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // const SizedBox(width: 10),
                        //
                        //
                        //
                        // // Reset Button
                        // ElevatedButton(
                        //   onPressed: () {
                        //     carePro.resetAndFetchActivities(tabOptions[selectedTabIndex]['label'].toString().toUpperCase());
                        //     setState(() {
                        //       enquiryDate = null;
                        //       followUpDate = null;
                        //       searchController.clear();
                        //     });
                        //   },
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: Colors.blue,
                        //     shape: const CircleBorder(),
                        //     padding: const EdgeInsets.all(10),
                        //   ),
                        //   child: const Icon(
                        //     Icons.replay,
                        //     color: Colors.white,
                        //     size: 16,
                        //   ),
                        // ),

                      ],
                    ),
                  ),



                  // sizedBoxHT26,
                  //
                  // sizedBoxHT26,
                  Expanded(
                    child: IndexedStack(
                      index:  carePro. selectedTabIndex,
                      children: const [
                        TabContent(tabName: "Tickets Raised"),
                        TabContent(tabName: "Phone Orders"),
                        TabContent(tabName: "Location Shifted"),
                        TabContent(tabName: "On vacation"),
                        TabContent(tabName: "Other"),
                        TabContent(tabName: "New Connection"),
                        TabContent(tabName: "Service Request"),
                        TabContent(tabName: "New Customer"),
                        TabContent(tabName: "Existing Customer"),


                      ],
                    ),
                  ),
                ],
              );
            }
          ),
        ),
      ),
    );
  }
}

class TabContent extends StatelessWidget {

  final String tabName;
  const TabContent({required this.tabName});

  @override
  Widget build(BuildContext context) {
print(tabName);
print("tabNametabName");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return tabName == "Tickets Raised"
        ? ActivitesTicketraisedTabScreenForCare()
        : tabName == "Phone Orders"
        ? ActivitiesPhoneordersTabScreenForCare()
        : tabName == "Location Shifted"
        ? ActivitiesLocationshiftedTabScreenForCare()
        : tabName == "On vacation"
        ? ActivitiesOnvacationTabScreenForCare()
        : tabName == "Other"
        ? ActivitiesOtherTabScreenForCare()
        : tabName == "New Connection"
        ? ActivityNewConnectionTabScreenForCare()
        : tabName == "Service Request"
        ? ActivityServicerequestTabScreenForCare()
        : tabName == "New Customer"
        ? ActivitiesNewcustomerTabScreenForCare()
        : tabName == "Existing Customer"
        ? ActivitiesExistingTabScreenForCare()
        : ActivitesTicketraisedTabScreenForCare();
  }
}



class IconDropDown extends StatefulWidget {
  IconDropDown({super.key});

  @override
  State<IconDropDown> createState() => _IconDropDownState();
}

class _IconDropDownState extends State<IconDropDown> {
  @override
  Widget build(BuildContext context) {
    CustomerCareWebMainProvider pro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    return Container(
      height: 40,
      width: 180,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400,width: 1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: pro.selectedTabIndex,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: wt400,
            color: Colors.black,
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black,size: 18,),
          isExpanded: true,
          items: [
            DropdownMenuItem<int>(
              value: -1,
              enabled: false,
              child: SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Call Type',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {back(context);
                      },
                        child: const Icon(Icons.close, size: 16, color: Colors.black)),
                  ],
                ),
              ),
            ),
            ...pro.tabOptions.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> option = entry.value;
              return DropdownMenuItem<int>(
                value: index,
                child: Row(
                  children: [
                    Image.asset(
                      option['Image'], // Correct key
                      width: 14,
                      height: 14,color: Colors.black,

                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 8,),

                    Text(

                      option['label'],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),          ],
          onChanged: (int? newIndex) {
            if (newIndex != null && newIndex != -1) {
              setState(() {
                pro.selectedTabIndex = newIndex;
                // Execute action if needed:
                pro.tabOptions[newIndex]['action'](pro);
              });
            }
          },
        ),
      ),
    );
  }
}


