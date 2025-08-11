import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/myColors.dart' as myColors; // Added in previous step
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pendingTaskCallBackFor_CC.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_cancelled_orderForCustomerCare.dart' hide whiteFFFF, wt500;
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_service_request.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_existing_customer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_new_connection.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_new_customer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_new_phone_order_cancelled_screen.dart' hide wt500, whiteFFFF;
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_new_phone_order_recheduled_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_onvacations.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_other_calls.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_return_prouct.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_widget.dart';
import '../../../Customer Care Manager(web)/views/Pending tasks/AssignedToCallCenter/phoneOrders_For_AssignedTabs.dart';
import '../../../Customer Care Manager(web)/views/Pending tasks/AssignedToCallCenter/ticketsRaised_For_AssignedTabs.dart';

import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';


class PendingTasksHomeForCustomerCare extends StatefulWidget {
  const   PendingTasksHomeForCustomerCare({super.key});

  @override
  State<PendingTasksHomeForCustomerCare> createState() => _PendingTasksHomeForCustomerCareState();
}

class _PendingTasksHomeForCustomerCareState extends State<PendingTasksHomeForCustomerCare> {

  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final dbProvider = Provider.of<PendingTasksProvider>(context, listen: false);
  //     dbProvider.getPendingTasksHeaderCount();
  //   });
  // }

  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;



    final size = MediaQuery.of(context);
    double screenWidth = size.size.width;
    double tabWidth = (screenWidth - 32 - 20) / 3;
    tabWidth = tabWidth.clamp(150.0, 288.0);

    final mProvider = Provider.of<MainProvider>(context);
    final pprovider = Provider.of<PendingTasksProvider>(context);
    final selectedCategory = mProvider.selectedPTCategory;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    return LayoutBuilder(builder: (context, constraints) {
      // Define breakpoints
      final isDesktop = constraints.maxWidth > 1200;
      final isTablet =
          constraints.maxWidth <= 1200 && constraints.maxWidth > 600;
      final isMobile = constraints.maxWidth <= 600;

      final double standardFontSize =
          isDesktop ? 14.0 : (isTablet ? 13.0 : 12.0);
      final double standardIconSize =
          isDesktop ? 18.0 : (isTablet ? 16.0 : 14.0);
      const double standardHeight = 41.0;
      const double standardHeightForHeadLine = 82.0;
      final double standardPadding = isDesktop ? 16.0 : (isTablet ? 12.0 : 8.0);
      const double standardBorderRadius = 30.0;

      return  WillPopScope(
          onWillPop: () async{
        return false;
      },
      child: Scaffold(
        backgroundColor: myColors.whiteF4F4,
        body: Consumer<PendingTasksProvider>(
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
            ].contains(carePro.selectedMonth)) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                carePro.selectMonth("Select Month");
              });
            }


            return Padding(
              padding: EdgeInsets.symmetric(horizontal:standardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // sizedBoxHT10,
                  // Header container
                  Container(
                    height: standardHeightForHeadLine,
                    padding: EdgeInsets.symmetric(
                      horizontal: standardPadding,
                      vertical: standardPadding / 2,
                    ),
                    decoration: BoxDecoration(
                      color: myColors.whiteFFFF,
                      borderRadius: BorderRadius.circular(standardBorderRadius),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: InkWell(
                            onTap: () {
                              back(context);
                            },
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: myColors.grey4F4F,
                              size: standardIconSize,
                            ),
                          ),
                        ),
                        SizedBox(width: standardPadding),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text: "Pending Tasks",
                            fontSize: standardFontSize ,
                            fontweight: FontWeight.w600,
                            color: myColors.black1111,
                          ),
                        ),
                        const SizedBox(width: 10,),

                        SizedBox(
                          width: width/1.2,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                const CallBackIconAlert(),
                                // Consumer<MainProvider>(
                                //   builder: (context, mProvider, child) {
                                //     return Container(
                                //       height: 40,
                                //       padding: const EdgeInsets.symmetric(horizontal: 10),
                                //       decoration: BoxDecoration(
                                //         color: Colors.white,
                                //         borderRadius: BorderRadius.circular(30),
                                //         border: Border.all(color: Colors.grey.shade400),
                                //       ),
                                //       child: DropdownButton<int>(
                                //         value: mProvider.selectedFirstTabIndex,
                                //         underline: const SizedBox(),
                                //         icon: const Icon(Icons.keyboard_arrow_down, color: myColors.cl000000),
                                //         items: mProvider.firstDropDownList.asMap().entries.map((entry) {
                                //           int index = entry.key;
                                //           String label = entry.value;
                                //           return DropdownMenuItem<int>(
                                //             value: index,
                                //             child: Text(
                                //               label,
                                //               style: GoogleFonts.poppins(
                                //                 fontSize: 14,
                                //                 color: Colors.black,
                                //               ),
                                //             ),
                                //           );
                                //         }).toList(),
                                //         onChanged: (int? newIndex) {
                                //           if (newIndex != null) {
                                //             mProvider.selectedFirstTabIndex = newIndex;
                                //             mProvider.setFirstFilter(mProvider.firstDropDownList[newIndex]);
                                //             carePro.callTypeSelection(mProvider.firstDropDownList[newIndex]);
                                //           }
                                //         },
                                //       ),
                                //     );
                                //   },
                                // ),
                                const SizedBox(width: 5,),
                                mProvider.selectedCategoryNotifier.value == "Assigned to Call Center" ?
                                // Container(
                                //   height: 40,
                                //   padding: const EdgeInsets.symmetric(horizontal: 10),
                                //   decoration: BoxDecoration(
                                //     color: Colors.white,
                                //     borderRadius: BorderRadius.circular(30),
                                //     border: Border.all(color: Colors.grey.shade400),
                                //   ),
                                //   child: DropdownButton<int>(
                                //     value: mProvider.selectedTabIndex,
                                //     underline: const SizedBox(),
                                //     icon: Icon(Icons.keyboard_arrow_down, color: myColors.cl000000),
                                //     items: tabOptions.asMap().entries.map((entry) {
                                //       int index = entry.key;
                                //       String label = entry.value['label'];
                                //       return DropdownMenuItem<int>(
                                //         value: index,
                                //         child: Text(
                                //           label,
                                //           style: GoogleFonts.poppins(
                                //             fontSize: 14,
                                //             color: Colors.black,
                                //           ),
                                //         ),
                                //       );
                                //     }).toList(),
                                //     onChanged: (int? newIndex) {
                                //       if (newIndex != null) {
                                //         setState(() {
                                //
                                //           // mProvider.selectedTabIndex = newIndex;
                                //           print("selectedTabIndex");
                                //           tabOptions[newIndex]['label'];
                                //           mProvider.setSecondFilter(tabOptions[newIndex]['label'],newIndex);
                                //
                                //         });
                                //       }
                                //     },
                                //   ),
                                // )
                                IconDropDown()
                                    :const SizedBox(),
                                const SizedBox(width: 10,),
                                Consumer<PendingTasksProvider>(
                                    builder: (context,provider,child) {
                                      return Row(
                                        children: [
                                          mProvider.selectedCategoryNotifier.value == "Cancelled & Rescheduled\n Phone Orders"
                                              ?
                                          buildButtons(context):SizedBox(),
                                          // Consumer<CustomerCareWebMainProvider>(
                                          //   builder: (context, value100, child) {
                                          //     return buildDropdownField(
                                          //         'Type',
                                          //         value100.availableCancelledStatuses,
                                          //         value100.selectedCancelledStatusName,
                                          //             (value) {
                                          //           value100.  setStatusFilter(value);
                                          //           // value100.selectedCancelledStatusName.value = value;
                                          //           // value100.fetchRoutesByRegion(value!);
                                          //           // print("Selected status: $value");
                                          //         },
                                          //         160,
                                          //         40,
                                          //         baseFontSize,
                                          //         20//baseIconSize,
                                          //     );
                                          //   },
                                          // ):SizedBox(),
                                          SizedBox(width: 10,),
                                          Container(
                                            // width: width / 6.99,
                                            width: width / 7.4,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(30),
                                              border: Border.all(color: const Color(0xfff9B9B9B)),                                      // boxShadow: [
                                              //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                              //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                              // ],
                                            ),
                                            child: TextFormField(
                                              controller: provider.pendingSearchController,
                                              decoration: InputDecoration(
                                                prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
                                                hintText: "Search Customer Name, ID",
                                                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                                                filled: true,
                                                fillColor: Colors.white,
                                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),

                                          Consumer<PendingTasksProvider>(
                                              builder: (context,pendPro,child) {
                                                return Row(
                                                  children: [

                                                    GestureDetector(
                                                      onTap: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) => AlertDialog(
                                                            title: const Text(" Date ",style:
                                                            TextStyle(
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 14,

                                                              color: Colors.black,
                                                            )

                                                            ),
                                                            content: SizedBox(
                                                              height: 300,
                                                              width: 300,
                                                              child: SfDateRangePicker(
                                                                selectionMode: DateRangePickerSelectionMode.range,
                                                                onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                                                  if (args.value is PickerDateRange) {
                                                                    pendPro.setActivityAllDate(args);
                                                                  }
                                                                },
                                                                initialSelectedRange: PickerDateRange(pendPro.fromDate, pendPro.toDate),
                                                              ),
                                                            ),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () => Navigator.pop(context),
                                                                child: const Text("OK"),
                                                              ),
                                                              TextButton(
                                                                onPressed: () {
                                                                  pendPro.setActivityAllDateClear();
                                                                },
                                                                child: const Text("Clear"),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                      child: Container(
                                                        height: 40,
                                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                                        decoration: BoxDecoration(
                                                          border: Border.all(color: const Color(0xfff9B9B9B)),
                                                          borderRadius: BorderRadius.circular(30),
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            const Icon(Icons.calendar_month, size: 16, color: Colors.black),
                                                            const SizedBox(width: 5),
                                                            Text(
                                                              pendPro.fromDate != null && pendPro.toDate != null
                                                                  ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
                                                                  : " Date ",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                color: pendPro.fromDate != null && pendPro.toDate != null ? Colors.black : myColors.grey9B9B,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 10),
                                                    Row (
                                                      children: [

                                                        // sizedBoxWT5,
                                                        Consumer<PendingTasksProvider>(
                                                          builder: (context, value100, child) {
                                                            return buildDropdownField(
                                                              'Region',
                                                              value100.regionModelList.map((e) => e.regionName).toList(),
                                                              value100.selectedPendingTaskRegion,
                                                                  (value) {
                                                                value100.selectedPendingTaskRegion.value = value;
                                                                value100.fetchRoutesByRegion(value!);
                                                                // print("Selected status: $value");
                                                              },
                                                              120,
                                                              40,
                                                              baseFontSize,
                                                              20//baseIconSize,
                                                            );
                                                          },
                                                        ),
                                                        // sizedBoxWT5,

                                                        const SizedBox(width: 10),
                                                        Consumer<PendingTasksProvider>(
                                                          builder: (context, value123, child) {
                                                            return buildDropdownField(
                                                              'Route',
                                                              value123.routeList,
                                                              value123.selectedPendingTaskRoute,
                                                                  (value) {
                                                                value123.setSelectedRoute(value); // Use the provider method to update the value
                                                                // print("Selected status: $value");
                                                              },
                                                              120,
                                                              40,
                                                              baseFontSize,
                                                              20//baseIconSize,

                                                            );
                                                          },
                                                        ),


                                                        Consumer2<PendingTasksProvider,CustomerCareWebMainProvider>(
                                                            builder: (context,care2,val4,child) {
                                                              print( mProvider.selectedCategoryNotifier.value);
                                                              print(" mProvider.selectedCategoryNotifier.value");
                                                              return
                                                                mProvider.selectedCategoryNotifier.value == "Assigned to Call Center" &&
                                                                    mProvider.selectedSecondNotifier.value == "Phone Orders" ?
                                                                Row(
                                                                  children: [
                                                                    const SizedBox(width: 10),
                                                                    buildProductDropdownField(
                                                                      'Products',
                                                                      val4.allProductNames, // List of categories
                                                                      val4.selectedProductName, // ValueNotifier for selected category
                                                                          (value) {
                                                                        // val4.selectedProductName.value = value; // Update selected category
                                                                        val4.selectedProductName.value = value; // Update selected category
                                                                      },
                                                                      110, // Width
                                                                      40, // Height
                                                                      baseFontSize, // Font size
                                                                      16, // Icon size
                                                                    ),
                                                                  ],
                                                                ):const SizedBox();
                                                            }
                                                        )

                                                      ],
                                                    ),

                                                  ],
                                                );
                                              }
                                          ),
                                          const SizedBox(width: 10),
                                        ],
                                      );
                                    }
                                ),
                                mProvider.selectedCategoryNotifier.value == "Assigned to Call Center" && mProvider.selectedSecondNotifier.value=="Tickets Raised"?
                                // Call the widget
                                Consumer<CustomerCareWebMainProvider>(
                                    builder: (context,carePro,child) {
                                      return buildComplaintTypeDropdownField(
                                        'Complaint',
                                        carePro.complaintTypes, // List of ComplaintType objects
                                        carePro.selectedComplaintType, // ValueNotifier for selected complaint type
                                            (value) {
                                          carePro.selectedComplaintType.value = value; // Update selected complaint type
                                        },
                                        120, // Width
                                        40, // Height
                                        14,//baseFontSize, // Font size
                                        20//baseIconSize, // Icon size
                                      );
                                    }
                                ):
                                mProvider.selectedCategoryNotifier.value == "Call Back"?
                                // Call the widget
                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, provider, child) {
                                    final selectedValueNotifier = ValueNotifier<String>(
                                      provider.selectedStatusFilter ?? 'Status',
                                    );

                                    return buildDropdownFieldService(
                                      label: 'Status',
                                      items: provider.availableStatuses,
                                      selectedValueNotifier: selectedValueNotifier,
                                      onChanged: (String? value) {
                                        selectedValueNotifier.value = value!;
                                        provider.setStatusFilter(value == 'Status' ? null : value);
                                      },
                                      width: 200,
                                      height: 40,
                                      fontSize: 14,
                                      iconSize: 20,
                                    );
                                  },
                                ):




                              const SizedBox(),






                                const SizedBox(width: 10,),

                                Row(
                                  children: [
                                    // sizedBoxWT5,
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        elevation: 0,
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                      ),
                                      onPressed: () {
                                        carePro.fetchInitalPendingTasks( carePro.selectedCallTypeNotifier.value! ,context);
                                      },
                                      child: Container(
                                        width: 100,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: carePro.isPendingTskFilterActive?myColors.blue3F9D:myColors.clr818181,
                                          borderRadius: BorderRadius.circular(28),
                                          // boxShadow: [
                                          //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                          //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                          // ],
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            // Icon(Icons.search, color: whiteFFFF,size: 15, ),
                                            // sizedBoxWT5,
                                            Text_Widget(text: "Apply", fontSize: 14, fontweight: wt500, color: Colors.white),
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT5,
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        elevation: 0,
                                        padding: EdgeInsets.zero,
                                        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                        shape: const CircleBorder()
                                      ),
                                      onPressed: () {
                                        try {
                                          carePro.resetAndFetchPendingTaskProvider( carePro.selectedCallTypeNotifier.value!,context);
                                        } catch (e, stack) {
                                          print('Error in resetPendingFilters: $e\n$stack');
                                        }
                                      },
                                      child: Container(
                                        width:40,
                                        height: height / 17,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: myColors.blue3F9D,
                                          // boxShadow: [
                                          //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                          //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                          // ],
                                        ),
                                        child: Icon(Icons.replay, color: whiteFFFF, size: 20),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )

                      ],
                    ),
                  ),
                  // sizedBoxHT20,

                  mProvider.selectedCategoryNotifier.value != "Assigned to Call Center" &&
                      mProvider.selectedCategoryNotifier.value != "Cancelled & Rescheduled\n Phone Orders"
                      ? ValueListenableBuilder<String?>(
                    valueListenable: mProvider.selectedCategoryNotifier,
                    builder: (context, category, child) {
                      return _getContentForSelectedCategory(category ?? "Call Back", mProvider);
                    },
                  )
                      : const SizedBox(),

// This block stays the same
                  mProvider.selectedCategoryNotifier.value == "Assigned to Call Center"
                      ? ValueListenableBuilder<String?>(
                    valueListenable: mProvider.selectedSecondNotifier,
                    builder: (context, category, child) {
                      print(category);
                      return getContentForTab(
                          mProvider.selectedSecondNotifier.value, context);
                    },
                  )
                      : const SizedBox(),

// This block stays the same
                  Consumer3<MainProvider, PendingTasksProvider, CustomerCareWebMainProvider>(
                    builder: (context, mProvider1, care2, val4, child) {
                      const categoryTitle = "Cancelled & Rescheduled\n Phone Orders";

                      if (mProvider1.selectedCategoryNotifier.value == categoryTitle) {
                        final status =
                            care2.selectedPhoneOrderCancelledScheduledNotifier.value;

                        if (status == "Rescheduled") {
                          return PendingTaskNewPhoneOrderRecheduledScreen();
                        } else if (status == "Cancelled") {
                          return PendingTaskNewPhoneOrderCancelledScreen();
                        }
                      }
                      return const SizedBox();
                    },
                  )



                  // buildPagination(
                  //   context,
                  //   Provider.of<MainProvider>(context),
                  // ),
                ],
              ),
            );
          }
        ),
      ) );
    });
  }

  Widget getContentForTab(String? label, BuildContext context) {
    print(label);
    print("label");
    if (label == null) {
      return const Center(child: Text("No content available"));
    }
    switch (label) {
      case 'Tickets Raised':
        return TicketsraisedForAssignedtabs();
        // return TestClass();
      case 'Phone Orders':
        return PhoneordersForAssignedtabs();
      case 'Location Shifted':
        return PendingTaskLocationTaskWidget();
      // case 'On vacation':
      //   return PendingTaskOnvacations();
    //
    case 'Return Product':
        return PendingTaskReturnProuct();
      // case 'Existing Customer':
      //   return PendingTaskExistingCustomer();
           case 'New Customer':
        return PendingTaskNewCustomer();
     case 'New Connection':
        return PendingTaskNewConnection();
      // case 'Split Account':
      //   return splitAccountForAssignedTabs(context);
      case 'Other':
        return PendingTaskOtherCalls();
      case 'Service Request':
        return PendingServiceRequest();
      default:
        return const Center(child: Text("No content available"));
    }
  }

  Widget buildDropdownField(
    String hint,
    List<String> items,
    ValueNotifier<String?> selectedValue,
    Function(String?) onChanged,
    double width,
    double height,
    double fontSize,
    double iconSize,
  ) {
    // Fixed font size for consistency
    const double fixedFontSize = 14.0;

    return Container(
      height: height,
      width: width,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: myColors.whiteFFFF,
        border: Border.all(color: const Color(0xfff9B9B9B)),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1),
        //     blurRadius: 4,
        //     offset: const Offset(0, 2),
        //   ),
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.2),
        //     blurRadius: 6,
        //     spreadRadius: -0.25,
        //     offset: const Offset(0, 4),
        //   ),
        // ],
      ),
      child: DropdownButtonHideUnderline(
        child: ButtonTheme(
          alignedDropdown: true,
          child: DropdownButton<String>(
            value: selectedValue.value,
            isExpanded: true,
            hint: Text(
              hint,
              style: const TextStyle(
                fontSize: 14, // Fixed font size
                color: myColors.grey9B9B,
                fontWeight: FontWeight.w400
              ),
              overflow: TextOverflow.ellipsis,
            ),
            icon: Icon(Icons.keyboard_arrow_down,
                size: iconSize, color: myColors.grey5454),
            style: const TextStyle(
                fontSize: 14, // Fixed font size
                color: Colors.black,
                fontWeight: FontWeight.w400
            ),
            dropdownColor: myColors.whiteFFFF,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                      fontSize: 14, // Fixed font size
                      color: Colors.black,
                      fontWeight: FontWeight.w400
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  List<Widget> buildDateFields(
    BuildContext context,
    MainProvider mProvider,
    double height,
    double borderRadius,
    double iconSize,
    double fontSize,
    double width,
  ) {
    // Define fixed font size
    const double fixedFontSize = 14.0;

    return [
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusFromDate,
          () => mProvider.selectCusFromDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize, // Use fixed font size
          width,
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusToDate,
          () => mProvider.selectCusToDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize, // Use fixed font size
          width,
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusWeek,
          () => mProvider.selectCusWeekDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize, // Use fixed font size
          width,
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusMonth,
          () => mProvider.selectCusMonthDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize, // Use fixed font size
          width,
        ),
      ),
    ];
  }

  Widget buildDateField(
    BuildContext context,
    String dateText,
    VoidCallback onTap,
    double height,
    double borderRadius,
    double iconSize,
    double fontSize,
    double? width,
  ) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: myColors.whiteFFFF,
        border: Border.all(color: myColors.grey9B9B),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calendar_month_outlined,
                    size: iconSize, color: myColors.grey5454),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    dateText,
                    style: const TextStyle(
                      fontSize: 14.0, // Hardcoded to exactly 14
                      color: myColors.grey5454,
                    ),
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center, // Center align the text
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSearchButton(
      double height, double borderRadius, double iconSize, double fontSize) {
    const double fixedFontSize = 14.0;
    return Container(
      height: height,
      // padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: myColors.blue3F9D,
        borderRadius: BorderRadius.circular(borderRadius),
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
          Icon(Icons.search, color: myColors.whiteFFFF, size: iconSize),
          const SizedBox(width: 4),
          const Text_Widget(
            text: "Search",
            fontSize: fixedFontSize,
            fontweight: FontWeight.w500,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget buildReplayButton(MainProvider value, double size, double iconSize,BuildContext context) {
    return InkWell(
      onTap: () {
        print("dddddddddd");
        value.rePlayCus();


      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: myColors.blue3F9D,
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
        child: Icon(Icons.replay, color: myColors.whiteFFFF, size: iconSize),
      ),
    );
  }

  Widget _getContentForSelectedCategory(
      String category, MainProvider mProvider) {
    print(category+"asdasddd");
    switch (category) {

      case "Call Back":
        return const PendingTaskCallBackForCC();
      case "Assigned to Call Center":
        // return const Expanded(child: CustomTabsForAssignedToCallCenter());
        return Expanded(child: TicketsraisedForAssignedtabs());
      case "Cancelled & Rescheduled\n Phone Orders":
        return const PendingCancelledOrderforcustomercare();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }



  Widget buildSearchField(
      double height, double borderRadius, double iconSize, double fontSize) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: myColors.whiteFFFF,
        border: Border.all(color: myColors.grey9B9B),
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
      child: TextField(
        style: TextStyle(fontSize: fontSize),
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search, color: myColors.grey9B9B, size: iconSize),
          hintText: "Search Customer Name , Id",
          hintStyle: TextStyle(color: myColors.grey9B9B, fontSize: fontSize),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
          alignLabelWithHint: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget buildPagination(BuildContext context, MainProvider mProvider) {
    return Consumer<MainProvider>(
      builder: (context, val, child) {
        return Container(
          padding:  const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration:  const BoxDecoration(
            color: myColors.whiteFFFF,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _paginationButton(
                icon: Icons.arrow_back_ios_rounded,
                onTap: mProvider.previousPage,
              ),
              sizedBoxWT5,
              _buildPageNumbers(mProvider),
              sizedBoxWT5,
              // _paginationButton(
              //   icon: Icons.arrow_forward_ios_rounded,
              //   onTap: mProvider.nextPage,
              // ),
            ],
          ),
        );
      },
    );
  }

  Widget _paginationButton(
      {required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Icon(icon, size: 15),
    );
  }

  Widget _buildPageNumbers(MainProvider mProvider) {
    List<Widget> pageNumbers = [];

    for (int i = 1; i <= mProvider.totalPages; i++) {
      pageNumbers.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Text(
          '$i',
          style: TextStyle(
            fontWeight: i == mProvider.currentPage
                ? FontWeight.bold
                : FontWeight.normal,
            color: i == mProvider.currentPage
                ? const Color(0xffEE2724)
                : Colors.black,
          ),
        ),
      ));
    }
    return Row(children: pageNumbers);
  }
}




class TestClass extends StatelessWidget {
  const TestClass({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 400,
      width: 40,
      color: Colors.red,
    );
  }
}

class IconDropDown extends StatefulWidget {
  IconDropDown({super.key});

  @override
  State<IconDropDown> createState() => _IconDropDownState();
}

class _IconDropDownState extends State<IconDropDown> {
  final List<Map<String, dynamic>> tabOptions = [
    {
      'label': 'Tickets Raised',
      'Image': 'assets/icons/ticketRaiseBlackColor.png',
      'tab': 'TICKET',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchTicketCounts();
        // carePro.fetchInitalActivities("TICKET");
      },
    },
    {
      'label': 'Phone Orders',
      'Image': 'assets/icons/phoneoRDERbLACKcOLOR.png',
      'tab': 'PHONEORDER',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchInitalActivities("PHONEORDER");
      },
    },
    {
      'label': 'Location Shifted',
      'Image': 'assets/icons/locationShiftedBlbColor.jpg',
      'tab': 'SHIFT_LOCATION',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchInitalActivities("SHIFT_LOCATION");
      },
    },
    // {
    //   'label': 'On vacation',
    //   'Image': 'assets/icons/onVactionBlkColor.jpg',
    //   'tab': 'MARK VACATION',
    //   'action': (CustomerCareWebMainProvider carePro) {
    //     // carePro.fetchActivityRegions();
    //     // carePro.fetchInitalActivities("MARK VACATION");
    //   },
    // },
    {
      'label': 'Other',
      'Image': 'assets/icons/otherIconBlkColor.png',
      'tab': 'OTHERCALL',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchInitalActivities("OTHERCALL");
      },
    },
    {
      'label': 'New Customer',
      'Image': 'assets/icons/newCusBlkColor.jpg',
      'tab': 'NEW CUSTOMER',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchInitalActivities("NEW CUSTOMER");
      },
    },
    {
      'label': 'Return Product',
      'Image': 'assets/icons/newCusBlkColor.jpg',
      'tab': 'RETURN PRODUCT',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchInitalActivities("NEW CUSTOMER");
      },
    },
    // {
    //   'label': 'Existing Customer',
    //   'Image': 'assets/icons/personBlkColor.jpg',
    //   'tab': 'EXISTING CUSTOMER',
    //
    //   'action': (CustomerCareWebMainProvider carePro) {
    //     // carePro.fetchActivityRegions();
    //     // carePro.fetchInitalActivities("EXISTING CUSTOMER");
    //   },
    // },
    {
      'label': 'Service Request',
      'Image':'assets/icons/serviceBlKcOLORIcons.jpg',
      'tab': 'SERVICE_REQUEST',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchInitalActivities("SERVICE_REQUEST");
      },
    },
    {
      'label': 'New Connection',
      'Image': 'assets/icons/newCustomerBlkColor.png',
      'tab': 'NEW_CONNECTION',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        // carePro.fetchInitalActivities("NEW_CONNECTION");
      },
    },
  ];
  int selectedTabIndex = 0;


  @override
  Widget build(BuildContext context) {
    final mProvider = Provider.of<MainProvider>(context);
    final carepro = Provider.of<PendingTasksProvider>(context);


    return Container(
      height: 40,
      width: 180,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xfff9B9B9B)),
        borderRadius: BorderRadius.circular(30),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: selectedTabIndex,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black,
            fontFamily: 'Poppins'
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black, size: 20,),
          isExpanded: true,
          items: [
            // Custom Header Row - not selectable
            const DropdownMenuItem<int>(
              value: -1,
              enabled: false,
              child: SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Call Type',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.close, size: 16, color: Colors.black),
                  ],
                ),
              ),
            ),
            // Actual Dropdown Items
            ...tabOptions.asMap().entries.map((entry) {

              int index = entry.key;
              Map<String, dynamic> option = entry.value;
              return DropdownMenuItem<int>(
                value: index,
                child: Row(
                  children: [
                    Image.asset(
                      option['Image'],
                      width: 14,
                      height: 14,
                      color: Colors.black,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      option['label'],
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                    Spacer(),
                    CircleAvatar(
                      backgroundColor: Color(0xffEB0004),
                      radius: 13,
                      child: Text(
                        '${carepro.getCountForCallType(option['tab'] as String)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    )
                  ],
                ),
              );
            }).toList(),
          ],
          onChanged: (int? newIndex) {
            if (newIndex != null && newIndex != -1) {
              setState(() {
                selectedTabIndex = newIndex; // Update local state
                mProvider.selectedTabIndex = newIndex; // Update provider
                mProvider.setSecondFilter(tabOptions[newIndex]['label'], newIndex);
                carepro.callTypeSelection(tabOptions[newIndex]['label']);
                carepro.getPendingTasksHeaderCount();
                // mainPro.setSecondFilter("Tickets Raised",0);

              });
            }
          },
          // selectedItemBuilder: (BuildContext context) {
          //
          //   return tabOptions.map((item) {
          //     print("item selected vvvvvvvvvvvv ${item['label']}");
          //     return Container(
          //       alignment: Alignment.centerLeft,
          //       child: Text(
          //         item['label'],
          //         style: const TextStyle(
          //           fontFamily: 'Poppins',
          //           color: Colors.black,
          //           fontWeight: FontWeight.w400,
          //           fontSize: 14,
          //         ),
          //       ),
          //     );
          //   }).toList();
          // },
        ),
      ),
    );
  }
}

class CallBackIconAlert extends StatefulWidget {
  const CallBackIconAlert({super.key});

  @override
  State<CallBackIconAlert> createState() => _CallBackIconAlertState();
}

class _CallBackIconAlertState extends State<CallBackIconAlert> {
  @override
  Widget build(BuildContext context) {
    final mProvider = Provider.of<MainProvider>(context);
    final pro = Provider.of<PendingTasksProvider>(context, listen: false);

    return Container(
      height: 50,
      width: 250,
      padding: const EdgeInsets.all(5),

      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xfff9B9B9B)),
        borderRadius: BorderRadius.circular(30),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: mProvider.selectedFirstTabIndex,
          style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          fontFamily: 'Poppins',
          color: Colors.black,
        ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black, size: 20,),
          isExpanded: true,
          items: [
            // Header
            DropdownMenuItem<int>(
              value: -1,
              enabled: false,
              child: SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Task Type',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Icon(Icons.close, size: 16, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),

            // Dropdown Items with icons
            ...mProvider.firstDropDownList.asMap().entries.map((entry) {
              int index = entry.key;
              String label = entry.value;
              IconData icon = mProvider.firstDropDownListImage[index];

              return DropdownMenuItem<int>(
                value: index,
                child: Row(
                  children: [
                    Icon(icon, size: 16, color: Colors.grey),
                    const SizedBox(width: 3),
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Spacer(),
                     CircleAvatar(
                      backgroundColor: Color(0xffEB0004),
                      radius: 13,
                       child: Text(
                         label == "Call Back" ? '${pro.getCountForCallType('CALL_BACK')}'
                         : label == "Assigned to Call Center" ? pro.totalAssignToCallCenterCount.toString()
                         : '${pro.getCountForCallType('CANCELLED_ORDER')}',
                         style: const TextStyle(
                           fontSize: 12,
                           color: Colors.white,
                           fontWeight: FontWeight.w400,
                           fontFamily: 'Poppins',
                         ),
                       ),
                    )
                  ],
                ),
              );
            }).toList(),
          ],
          onChanged: (int? newIndex) {
            if (newIndex != null && newIndex != -1) {
              mProvider.selectedFirstTabIndex = newIndex;
              mProvider.setFirstFilter(mProvider.firstDropDownList[newIndex],context);

              // Optional callback
              pro.callTypeSelection(mProvider.firstDropDownList[newIndex]);
            }
          },

        ),
      ),
    );
  }

}
Widget buildButtons(BuildContext context) {
  return Consumer<PendingTasksProvider>(
    builder: (context, value1, child) {
      print(value1.phoneOrderStatusSelectionForTable);
      print("value1.phoneOrderStatusSelectionForTable");
      // Determine if each button is selected
      bool isCancelledSelected = value1.phoneOrderStatusSelectionForTable == "Cancelled";
      bool isRescheduledSelected = value1.phoneOrderStatusSelectionForTable == "Rescheduled";

      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          OutlinedButton(
            onPressed: () => value1.setStatusFilterForPhoneOrder("Cancelled"),
            style: OutlinedButton.styleFrom(
              foregroundColor: isCancelledSelected ? Colors.white : Colors.black87,
              side: const BorderSide(color: Color(0xFFCCCCCC), width: 1.2),
              backgroundColor: isCancelledSelected ? Colors.blue : Colors.white,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            child: const Text('Cancelled'),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () => value1.setStatusFilterForPhoneOrder("Rescheduled"),
            style: ElevatedButton.styleFrom(
              foregroundColor: isRescheduledSelected ? Colors.white : Colors.black87,
              backgroundColor: isRescheduledSelected ? Colors.blue : Colors.white,
              elevation: 0,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: const Text('Rescheduled'),
          ),
        ],
      );
    },
  );

}
