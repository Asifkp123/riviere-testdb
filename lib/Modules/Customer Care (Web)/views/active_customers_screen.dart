import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/paginations/active_customer_pagination.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import '../Controllers/pendingTasksProvider.dart';
import '../Widgets/appbarWidget/navigation_row_widget.dart';

class ActiveCustomersScreen extends StatefulWidget {
  const ActiveCustomersScreen({super.key});

  @override
  State<ActiveCustomersScreen> createState() => _ActiveCustomersScreenState();
}

class _ActiveCustomersScreenState extends State<ActiveCustomersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      provider.refreshCustomers();
      provider.hasCustomerFilterApplied = false;
      if (provider.regionModelList.isEmpty) {
        provider.getRegionsForAdmin();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CustomerCareWebMainProvider>(context);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // sizedBoxHT16,
              Container(
                height: height / 10,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Row(
                    children: [
                      InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 15,
                          )),
                      const SizedBox(width: 10),
                      const Text_Widget(
                        text: "Customers",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                      const SizedBox(width: 100.0),
                      Expanded(
                        child: const NavigationRowWidget(
                          backgroundColor: Colors.transparent,
                          selectedItemColor: Colors.white,
                          unselectedItemColor: Colors.white70,
                          textColor: Colors.white,
                          brandName: "Rivière",
                          selectedPage: "Customers",
                          padding: EdgeInsets.symmetric(
                              horizontal: 30, vertical: 15),
                          brandSpacing: 50,
                          from: "Table",
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT15,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: SizedBox(
                  // width: width/1.25,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Tooltip(
                          message: 'Search by name, phone number, code, or ID',
                          child: Container(
                            height: 40,
                            width: width / 5,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26.0),
                              border: Border.all(color: grey9B9B),

                              color: whiteFFFF,
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.black.withOpacity(0.1),
                              //     blurRadius: 10,
                              //     spreadRadius: 2,
                              //     offset: Offset(0, 1),
                              //   ),
                              // ],
                            ),
                            // alignment: Alignment.center,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: width / 6,
                                  child: TextField(
                                    controller: provider.searchCustomerCtrl,
                                    onSubmitted: (value) {
                                      provider.fetchInitialCustomersReport(
                                          queryText: provider.searchCustomerCtrl.text,
                                          toDate: provider.selectedToDate,
                                          fromDate: provider.selectedFromDate,
                                          regionQuery: provider.selectedCustomerRegion,
                                          routeNumber: provider.selectedCustomerRoute,
                                          statusQuery: provider
                                              .selectedStatusForFilterActiveCustomer);
                                    },
                                    // onChanged: (value) {
                                    //   provider.setSearchQuery(value);
                                    // },
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 27, vertical: 12),
                                      // suffix: InkWell(
                                      //   onTap: (){
                                      //
                                      //     provider.fetchInitialCustomers();
                                      //   },
                                      //   child: Container(
                                      //     margin: EdgeInsets.only(top: 10),
                                      //     width: 35,
                                      //     height: 35,
                                      //     // padding: EdgeInsets.all(5),
                                      //     decoration: BoxDecoration(
                                      //       shape: BoxShape.circle,
                                      //       color: blue3F9D,
                                      //     ),
                                      //     alignment: Alignment.center,
                                      //     child: const Icon(
                                      //       Icons.search,
                                      //       color: Colors.white,
                                      //     ),
                                      //   ),
                                      // ),
                                      hintText: 'Search by name, phone number, code, or ID',
                                      hintStyle: const TextStyle(
                                          color: grey9B9B,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            const BorderSide(color: Colors.white),
                                        borderRadius: BorderRadius.circular(26.0),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide:
                                            const BorderSide(color: Colors.white),
                                        borderRadius: BorderRadius.circular(26.0),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide:
                                            const BorderSide(color: Colors.white),
                                        borderRadius: BorderRadius.circular(26.0),
                                      ),
                                    ),
                                  ),
                                ),

                                ///commented on 28/10/2025
                                // InkWell(
                                //   onTap: (){
                                //     if(provider.searchCustomerCtrl.text.isNotEmpty) {
                                //       provider.setSearchQuery(provider.searchCustomerCtrl.text);
                                //       provider.fetchInitialCustomers();
                                //     }
                                //   },
                                //   child: Container(
                                //     // margin: EdgeInsets.only(top: 10),
                                //     width: 35,
                                //     height: 35,
                                //     // padding: EdgeInsets.all(5),
                                //     decoration: const BoxDecoration(
                                //       shape: BoxShape.circle,
                                //       color: blue3F9D,
                                //     ),
                                //     alignment: Alignment.center,
                                //     child: const Icon(
                                //       Icons.search,
                                //       color: Colors.white,
                                //     ),
                                //   ),
                                // )
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                bool isManual = false;

                                final startController = TextEditingController(
                                  text: provider.selectedFromDate != null
                                      ? "${provider.selectedFromDate!.day.toString().padLeft(2, '0')}/${provider.selectedFromDate!.month.toString().padLeft(2, '0')}/${provider.selectedFromDate!.year}"
                                      : "",
                                );
                                final endController = TextEditingController(
                                  text: provider.selectedToDate != null
                                      ? "${provider.selectedToDate!.day.toString().padLeft(2, '0')}/${provider.selectedToDate!.month.toString().padLeft(2, '0')}/${provider.selectedToDate!.year}"
                                      : "",
                                );

                                return StatefulBuilder(
                                  builder: (context, setState) {
                                    return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      title: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            isManual
                                                ? "Enter Dates"
                                                : "Select Date Range",
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          IconButton(
                                            icon: Icon(
                                              isManual
                                                  ? Icons.calendar_today
                                                  : Icons.edit,
                                              color: Colors.blue,
                                            ),
                                            onPressed: () => setState(
                                                () => isManual = !isManual),
                                          ),
                                        ],
                                      ),
                                      content: SizedBox(
                                        height: 300,
                                        width: 300,
                                        child: isManual
                                            ? Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const SizedBox(height: 20),
                                                  TextField(
                                                    controller: startController,
                                                    keyboardType:
                                                        TextInputType.datetime,
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .digitsOnly, // Only allow numbers
                                                      LengthLimitingTextInputFormatter(
                                                          10), // Max DD/MM/YYYY = 10 chars
                                                      DateInputFormatter(), // Auto-insert slashes
                                                    ],
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          "From Date (DD/MM/YYYY)",
                                                      hintText: "DD/MM/YYYY",
                                                      border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                12),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 20),
                                                  TextField(
                                                    controller: endController,
                                                    keyboardType:
                                                        TextInputType.datetime,
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .digitsOnly,
                                                      LengthLimitingTextInputFormatter(
                                                          10),
                                                      DateInputFormatter(),
                                                    ],
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          "To Date (DD/MM/YYYY)",
                                                      hintText: "DD/MM/YYYY",
                                                      border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                12),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : SfDateRangePicker(
                                                selectionMode:
                                                    DateRangePickerSelectionMode
                                                        .range,
                                                onSelectionChanged:
                                                    (DateRangePickerSelectionChangedArgs
                                                        args) {
                                                  if (args.value
                                                      is PickerDateRange) {
                                                    provider
                                                        .setActiveCusJoinedAllDate(
                                                            args);
                                                  }
                                                },
                                                initialSelectedRange:
                                                    PickerDateRange(
                                                  provider.selectedFromDate,
                                                  provider.selectedToDate,
                                                ),
                                                maxDate: DateTime.now(),
                                              ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            provider
                                                .setActiveCusJoinedAllDateClear();
                                            Navigator.pop(context);
                                          },
                                          child: const Text(
                                            "Clear",
                                            style: TextStyle(color: Colors.grey),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            if (isManual) {
                                              try {
                                                List<String> d1 = startController
                                                    .text
                                                    .split('/');
                                                List<String> d2 =
                                                    endController.text.split('/');

                                                DateTime start = DateTime(
                                                  int.parse(d1[2]),
                                                  int.parse(d1[1]),
                                                  int.parse(d1[0]),
                                                );
                                                DateTime end = DateTime(
                                                  int.parse(d2[2]),
                                                  int.parse(d2[1]),
                                                  int.parse(d2[0]),
                                                );

                                                provider
                                                    .setActiveCusJoinedAllDate(
                                                  DateRangePickerSelectionChangedArgs(
                                                    PickerDateRange(start, end),
                                                  ),
                                                );
                                              } catch (e) {
                                                debugPrint(
                                                    "Invalid date format entered");
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        "Invalid date format! Use DD/MM/YYYY"),
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return; // Dialog close aakathe irikkanam
                                              }
                                            }
                                            Navigator.pop(context);
                                          },
                                          child: const Text(
                                            "OK",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                border: Border.all(color: grey),
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(30)),
                            height: 40,
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today,
                                    size: 16, color: Colors.grey),
                                const SizedBox(width: 5),
                                Text(
                                  provider.selectedFromDate != null &&
                                          provider.selectedToDate != null
                                      ? "${provider.selectedFromDate!.day}/${provider.selectedFromDate!.month}/${provider.selectedFromDate!.year} - ${provider.selectedToDate!.day}/${provider.selectedToDate!.month}/${provider.selectedToDate!.year}"
                                      : "Select Date Range",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: provider.selectedFromDate != null &&
                                            provider.selectedToDate != null
                                        ? Colors.black
                                        : grey9B9B,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                border: Border.all(color: grey),
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(30)),
                            height: 40,
                            child: Consumer<CustomerCareWebMainProvider>(
                              builder: (context, categoryProvider, child) {
                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedCustomerRegion.isNotEmpty
                                        ? categoryProvider.selectedCustomerRegion
                                        : null,
                                    hint: const Text("Select Region"),
                                    style: TextStyle(
                                        color: categoryProvider
                                                .selectedCustomerRegion.isNotEmpty
                                            ? Colors.black
                                            : grey9B9B,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400),
                                    items: categoryProvider.regionModelList
                                        .map((region) {
                                      return DropdownMenuItem<String>(
                                        value: region.regionName,
                                        child: Text(region.regionName,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black)),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      categoryProvider.updateCustomerRegion(
                                        value!,
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down_outlined,
                                      color: grey4F4F,
                                      size: 18,
                                    ),
                                  ),
                                );
                              },
                            )),
                        const SizedBox(width: 10.0),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                              border: Border.all(color: grey),
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(30)),
                          height: 40,
                          width: 160,
                          child: Consumer<CustomerCareWebMainProvider>(
                            builder: (context, categoryProvider, child) {
                              List<String> filteredRoutes =
                                  categoryProvider.routesForCustomerCareRegion;

                              return DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: categoryProvider
                                          .selectedCustomerRoute.isNotEmpty
                                      ? categoryProvider.selectedCustomerRoute
                                      : null,
                                  hint: Text(
                                    categoryProvider.isLoadingRoutesCC
                                        ? "Loading..."
                                        : "Select Route",
                                  ),
                                  style: TextStyle(
                                      color: categoryProvider
                                              .selectedCustomerRoute.isNotEmpty
                                          ? Colors.black
                                          : grey9B9B,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400),
                                  items: filteredRoutes.map((route) {
                                    return DropdownMenuItem<String>(
                                      value: route,
                                      child: Text(route,
                                          style: const TextStyle(
                                              fontSize: 16, color: Colors.black)),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    if (value != null) {
                                      categoryProvider.updateCustomerRoute(value);
                                    }
                                  },
                                  icon: const Icon(
                                    Icons.keyboard_arrow_down_outlined,
                                    color: grey4F4F,
                                    size: 18,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        SizedBox(
                          height: 40,
                          width: 160,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                border: Border.all(color: grey),
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(30)),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: provider
                                    .selectedStatusForFilterActiveCustomer,
                                hint: const Text(
                                  "Select Status",
                                  style: TextStyle(
                                      color: grey9B9B,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400),
                                ),
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                                items: [
                                  'Selected Status',
                                  'ACTIVE',
                                  'VACATION',
                                  'INACTIVE',
                                  'CANCELLED',
                                ].map((status) {
                                  return DropdownMenuItem<String>(
                                    value: status,
                                    child: Text(status),
                                  );
                                }).toList(),
                                selectedItemBuilder: (BuildContext context) {
                                  return [
                                    'Selected Status',
                                    'ACTIVE',
                                    'VACATION',
                                    'INACTIVE',
                                    'CANCELLED',
                                  ].map((item) {
                                    return Container(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        item,
                                        style: TextStyle(
                                            color:
                                                provider.selectedStatusForFilterActiveCustomer !=
                                                        null
                                                    ? Colors.black
                                                    : grey9B9B,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    );
                                  }).toList();
                                },
                                onChanged: (value) {
                                  if (value != null) {
                                    provider.setSelectedStatus(value);
                                  }
                                },
                                icon: const Icon(
                                  Icons.keyboard_arrow_down_outlined,
                                  color: grey4F4F,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        InkWell(
                          onTap: () {
                            provider.fetchInitialCustomersReport(
                                queryText: provider.searchCustomerCtrl.text,
                                toDate: provider.selectedToDate,
                                fromDate: provider.selectedFromDate,
                                regionQuery: provider.selectedCustomerRegion,
                                routeNumber: provider.selectedCustomerRoute,
                                statusQuery: provider
                                    .selectedStatusForFilterActiveCustomer);
                          }, //extraProvider.searchAgreements(),
                          child: Container(
                            height: 40,
                            width: 150,
                            // padding: EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                                color: provider.isActiveCustomerFilterBool
                                    ? blue3F9D
                                    : clr818181,
                                borderRadius: BorderRadius.circular(27)),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                sizedBoxWT5,
                                const Text_Widget(
                                  text: 'Apply',
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: whiteF4F4,
                                )
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        InkWell(
                          onTap: () {
                            provider.resetFilters();
                            provider.clearDateFilters();
                            provider.resetActiveCusFilter();
                            provider.refreshCustomers();
                            provider.hasCustomerFilterApplied = false;
                          },
                          child: Container(
                            width: 40,
                            // padding: EdgeInsets.all(10),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: blue3F9D,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.replay,
                              size: 25,
                              color: whiteFFFF,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              sizedBoxHT8,
              // Row(
              //   children: [
              //     Expanded(
              //       flex: 14,
              //       child: Row(
              //         children: [
              //           Expanded(
              //             flex: 3,
              //             child: Container(
              //               decoration: BoxDecoration(
              //                 borderRadius: BorderRadius.circular(26.0),
              //                 color: whiteFFFF,
              //                 boxShadow: [
              //                   BoxShadow(
              //                     color: Colors.black.withOpacity(0.1),
              //                     blurRadius: 10,
              //                     spreadRadius: 2,
              //                     offset: Offset(0, 1),
              //                   ),
              //                 ],
              //               ),
              //               child: TextField(
              //                 onChanged: (value) {
              //                   provider.searchCustomer(value);
              //                 },
              //                 decoration: InputDecoration(
              //                   contentPadding: EdgeInsets.symmetric(
              //                       horizontal: 27, vertical: 12),
              //                   prefixIcon: const Icon(
              //                     Icons.search,
              //                     color: grey9B9B,
              //                   ),
              //                   hintText: 'Search by Name and ID',
              //                   hintStyle: TextStyle(
              //                       color: grey9B9B,
              //                       fontSize: 15,
              //                       fontWeight: FontWeight.w400),
              //                   focusedBorder: OutlineInputBorder(
              //                     borderSide: BorderSide(color: grey9B9B),
              //                     borderRadius: BorderRadius.circular(26.0),
              //                   ),
              //                   enabledBorder: OutlineInputBorder(
              //                     borderSide: BorderSide(color: grey9B9B),
              //                     borderRadius: BorderRadius.circular(26.0),
              //                   ),
              //                   border: OutlineInputBorder(
              //                     borderSide: BorderSide(color: grey9B9B),
              //                     borderRadius: BorderRadius.circular(26.0),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //           ),
              //           const SizedBox(width: 16.0),
              //           Expanded(
              //             flex: 6,
              //             child: SingleChildScrollView(
              //               scrollDirection: Axis.horizontal,
              //               child: Row(
              //                 children: [
              //                   InkWell(
              //                     onTap: () {
              //                       CustomerCareWebMainProvider homeProvider =
              //                           Provider.of<CustomerCareWebMainProvider>(
              //                               context,
              //                               listen: false);
              //                       homeProvider.selectFromDate(context);
              //                     },
              //                     child: Container(
              //                       width: 160,
              //                       padding:
              //                           const EdgeInsets.symmetric(vertical: 12),
              //                       decoration: BoxDecoration(
              //                         borderRadius: BorderRadius.circular(30),
              //                         color: Colors.white,
              //                         border: Border.all(color: Colors.grey),
              //                       ),
              //                       child: Row(
              //                         mainAxisAlignment: MainAxisAlignment.center,
              //                         children: [
              //                           Icon(
              //                             Icons.calendar_month,
              //                             color: grey5454,
              //                             size: 24,
              //                           ),
              //                           SizedBox(width: 5),
              //                           Text(
              //                             provider.formattedSelectedFromDate,
              //                             style: TextStyle(
              //                               fontSize: 15,
              //                             ),
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                   SizedBox(width: 16.0),
              //                   InkWell(
              //                     onTap: () {
              //                       provider.selectToDate(context);
              //                     },
              //                     child: Container(
              //                       width: 160,
              //                       padding:
              //                           const EdgeInsets.symmetric(vertical: 12),
              //                       decoration: BoxDecoration(
              //                         borderRadius: BorderRadius.circular(30),
              //                         color: Colors.white,
              //                         border: Border.all(color: Colors.grey),
              //                       ),
              //                       child: Row(
              //                         mainAxisAlignment: MainAxisAlignment.center,
              //                         children: [
              //                           Icon(
              //                             Icons.calendar_month,
              //                             color: grey5454,
              //                             size: 24,
              //                           ),
              //                           SizedBox(width: 5),
              //                           Text(
              //                             provider.formattedSelectedToDate,
              //                             style: TextStyle(
              //                               fontSize: 15,
              //                             ),
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                   const SizedBox(width: 16.0),
              //                   Container(
              //                       padding: EdgeInsets.symmetric(horizontal: 10),
              //                       decoration: BoxDecoration(
              //                           border: Border.all(color: grey),
              //                           color: whiteFFFF,
              //                           borderRadius: BorderRadius.circular(30)),
              //                       height: 50,
              //                       width: 160,
              //                       child: Consumer<CustomerCareWebMainProvider>(
              //                         builder:
              //                             (context, categoryProvider, child) {
              //                           return DropdownButtonHideUnderline(
              //                             child: DropdownButton<String>(
              //                               value: categoryProvider
              //                                       .selectedCustomerRegion
              //                                       .isNotEmpty
              //                                   ? categoryProvider
              //                                       .selectedCustomerRegion
              //                                   : null,
              //                               hint: Text("Select Region"),
              //                               items: categoryProvider
              //                                   .regionModelList
              //                                   .map((region) {
              //                                 return DropdownMenuItem<String>(
              //                                   value: region.regionName,
              //                                   child: Text(region.regionName,
              //                                       style: TextStyle(
              //                                           fontSize: 16,
              //                                           color: Colors.black)),
              //                                 );
              //                               }).toList(),
              //                               onChanged: (value) {
              //                                 categoryProvider
              //                                     .updateCustomerRegion(
              //                                   value!,
              //                                 );
              //                               },
              //                               icon: Icon(
              //                                   Icons
              //                                       .keyboard_arrow_down_outlined,
              //                                   color: Colors.black),
              //                             ),
              //                           );
              //                         },
              //                       )),
              //                   SizedBox(width: 16.0),
              //                   Container(
              //                     padding: EdgeInsets.symmetric(horizontal: 10),
              //                     decoration: BoxDecoration(
              //                         border: Border.all(color: grey),
              //                         color: whiteFFFF,
              //                         borderRadius: BorderRadius.circular(30)),
              //                     height: 50,
              //                     width: 160,
              //                     child: Consumer<CustomerCareWebMainProvider>(
              //                       builder: (context, categoryProvider, child) {
              //                         categoryProvider.getRoutesByRegion(
              //                             context,
              //                             categoryProvider
              //                                 .selectedCustomerRegion);
              //                         List<String> filteredRoutes =
              //                             categoryProvider.selectedCustomerRegion
              //                                     .isNotEmpty
              //                                 ? categoryProvider
              //                                     .getRoutesByRegion(
              //                                         context,
              //                                         categoryProvider
              //                                             .selectedCustomerRegion)
              //                                 : [];
              //
              //                         return DropdownButtonHideUnderline(
              //                           child: DropdownButton<String>(
              //                             value: categoryProvider
              //                                     .selectedCustomerRoute
              //                                     .isNotEmpty
              //                                 ? categoryProvider
              //                                     .selectedCustomerRoute
              //                                 : null,
              //                             hint: Text("Select Route"),
              //                             items: filteredRoutes.map((route) {
              //                               return DropdownMenuItem<String>(
              //                                 value: route,
              //                                 child: Text(route,
              //                                     style: TextStyle(
              //                                         fontSize: 16,
              //                                         color: Colors.black)),
              //                               );
              //                             }).toList(),
              //                             onChanged: (value) {
              //                               if (value != null) {
              //                                 categoryProvider
              //                                     .updateCustomerRoute(value);
              //                               }
              //                             },
              //                           ),
              //                         );
              //                       },
              //                     ),
              //                   ),
              //                   const SizedBox(width: 16.0),
              //                   SizedBox(
              //                     width: 160,
              //                     child: Container(
              //                       padding: EdgeInsets.symmetric(horizontal: 10),
              //                       decoration: BoxDecoration(
              //                           border: Border.all(color: grey),
              //                           color: whiteFFFF,
              //                           borderRadius: BorderRadius.circular(30)),
              //                       child: DropdownButtonHideUnderline(
              //                         child: DropdownButton<String>(
              //                           value: provider
              //                               .selectedStatusForFilterActiveCustomer,
              //                           hint: Text("Select Status"),
              //                           items: [
              //                             'Selected Status',
              //                             'ACTIVE',
              //                             'ON VACATION',
              //                             'NOT ACTIVE',
              //                           ].map((status) {
              //                             return DropdownMenuItem<String>(
              //                               value: status,
              //                               child: Text(status),
              //                             );
              //                           }).toList(),
              //                           onChanged: (value) {
              //                             if (value != null) {
              //                               provider.setSelectedStatus(value);
              //                             }
              //                           },
              //                         ),
              //                       ),
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //     SizedBox(width: 16.0),
              //     Row(
              //       children: [
              //         InkWell(
              //           onTap: () {}, //extraProvider.searchAgreements(),
              //           child: Container(
              //             width: 160,
              //             padding: EdgeInsets.symmetric(vertical: 12),
              //             decoration: BoxDecoration(
              //                 color: blue3F9D,
              //                 borderRadius: BorderRadius.circular(27)),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children: [
              //                 Icon(
              //                   Icons.search,
              //                   color: whiteFFFF,
              //                 ),
              //                 sizedBoxWT5,
              //                 Text_Widget(
              //                   text: 'Search',
              //                   fontSize: 15,
              //                   fontweight: FontWeight.w500,
              //                   color: whiteF4F4,
              //                 )
              //               ],
              //             ),
              //           ),
              //         ),
              //         const SizedBox(width: 16.0),
              //         InkWell(
              //           onTap: () {
              //             provider.resetFilters();
              //             provider.clearDateFilters();
              //           },
              //           child: Container(
              //             width: 50,
              //             padding: EdgeInsets.all(10),
              //             decoration: BoxDecoration(
              //               shape: BoxShape.circle,
              //               color: blue3F9D,
              //             ),
              //             child: Icon(
              //               Icons.replay,
              //               size: 30,
              //               color: whiteFFFF,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),
              // sizedBoxHT20,
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context, categoryProvider, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      buildCountBox(
                        height: height,
                        width: width,
                        title: "Total Customers",
                        value: categoryProvider.customersDocCount.toString(),
                        backgroundColor: blueF3FF,
                        textColor: blue3F9D,
                      ),
                      sizedBoxWT5,
                      buildCountBox(
                        height: height,
                        width: width,
                        title: "Active",
                        value: categoryProvider.customerCounts['ACTIVE']
                                ?.toString() ??
                            '0',
                        backgroundColor: blueF3FF,
                        textColor: blue3F9D,
                      ),
                      sizedBoxWT5,
                      buildCountBox(
                        height: height,
                        width: width,
                        title: "On Vacation",
                        value: categoryProvider.customerCounts['VACATION']
                                ?.toString() ??
                            '0',
                        backgroundColor: blueF3FF,
                        textColor: blue3F9D,
                      ),
                      sizedBoxWT5,
                      buildCountBox(
                        height: height,
                        width: width,
                        title: "Inactive",
                        value: categoryProvider.customerCounts['INACTIVE']
                                ?.toString() ??
                            '0',
                        backgroundColor: blueF3FF,
                        textColor: blue3F9D,
                      ),
                      sizedBoxWT5,
                      buildCountBox(
                        height: height,
                        width: width,
                        title: "Cancel",
                        value: (categoryProvider.customerCounts['CANCEL'] ??
                                categoryProvider.customerCounts['CANCELLED'])
                                ?.toString() ??
                            '0',
                        backgroundColor: blueF3FF,
                        textColor: blue3F9D,
                      ),
                      const Spacer(),
                      Consumer2<PendingTasksProvider,
                          CustomerCareWebMainProvider>(
                          builder:
                              (context, pendingPro, customerPro, child) {
                            return InkWell(
                              onTap: () {
                                print("Downloading...");
                                customerPro.downloadCustomerReportExcelBigQuery(context);
                              },
                              child: Container(
                                height: height / 16.5,
                                width: width / 10,
                                decoration: BoxDecoration(
                                  color: clFFFFFF,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/web/images/excel icon.png",
                                      scale: 4.5,
                                      color: const Color(0xff238D3E),
                                    ),
                                    sizedBoxWT5,
                                    Text_Widget(
                                      text: "Download",
                                      fontSize: width / 108,
                                      fontweight: wt500,
                                      color: const Color(0xff238D3E),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                    ],
                  ),
                );
              }),
              sizedBoxHT8,
              Flexible(
                fit: FlexFit.tight,
                child: provider.isLoadingCustomers
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: blue0DED,
                        ),
                      )
                    : !provider.hasCustomerFilterApplied
                        ? const Center(
                            child: Text(
                              "Apply filters",
                              style: TextStyle(
                                fontSize: 16,
                                color: grey9B9B,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        : provider.filterCustomersReportList.isEmpty
                            ? const Center(child: Text("No customers found"))
                            // : _buildActiveCustomerTable(provider.getFilteredCustomers(provider.customerList), context),
                            : _buildActiveCustomerTable(
                                provider.filterCustomersReportList, context),
              ),
              if (provider.hasCustomerFilterApplied &&
                  provider.filterCustomersReportList.isNotEmpty)
                Align(
                  child: Consumer<CustomerCareWebMainProvider>(
                      builder: (context, va, child) {
                    return Padding(
                        padding: const EdgeInsets.all(16),
                        child: va.isLoadingCustomers
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: blue0DED,
                                  // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                                ),
                              )
                            : const PaginationCustomerCareWidget());
                  }),
                ),
              // Container(
              //   padding: EdgeInsets.symmetric(vertical: 8.0),
              //   color: Colors.blueGrey[50],
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       IconButton(
              //         onPressed: provider.currentPage > 1
              //             ? () => provider.previousPage()
              //             : null,
              //         icon: Icon(Icons.keyboard_arrow_left),
              //       ),
              //       Text(
              //         "Page ${provider.currentPage} / ${provider.totalPages}",
              //         style: TextStyle(fontSize: 16),
              //       ),
              //       IconButton(
              //         onPressed: provider.currentPage < provider.totalPages
              //             ? () => provider.nextPage()
              //             : null,
              //         icon: Icon(Icons.keyboard_arrow_right),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  // Update the Consumer<MainProvider> part in the table:
  Widget _buildActiveCustomerTable(
      List<CustomerReportModel> customers, BuildContext context) {
    final extraProvider = Provider.of<CustomerCareWebMainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final validCustomers = customers.where((c) =>
        c.customerName.trim().isNotEmpty ||
        c.customerCode.trim().isNotEmpty ||
        c.customerId.trim().isNotEmpty ||
        c.customerPhone.trim().isNotEmpty).toList();

    if (validCustomers.isEmpty) {
      return const Center(
        child: Text(
          "No customers found",
          style: TextStyle(fontSize: 14, color: grey9B9B),
        ),
      );
    }

    final headings = [
      "SL.No",
      "Region",
      "Route",
      "Customer Code / ID",
      "Customer Name",
      "Phone Number",
      "Service Day",
      "Location",
      "Building Name",
      "Building Number",
      "Floor",
      "Room",
      "Joined Date",
      "Status",
      "Inactive Date",
    ];

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Table(
                border: const TableBorder.symmetric(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  inside: BorderSide(color: Colors.transparent, width: 1),
                ),
                columnWidths: {
                  for (int i = 0; i < headings.length; i++)
                    i: (i == 3 || i == 4)
                        ? const FixedColumnWidth(200)
                        : (i == 6
                            ? const FixedColumnWidth(280)
                            : (i == 0
                                ? const FixedColumnWidth(80)
                                : const FixedColumnWidth(150))),
                },
                children: [
                  _buildTableRow(headings,
                      isHeading: true, width: width, height: height),
                  ...List.generate(validCustomers.length, (index) {
                    final customer = validCustomers[index];

                    final joinedDateVal = customer.joinedDate?.toLocal();
                    final formattedJoinedDate = joinedDateVal != null
                        ? "${joinedDateVal.day.toString().padLeft(2, '0')}/"
                            "${joinedDateVal.month.toString().padLeft(2, '0')}/"
                            "${joinedDateVal.year}"
                        : "";

                    final inactiveDateVal = customer.inactiveDate?.toLocal();
                    final formattedInactiveDate = inactiveDateVal != null
                        ? "${inactiveDateVal.day.toString().padLeft(2, '0')}/"
                            "${inactiveDateVal.month.toString().padLeft(2, '0')}/"
                            "${inactiveDateVal.year}"
                        : "";

                    final List<String> rowData = [
                      customer.serialNo != null
                          ? customer.serialNo.toString()
                          : "${index + 1}",
                      customer.region,
                      customer.route,
                      customer.customerCode.isNotEmpty
                          ? customer.customerCode
                          : customer.customerId,
                      customer.customerName,
                      customer.customerPhone,
                      _formatShortDays(customer.serviceDay),
                      customer.location,
                      customer.buildingName,
                      customer.buildingNumber,
                      customer.floor,
                      customer.roomNumber,
                      formattedJoinedDate,
                      customer.customerStatus,
                      formattedInactiveDate,
                    ];

                    return _buildTableRow(rowData,
                        isHeading: false,
                        isOddRow: index % 2 == 1,
                        customer: customer,
                        width: width,
                        height: height);
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildCountBox({
    required double height,
    required double width,
    required String title,
    required String value,
    Color backgroundColor = const Color(0xFFF3F9FF), // blueF3FF
    Color textColor = const Color(0xFF3F9DFF), // blue3F9D
  }) {
    return Container(
      height: height / 15,
      width: width / 6.8,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text_Widget(
            text: title,
            fontSize: width / 138,
            fontweight: FontWeight.w500,
          ),
          SizedBox(width: width / 120),
          Text_Widget(
            text: value,
            fontSize: width / 98,
            fontweight: FontWeight.w700,
            color: textColor,
          ),
        ],
      ),
    );
  }

  String _formatShortDays(List<dynamic> days) {
    if (days.isEmpty) return "";
    final Map<String, String> dayMap = {
      'MONDAY': 'Mon',
      'TUESDAY': 'Tue',
      'WEDNESDAY': 'Wed',
      'THURSDAY': 'Thu',
      'FRIDAY': 'Fri',
      'SATURDAY': 'Sat',
      'SUNDAY': 'Sun',
    };
    return days.where((d) => d != null && d.toString().trim().isNotEmpty).map((d) {
      final str = d.toString().trim();
      final upper = str.toUpperCase();
      if (dayMap.containsKey(upper)) {
        return dayMap[upper]!;
      }
      if (str.length > 3) {
        return "${str.substring(0, 1).toUpperCase()}${str.substring(1, 3).toLowerCase()}";
      }
      return str;
    }).join(', ');
  }

  TableRow _buildTableRow(List<String> cells,
      {required bool isHeading,
      bool isOddRow = false,
      CustomerReportModel? customer,
      required double width,
      required double height}) {
    List<String> status = ["ACTIVE", 'INACTIVE', "VACATION", "CANCELLED", "CANCEL"];
    return TableRow(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: isHeading
                ? const Radius.circular(10)
                : const Radius.circular(0),
            topRight: isHeading
                ? const Radius.circular(10)
                : const Radius.circular(0)),
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.asMap().entries.map((entry) {
        final colIndex = entry.key;
        final cell = entry.value;
        final upperCell = cell.toUpperCase();
        Widget content = (!isHeading && status.contains(upperCell))
            ? Container(
                alignment: Alignment.center,
                height: height / 15,
                child: Container(
                  width: width / 18,
                  height: height / 26,
                  decoration: BoxDecoration(
                    color: upperCell == "ACTIVE"
                        ? webFC7
                        : upperCell == "VACATION"
                            ? yellowFF00
                            : (upperCell == "CANCELLED" || upperCell == "CANCEL")
                                ? const Color(0xFFFFCDD2)
                                : webBC8,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      cell,
                      textAlign: TextAlign.center,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontWeight: wt500,
                        fontSize: font12,
                        color: (upperCell == "CANCELLED" || upperCell == "CANCEL")
                            ? const Color(0xFFC62828)
                            : black1111,
                      ),
                    ),
                  ),
                ),
              )
            : Container(
                alignment: Alignment.center,
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: Text(
                  cell,
                  textAlign: TextAlign.center,
                  softWrap: isHeading ? false : (colIndex == 6),
                  overflow: (!isHeading && colIndex == 6)
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: black1111,
                  ),
                ),
              );

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }
}

class PaginationCustomerCareWidget extends StatelessWidget {
  const PaginationCustomerCareWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomersReportAtPage(pageIndex,
                queryText: provider.searchCustomerCtrl.text,
                toDate: provider.selectedToDate,
                fromDate: provider.selectedFromDate,
                regionQuery: provider.selectedCustomerRegion,
                routeNumber: provider.selectedCustomerRoute,
                statusQuery: provider.selectedStatusForFilterActiveCustomer);
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
                provider.customersCurrentPageIndex - 1,
                queryText: provider.searchCustomerCtrl.text,
                toDate: provider.selectedToDate,
                fromDate: provider.selectedFromDate,
                regionQuery: provider.selectedCustomerRegion,
                routeNumber: provider.selectedCustomerRoute,
                statusQuery: provider.selectedStatusForFilterActiveCustomer);
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
                provider.customersCurrentPageIndex + 1,
                queryText: provider.searchCustomerCtrl.text,
                toDate: provider.selectedToDate,
                fromDate: provider.selectedFromDate,
                regionQuery: provider.selectedCustomerRegion,
                routeNumber: provider.selectedCustomerRoute,
                statusQuery: provider.selectedStatusForFilterActiveCustomer);
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}
