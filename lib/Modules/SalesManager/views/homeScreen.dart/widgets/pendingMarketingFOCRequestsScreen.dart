import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/SalesManager/controllers/Route_Controllers.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/SearchableBottomSheetView.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../modalClass/Focrequest.dart';
import '../../../modalClass/MissingAndExcessModel.dart';
import '../focRequestsScreen.dart';
import '../salesManager_Alert_Screen.dart';

class PendingMarketingFocRequestsScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String regionId;
  final String fromWhere;

  const PendingMarketingFocRequestsScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.regionId,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var isWeb=width>600;
    return ListView(
      children: [
        sizedBoxHT10,
        //route/staff
        Consumer<SalesManagerMainProvider>(
          builder: (context32, salesManagerPro, child) {
            return Container(
              width: width,
              height:isWeb?50:                     40,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Autocomplete<RouteOrExecutiveModel>(
                optionsBuilder: (TextEditingValue textEditingValue) async {
                  final pattern = textEditingValue.text.toLowerCase();

                  if (pattern.isEmpty ||
                      pattern == salesManagerPro.selectedRoute.toLowerCase()) {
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
                  // Initialize controller with the selected route only if not already set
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
                        fontSize:isWeb?16: 14,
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
                        constraints:
                            const BoxConstraints(maxHeight: 200, maxWidth: 200),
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
                  if (suggestion.type == 'route') {
                    salesManagerPro.selectRouteNumber(
                      suggestion.displayName,
                      type: suggestion.type,
                      displayName: suggestion.displayName,
                    );
                    salesManagerPro.reloadMarketingFOCData(
                        addedRegion,
                        suggestion.displayName,
                        suggestion.type,
                        fromWhere.toUpperCase(),
                        context);
                    // Refresh overview: route + any active date filters combined
                    salesManagerPro.fetchFOCRequestOverView(
                      addedRegion,
                      routeNumber: suggestion.displayName,
                      fromDate: salesManagerPro.salesReportFromDate.isNotEmpty
                          ? salesManagerPro.salesReportFromDateTime
                          : null,
                      toDate: salesManagerPro.salesReportToDate.isNotEmpty
                          ? salesManagerPro.salesReportToDateTime
                          : null,
                    );
                  } else {
                    salesManagerPro.selectRouteNumber(
                      suggestion.id,
                      type: suggestion.type,
                      displayName: suggestion.displayName,
                    );
                    salesManagerPro.reloadMarketingFOCData(
                        addedRegion,
                        suggestion.id,
                        suggestion.type,
                        fromWhere.toUpperCase(),
                        context);
                    // Refresh overview: staff + any active date filters combined
                    salesManagerPro.fetchFOCRequestOverView(
                      addedRegion,
                      addedBy: suggestion.id,
                      fromDate: salesManagerPro.salesReportFromDate.isNotEmpty
                          ? salesManagerPro.salesReportFromDateTime
                          : null,
                      toDate: salesManagerPro.salesReportToDate.isNotEmpty
                          ? salesManagerPro.salesReportToDateTime
                          : null,
                    );
                  }
                  FocusScope.of(context).unfocus(); // Unfocus after selection
                },
              ),
            );
          },
        ),
        sizedBoxHT10,
        // select date
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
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
                              //   salesManagerPro.fetchMarketingFOCStatusWiseData(addedRegion, fromWhere.toUpperCase(), firstDate, endDate,context);
                              // } else {
                              salesManagerPro
                                  .fetchMarketingFOCStatusRouteWiseData(
                                addedRegion,
                                fromWhere.toUpperCase(),
                                firstDate,
                                endDate,
                                salesManagerPro.selectedRoute,
                                salesManagerPro.selectedType, context
                              );
                              // }
                              // Refresh overview: fromDate + any active route/staff combined
                              salesManagerPro.fetchFOCRequestOverView(
                                addedRegion,
                                fromDate: selectedDate,
                                routeNumber:
                                    salesManagerPro.selectedType == 'route'
                                        ? salesManagerPro.selectedRoute
                                        : null,
                                addedBy: salesManagerPro.selectedType != 'route'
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
                              text:
                                  salesManagerPro.salesReportFromDate.isNotEmpty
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
                                //   salesManagerPro.fetchMarketingFOCStatusWiseData(
                                //     addedRegion,
                                //     fromWhere.toUpperCase(),
                                //     salesManagerPro.salesReportFromDateTime!,
                                //     endDate,
                                //       context
                                //   );
                                // } else {
                                salesManagerPro
                                    .fetchMarketingFOCStatusRouteWiseData(
                                  addedRegion,
                                  fromWhere.toUpperCase(),
                                  salesManagerPro.salesReportFromDateTime!,
                                  endDate,
                                  salesManagerPro.selectedRoute,
                                  salesManagerPro.selectedType,
                                    context
                                );
                                // }
                                // Refresh overview: from + to + any active route/staff combined
                                salesManagerPro.fetchFOCRequestOverView(
                                  addedRegion,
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
                              } else {
                                showSnackbar(context,
                                    "Please select a To Date that is after the From Date");
                              }
                            } else {
                              showSnackbar(context, "Please select from Date");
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
                              text: salesManagerPro.salesReportToDate.isNotEmpty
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
        const SizedBox(height: 9),
        Consumer2<SalesManagerMainProvider, RouteProvider>(
          builder: (context58, val, routePro, child) {
            if (val.isLoadingForFoc) {
              return Center(
                  child: Image.asset('assets/loading.gif', scale: 4.5));
            }
            if (val.marketingOriginalList.isNotEmpty) {
              return ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: val.marketingOriginalList.length,
                itemBuilder: (context1, index) {
                  return MarketingFOCRequestedPendingDetailCard(
                    showRedGreenIcon: false,
                    customerType: val.marketingOriginalList[index],
                    index: index,
                    addedId: addedById,
                    addedByName: addedByName,
                    addedByPhone: addedByPhone,
                    addedRegion: addedRegion,
                    id: val.marketingOriginalList[index].id.toString(),
                    status: val.marketingOriginalList[index].status.toString(),
                    fromWhere: fromWhere,
                  );
                },
                separatorBuilder: (context25, index) => sizedBoxHT10,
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
    );
  }
}

class MarketingFOCRequestedPendingDetailCard extends StatelessWidget {
  const MarketingFOCRequestedPendingDetailCard({
    super.key,
    required this.customerType,
    required this.showRedGreenIcon,
    required this.index,
    required this.addedId,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.id,
    required this.status,
    required this.fromWhere,
  });

  final FOCCombinedModel customerType;
  final bool showRedGreenIcon;
  final int index;
  final String addedId;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String id;
  final String status;
  final String fromWhere;

  @override
  Widget build(BuildContext context) {
    final focProvider = Provider.of<SalesManagerHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    bool isApproved = focProvider.getApprovalStatus(id);

    print('${customerType.customerId} jFRFNRJFRF $id');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text_Widget(
          //   text: 'New Customer',
          //   fontSize: 13,
          //   fontweight: wt400,
          // ),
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
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: _buildCustomerIcon(customerType.customerCategory),
                    ),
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
                text: (fromWhere == "Pending"
                            ? customerType.addedDate
                            : customerType.requestedDate)
                        ?.toString() ??
                    '',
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
            routenumber: customerType.routeNumber,
            // enquiryId:customerType.id ,
          ),
          customerType.status == "REJECTED"
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Rejected Bottles',
                      fontSize: font12,
                      fontweight: wt500,
                      color: Colors.red,
                    ),
                    Text_Widget(
                      text: customerType.numberOfBottles.toString(),
                      fontSize: font13,
                      fontweight: wt600,
                      color: Colors.red,
                    ),
                  ],
                )
              : SizedBox.shrink(),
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
                  Text_Widget(
                      text: customerType.addedByName ?? 'N/A',
                      fontSize: font13,
                      fontweight: wt600),
                ],
              ),
              // sizedBoxHT5,
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text_Widget(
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
          if (fromWhere == "Pending")
            Row(
              children: [
                Expanded(
                  child: Consumer<RouteProvider>(
                      builder: (context1, value1, child) {
                    int updatedBottleCount =
                        index < value1.valuesMissingCountFoc.length
                            ? value1.valuesMissingCountFoc[index]
                            : 0;

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          onTap: () => value1.decrementMissingFoc(index),
                          child: const CircleAvatar(
                            radius: 15,
                            backgroundColor: blueF3FF,
                            child: Icon(
                              CupertinoIcons.minus,
                              color: blue3F9D,
                              size: 18,
                            ),
                          ),
                        ),
                        Text_Widget(
                          text: updatedBottleCount.toString(),
                          fontSize: font22,
                          fontweight: wt500,
                        ),
                        InkWell(
                          onTap: () => value1.incrementMissingFoc(index),
                          child: const CircleAvatar(
                            radius: 15,
                            backgroundColor: blueF3FF,
                            child: Icon(
                              CupertinoIcons.plus,
                              color: blue3F9D,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                Consumer<RouteProvider>(
                    builder: (context58, routeProvider, child) {
                  return Consumer<SalesManagerMainProvider>(
                      builder: (context32, salesManagerPro, child) {
                    return Expanded(
                      child: InkWell(
                        onTap: () async {
                          final bool? shouldProceed = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              backgroundColor: Colors.white,
                              content: Text(
                                "Are you certain you want to reject this request?",
                                style: GoogleFonts.poppins(
                                    fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: Text('Cancel',
                                      style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500)),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: Text('Confirm',
                                      style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500)),
                                ),
                              ],
                            ),
                          );

                          if (shouldProceed != true) return;
                          DateTime day = DateTime.now();
                          DateTime firstDate =
                              DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, minutes: 59, seconds: 59));
                          await salesManagerPro
                              .changeStatusOfMarketingFocReject(
                            customerType.enquiryId ?? "",
                            id,
                            addedId,
                            addedByName,
                            addedByPhone,
                          );
                          // await salesManagerPro.removeMarketingApprovedItem(id, index, context);
                          // routeProvider.resetIncrementValue(index);
                          focProvider.clearApprovalStatus(id);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Request rejected successfully'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                          // back(context);
                        },
                        child: Consumer<SalesManagerHomeScreenProvider>(
                          builder: (context55, focProvider, child) {
                            bool isApproved = focProvider.getApprovalStatus(id);
                            final isPending = status == 'PENDING';

                            return Ink(
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(23),
                                ),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Reject",
                                    fontSize: 16,
                                    fontweight: wt500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  });
                }),
                sizedBoxWT8,
                Consumer<RouteProvider>(
                    builder: (context58, routeProvider, child) {
                  return Consumer<SalesManagerMainProvider>(
                      builder: (context32, salesManagerPro, child) {
                    return Expanded(
                      child: InkWell(
                        onTap: () async {
                          final bool? shouldProceed = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              backgroundColor: Colors.white,
                              content: Text(
                                "Are you certain you want to approve this request?",
                                style: GoogleFonts.poppins(
                                    fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: Text('Cancel',
                                      style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500)),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: Text('Confirm',
                                      style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500)),
                                ),
                              ],
                            ),
                          );

                          if (shouldProceed != true) return;
                          DateTime day = DateTime.now();
                          DateTime firstDate =
                              DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, minutes: 59, seconds: 59));
                          final updatedBottleCount =
                              routeProvider.valuesMissingCountFoc[index];
                          focProvider.toggleApprovalStatus(id);
                          await salesManagerPro
                              .changeStatusOfMarketingFocPending(
                            customerType.enquiryId ?? "",
                            id,
                            addedId,
                            addedByName,
                            addedByPhone,
                            context,
                            addedRegion,
                            updatedBottleCount,
                            customerType.customerId ?? "",
                            customerType.requestFrom ?? "",
                          );
                          // await salesManagerPro.removeMarketingApprovedItem(id, index, context);
                          // routeProvider.resetIncrementValue(index);
                          focProvider.clearApprovalStatus(id);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Request approved successfully'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                          // back(context);
                        },
                        child: Consumer<SalesManagerHomeScreenProvider>(
                          builder: (context55, focProvider, child) {
                            bool isApproved = focProvider.getApprovalStatus(id);
                            final isPending = status == 'PENDING';

                            return Ink(
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: isApproved
                                      ? const Color(0x00dbf3ff)
                                      : blue8ED0,
                                  borderRadius: BorderRadius.circular(23),
                                ),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Approve",
                                    fontSize: 16,
                                    fontweight: wt500,
                                    color: isApproved
                                        ? const Color(0xFF2C3F9D)
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  });
                }),
              ],
            )
        ],
      ),
    );
  }

  Widget _buildCustomerIcon(String? category) {
    switch (category) {
      case "Residence Customer":
        return const Icon(
          CupertinoIcons.person,
          color: blue3F9D,
          size: 13,
        );
      case "Corporate Customer":
        return Image.asset(
          "assets/icons/corporate.png",
          scale: 2.5,
          color: blue3F9D,
        );
      case "Shop":
        return Image.asset(
          "assets/icons/shop.png",
          scale: 2.5,
          color: blue3F9D,
        );
      default:
        return Image.asset(
          "assets/icons/watchman.png",
          scale: 2.5,
          color: blue3F9D,
        );
    }
  }
}
