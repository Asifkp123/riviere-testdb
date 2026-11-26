import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Widgets/custom_autocomplete_search.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../modalClass/Focrequest.dart';
import '../../../modalClass/MissingAndExcessModel.dart';
import '../focRequestsScreen.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // For DateFormat

class ApprovedFocRequestsScreen extends StatefulWidget {
  final String addedRegion, regionId, fromWhere;

  ApprovedFocRequestsScreen({
    super.key,
    required this.addedRegion,
    required this.regionId,
    required this.fromWhere,
  });

  @override
  _ApprovedFocRequestsScreenState createState() =>
      _ApprovedFocRequestsScreenState();
}

class _ApprovedFocRequestsScreenState extends State<ApprovedFocRequestsScreen> {
  final List<String> customerType = [
    'Corporate Customer',
    'Residence Customer',
    'Watchman',
    'Shop',
  ];

  @override
  void initState() {
    super.initState();
    // Access the SalesManagerMainProvider and set the default route to "All"
    final salesManagerPro =
        Provider.of<SalesManagerMainProvider>(context, listen: false);
    // salesManagerPro.selectRouteNumber("All");
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var isWeb=width>600;
    return Container(
      child: ListView(
        children: [
          sizedBoxHT8,
          // Consumer<SalesManagerMainProvider>(
          //   builder: (context32, salesManagerPro, child) {
          //     return PopupMenuButton<RoutesForSalesManagerModel>(
          //       position: PopupMenuPosition.under,
          //       color: Colors.white,
          //       child: Container(
          //         width: width,
          //         padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          //         decoration: BoxDecoration(
          //           color: Colors.white,
          //           border: Border.all(color: Colors.white),
          //           borderRadius: BorderRadius.circular(14),
          //         ),
          //         child: Row(
          //           mainAxisSize: MainAxisSize.min,
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             Text(
          //               salesManagerPro.selectedRoute.isNotEmpty
          //                   ? salesManagerPro.selectedRoute
          //                   : 'All',
          //               style: const TextStyle(
          //                 fontSize: 14,
          //                 fontFamily: "Poppins",
          //                 color: Colors.black,
          //               ),
          //             ),
          //             salesManagerPro.selectedRoute != 'All' && salesManagerPro.selectedRoute.isNotEmpty
          //                 ? GestureDetector(
          //               onTap: () {
          //                 // // Clear the selection and fetch "All"
          //                 // salesManagerPro.selectRouteNumber('All');
          //                 // DateTime startDate, endDate;
          //                 // DateTime now = DateTime.now();
          //                 // startDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
          //                 // endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
          //                 // salesManagerPro.fetchFOCStatusWiseData(widget.addedRegion, 'APPROVED', startDate, endDate);
          //               },
          //               child: Container(
          //                   width:20,
          //                   height:20,
          //                   decoration: BoxDecoration(
          //                     color: grey4F4F,shape: BoxShape.circle
          //                   ),
          //
          //                   child: const Icon(Icons.clear, size: 20, color: Colors.red)),
          //             )
          //                 : const Icon(Icons.keyboard_arrow_down),
          //           ],
          //         ),
          //       ),
          //       onSelected: (RoutesForSalesManagerModel newValue) {
          //         salesManagerPro.selectRouteNumber(newValue.routeName);
          //         DateTime startDate, endDate;
          //         DateTime now = DateTime.now();
          //         startDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
          //         endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
          //         if (newValue.routeName == "All") {
          //           salesManagerPro.fetchFOCStatusWiseData(widget.addedRegion, 'APPROVED', startDate, endDate);
          //         } else {
          //           salesManagerPro.fetchFOCStatusRouteWiseData(widget.addedRegion, 'APPROVED', startDate, endDate, newValue.routeName);
          //         }
          //       },
          //       itemBuilder: (BuildContext context58) {
          //         return salesManagerPro.salesManagerRoutes.map<PopupMenuEntry<RoutesForSalesManagerModel>>((RoutesForSalesManagerModel value) {
          //           return PopupMenuItem<RoutesForSalesManagerModel>(
          //             value: value,
          //             child: Text(
          //               value.routeName,
          //               style: const TextStyle(
          //                 fontSize: 14,
          //                 fontFamily: "Poppins",
          //                 color: Colors.black,
          //               ),
          //             ),
          //           );
          //         }).toList();
          //       },
          //     );
          //   },
          // ),
          Consumer<SalesManagerMainProvider>(
            builder: (context32, salesManagerPro, child) {
              return Container(
                width: width,
                height: isWeb?50:40,
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Autocomplete<RouteOrExecutiveModel>(
                  optionsBuilder: (TextEditingValue textEditingValue) async {
                    final pattern = textEditingValue.text.toLowerCase();

                    if (pattern.isEmpty ||
                        pattern ==
                            salesManagerPro.selectedRoute.toLowerCase()) {
                      return salesManagerPro.combinedRouteAndStaffList;
                    }
                    return salesManagerPro.combinedRouteAndStaffList
                        .where((item) =>
                            item.displayName.toLowerCase().contains(pattern))
                        .toList();
                  },
                  displayStringForOption: (RouteOrExecutiveModel option) =>
                      option.displayName,
                  fieldViewBuilder:
                      (context, controller, focusNode, onFieldSubmitted) {
                    if (controller.text != salesManagerPro.selectedName) {
                      controller.text = salesManagerPro.selectedName.isNotEmpty
                          ? salesManagerPro.selectedName
                          : '';
                    }
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      style: GoogleFonts.poppins(
                        fontSize: isWeb?16:14,
                        color: Colors.black,
                      ),
                      // Prevent re-selection of the same route and clear focus
                      onTap: () {
                        if (controller.text == salesManagerPro.selectedName) {
                          controller.clear();
                        }
                      },
                      decoration: InputDecoration(
                        hintText: "Route/Staff",
                        hintStyle: GoogleFonts.poppins(
                          height: 1.4,
                          fontSize: isWeb?16:14,
                          color: Colors.black,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 8),
                        suffixIcon: const Icon(Icons.keyboard_arrow_down),
                      ),
                      onSubmitted: (value) => onFieldSubmitted(),
                    );
                  },
                  optionsViewBuilder: (context, onSelected, options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 1.0,
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          constraints: const BoxConstraints(
                              maxHeight: 200, maxWidth: 200),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: options.isEmpty
                              ? const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    'No routes found',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: "Poppins",
                                      color: Colors.black,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: options.length,
                                  itemBuilder: (context, index) {
                                    final RouteOrExecutiveModel suggestion =
                                        options.elementAt(index);
                                    return ListTile(
                                      title: Text(
                                        suggestion.displayName,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontFamily: "Poppins",
                                          color: Colors.black,
                                        ),
                                      ),
                                      subtitle: Text(
                                        suggestion.type == 'route'
                                            ? 'Route'
                                            : 'Sales Executive',
                                        style: const TextStyle(
                                            fontSize: 11, color: Colors.grey),
                                      ),
                                      onTap: () => onSelected(suggestion),
                                    );
                                  },
                                ),
                        ),
                      ),
                    );
                  },
                  onSelected: (RouteOrExecutiveModel suggestion) {
                    print("kkkkkkkkkkkk11 : ${suggestion.displayName}");
                    if (suggestion.type == 'route') {
                      print('routeIsWorking....');
                      salesManagerPro.selectRouteNumber(
                        suggestion.displayName,
                        type: suggestion.type,
                        displayName: suggestion.displayName,
                      );
                      salesManagerPro.reloadFOCData(
                          widget.addedRegion,
                          suggestion.displayName,
                          suggestion.type,
                          widget.fromWhere.toUpperCase(),
                          context);
                      // Refresh overview: route + any active date filters combined
                      salesManagerPro.fetchFOCRequestOverView(
                        widget.addedRegion,
                        routeNumber: suggestion.displayName,
                        fromDate: salesManagerPro.salesReportFromDate.isNotEmpty
                            ? salesManagerPro.salesReportFromDateTime
                            : null,
                        toDate: salesManagerPro.salesReportToDate.isNotEmpty
                            ? salesManagerPro.salesReportToDateTime
                            : null,
                      );
                    } else {
                      print('sddadasdasd');
                      salesManagerPro.selectRouteNumber(
                        suggestion.id,
                        type: suggestion.type,
                        displayName: suggestion.displayName,
                      );
                      salesManagerPro.reloadFOCData(
                          widget.addedRegion,
                          suggestion.id,
                          suggestion.type,
                          widget.fromWhere.toUpperCase(),
                          context);
                      // Refresh overview: staff + any active date filters combined
                      salesManagerPro.fetchFOCRequestOverView(
                        widget.addedRegion,
                        addedBy: suggestion.id,
                        fromDate: salesManagerPro.salesReportFromDate.isNotEmpty
                            ? salesManagerPro.salesReportFromDateTime
                            : null,
                        toDate: salesManagerPro.salesReportToDate.isNotEmpty
                            ? salesManagerPro.salesReportToDateTime
                            : null,
                      );
                    }
                    FocusScope.of(context).unfocus();
                  },
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              children: [
                Consumer2<SalesManagerMainProvider,
                    SalesManagerHomeScreenProvider>(
                  builder: (context32, salesManagerPro, smPro, child) {
                    return Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              if (salesManagerPro.selectedRoute != '') {
                                DateTime firstDate = DateTime(selectedDate.year,
                                        selectedDate.month, selectedDate.day)
                                    .toUtc();
                                DateTime endDate = DateTime(
                                        selectedDate.year,
                                        selectedDate.month,
                                        selectedDate.day,
                                        23,
                                        59,
                                        59,
                                        999)
                                    .toUtc();
                                salesManagerPro
                                    .setSalesReportFromDate(selectedDate);
                                // if (salesManagerPro.selectedRoute == "All") {
                                //   salesManagerPro.fetchFOCStatusWiseData(widget.addedRegion, 'APPROVED', firstDate, endDate,context);
                                // } else {
                                  salesManagerPro.fetchFOCStatusRouteWiseData(widget.addedRegion, 'APPROVED', firstDate, endDate, salesManagerPro.selectedRoute, salesManagerPro.selectedType, context);
                                // }
                                // Refresh overview: fromDate + any active route/staff combined
                                salesManagerPro.fetchFOCRequestOverView(
                                  widget.addedRegion,
                                  fromDate: selectedDate,
                                  routeNumber:
                                      salesManagerPro.selectedType == 'route'
                                          ? salesManagerPro.selectedRoute
                                          : null,
                                  addedBy:
                                      salesManagerPro.selectedType != 'route'
                                          ? salesManagerPro.selectedRoute
                                          : null,
                                );
                              } else {
                                showSnackbar(context, "Please select route");
                              }
                            },
                          );
                        },
                        child: Container(
                          height: height / 17.5,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: salesManagerPro
                                        .salesReportFromDate.isNotEmpty
                                    ? salesManagerPro.salesReportFromDate
                                    : "From Date",
                                fontSize: isWeb?font15:font13,
                              ),
                              const SizedBox(width: 7),
                              const Icon(Icons.calendar_month_outlined,
                                  color: violet3F9D),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                sizedBoxWT15,
                Consumer2<SalesManagerMainProvider,
                    SalesManagerHomeScreenProvider>(
                  builder: (context32, salesManagerPro, smPro, child) {
                    return Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              if (salesManagerPro.salesReportFromDateTime !=
                                  null) {
                                if (!selectedDate.isBefore(
                                    salesManagerPro.salesReportFromDateTime!)) {
                                  DateTime endDate = DateTime(
                                          selectedDate.year,
                                          selectedDate.month,
                                          selectedDate.day,
                                          23,
                                          59,
                                          59,
                                          999)
                                      .toUtc();
                                  salesManagerPro
                                      .setSalesReportToDate(selectedDate);
                                  // if (salesManagerPro.selectedRoute == "All") {
                                  //   salesManagerPro.fetchFOCStatusWiseData(
                                  //     widget.addedRegion,
                                  //     'APPROVED',
                                  //     salesManagerPro.salesReportFromDateTime!,
                                  //     endDate,
                                  //       context
                                  //   );
                                  // } else {
                                  salesManagerPro.fetchFOCStatusRouteWiseData(
                                    widget.addedRegion,
                                    'APPROVED',
                                    salesManagerPro.salesReportFromDateTime!,
                                    endDate,
                                    salesManagerPro.selectedRoute,
                                    salesManagerPro.selectedType,
                                      context
                                  );
                                  // Refresh overview: from + to + any active route/staff combined
                                  salesManagerPro.fetchFOCRequestOverView(
                                    widget.addedRegion,
                                    fromDate:
                                        salesManagerPro.salesReportFromDateTime,
                                    toDate: selectedDate,
                                    routeNumber:
                                        salesManagerPro.selectedType == 'route'
                                            ? salesManagerPro.selectedRoute
                                            : null,
                                    addedBy:
                                        salesManagerPro.selectedType != 'route'
                                            ? salesManagerPro.selectedRoute
                                            : null,
                                  );
                                  // }
                                } else {
                                  showSnackbar(context,
                                      "Please select a To Date that is after the From Date");
                                }
                              } else {
                                showSnackbar(
                                    context, "Please select from Date");
                              }
                            },
                          );
                        },
                        child: Container(
                          height: height / 17.5,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    salesManagerPro.salesReportToDate.isNotEmpty
                                        ? salesManagerPro.salesReportToDate
                                        : "To Date",
                                fontSize: isWeb?font15:font13,
                              ),
                              const SizedBox(width: 7),
                              const Icon(Icons.calendar_month_outlined,
                                  color: violet3F9D),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Consumer<SalesManagerMainProvider>(
            builder: (context25, val, child) {
              if (val.isLoading) {
                return Center(
                    child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5));
              }
              List<FOCCombinedModel> customerType = val.originalList;
              if (customerType.isNotEmpty) {
                return ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: customerType.length,
                  itemBuilder: (context, index) =>
                      FOCRequestedApproveDetailCard(
                    showRedGreenIcon: false,
                    customerType: customerType[index],
                  ),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                );
              } else {
                return SizedBox(
                    height: height / 2,
                    child: const Center(
                      child: Text_Widget(
                        text: "No records found",
                        fontSize: 15,
                      ),
                    ));
              }
            },
          ),
        ],
      ),
    );
  }
}

class FOCRequestedApproveDetailCard extends StatelessWidget {
  const FOCRequestedApproveDetailCard({
    super.key,
    required this.customerType,
    required this.showRedGreenIcon,
  });
  final FOCCombinedModel customerType;
  final bool showRedGreenIcon;

  @override
  Widget build(BuildContext context) {
    final focProvider = Provider.of<SalesManagerHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: 'New Customer',
            fontSize: 13,
            fontweight: wt400,
          ),
          Text_Widget(
            text: customerType.remarks.toString(),
            fontSize: 13,
            fontweight: wt400,
            color: redF0303,
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerType == "Residence Customer"
                            ? const Icon(
                                CupertinoIcons.person,
                                color: Colors
                                    .blue, // Replace with your blue3F9D color
                                size: 13,
                              )
                            : customerType == "Corparate Customer"
                                ? Image.asset(
                                    "assets/icons/corporate.png",
                                    scale: 2.5,
                                    color: blue3F9D,
                                  )
                                : customerType == "Residence Customer"
                                    ? Image.asset(
                                        "assets/images/person.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )
                                    : customerType == "Shop"
                                        ? Image.asset(
                                            "assets/icons/shop.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )
                                        : Image.asset(
                                            "assets/icons/watchman.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: customerType.customerCategory.toString(),
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              Text_Widget(
                text: customerType.addedDate?.toString() ?? "No date",
                fontSize: 13,
                fontweight: wt400,
              )
            ],
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: customerType.buildingName.toString(),
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          CustomerCardWidgetForSalesManager(
            showContactButtons: true,
            roomNumber: customerType.roomNumber.toString(),
            customereName: customerType.customerName.toString(),
            customerPhone: customerType.customerPhone.toString(),
            customerId: customerType.customerId.toString(),
            bottlecount: customerType.numberOfBottles.toString(),
            building: customerType.buildingNumber.toString(),
            floor: customerType.floorNumber.toString(),
            price: customerType.price.toString(),
            customerlat: customerType.customerLat.toString(),
            customerlong: customerType.customerLong.toString(),
            routenumber: customerType.routeNumber.toString(),
            customerTaxCategory: customerType.customerTaxCategory,
          ),
          if (customerType.petBottleProducts != null && customerType.petBottleProducts!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Pet Bottle FOC Products:',
                    fontSize: font12,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                  sizedBoxHT5,
                  ...customerType.petBottleProducts!.entries.map((entry) {
                    final data = entry.value as Map<String, dynamic>;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: data['NAME'] ?? entry.key,
                            fontSize: font12,
                          ),
                          Text_Widget(
                            text: '${data['FOC_QUANTITY']} Qty',
                            fontSize: font12,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                      text: 'Added By',
                      fontSize: font12,
                      fontweight: wt500,
                      color: grey5454),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text_Widget(
                        text: customerType.addedByName ?? 'N/A',
                        fontSize: font13,
                        fontweight: wt600,
                        textAlign: TextAlign.end,
                        textOverflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
              // sizedBoxHT5,
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //      Text_Widget(
              //         text: 'Requester Type',
              //         fontSize: font12,
              //         fontweight: wt500,
              //         color: grey5454),
              //     Text_Widget(
              //         text: customerType.addedByType ?? 'N/A',
              //         fontSize: font13,
              //         fontweight: wt600),
              //   ],
              // ),
            ],
          ),
          sizedBoxHT8,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(
                text: 'Approved Bottles',
                fontSize: font12,
                fontweight: wt500,
                color: grey5454,
              ),
              Text_Widget(
                text: customerType.numberOfBottles.toString(),
                fontSize: font13,
                fontweight: wt600,
                color: Colors.black,
              ),
            ],
          )
        ],
      ),
    );
  }
}

class DatePickerButtons extends StatefulWidget {
  final Function(List<FOCCombinedModel>) onFilterApplied;

  DatePickerButtons({required this.onFilterApplied});

  @override
  _DatePickerButtonsState createState() => _DatePickerButtonsState();
}

class _DatePickerButtonsState extends State<DatePickerButtons> {
  DateTime? fromDate;
  DateTime? toDate;

  Future<void> selectDate(BuildContext context, bool isFromDate) async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = DateTime(2000);
    DateTime lastDate = DateTime(2100);

    final provider =
        Provider.of<SalesManagerMainProvider>(context, listen: false);

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null) {
      setState(() {
        if (isFromDate) {
          fromDate = pickedDate;
          provider.fromDate = pickedDate;
        } else {
          toDate = pickedDate;
          provider.toDate = pickedDate;
        }
      });

      // Call the filterData function in provider
      provider.filterData(); // ✅ Call filter function here
      widget.onFilterApplied(
          provider.filteredData); // ✅ Then send the updated data
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // From Date Picker
          Expanded(
            child: GestureDetector(
              onTap: () => selectDate(context, true),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      fromDate != null
                          ? DateFormat('dd-MM-yyyy').format(fromDate!)
                          : 'From Date',
                      style: const TextStyle(color: Colors.black),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.calendar_month, color: Colors.black),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // To Date Picker
          Expanded(
            child: GestureDetector(
              onTap: () => selectDate(context, false),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      toDate != null
                          ? DateFormat('dd-MM-yyyy').format(toDate!)
                          : 'To Date',
                      style: const TextStyle(color: Colors.black),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.calendar_month, color: Colors.black),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
