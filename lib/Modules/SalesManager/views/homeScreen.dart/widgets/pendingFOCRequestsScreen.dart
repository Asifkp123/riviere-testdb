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

class PendingFocRequestsScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String regionId;
  final String fromWhere;

  const PendingFocRequestsScreen({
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
              height: isWeb?50:40,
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
                    salesManagerPro.reloadFOCData(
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
                    salesManagerPro.reloadFOCData(addedRegion, suggestion.id,
                        suggestion.type, fromWhere.toUpperCase(), context);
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
                              if (salesManagerPro.selectedRoute == "All") {
                                salesManagerPro.fetchFOCStatusWiseData(
                                    addedRegion,
                                    fromWhere.toUpperCase(),
                                    firstDate,
                                    endDate,
                                    context);
                              } else {
                                salesManagerPro.fetchFOCStatusRouteWiseData(
                                    addedRegion,
                                    fromWhere.toUpperCase(),
                                    firstDate,
                                    endDate,
                                    salesManagerPro.selectedRoute,
                                    salesManagerPro.selectedType, context);
                              }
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
                                if (salesManagerPro.selectedRoute == "All") {
                                  salesManagerPro.fetchFOCStatusWiseData(
                                      addedRegion,
                                      fromWhere.toUpperCase(),
                                      salesManagerPro.salesReportFromDateTime!,
                                      endDate,
                                      context);
                                } else {
                                  salesManagerPro.fetchFOCStatusRouteWiseData(
                                    addedRegion,
                                    fromWhere.toUpperCase(),
                                    salesManagerPro.salesReportFromDateTime!,
                                    endDate,
                                    salesManagerPro.selectedRoute,
                                    salesManagerPro.selectedType,
                                    context
                                  );
                                }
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
            if (val.isLoading) {
              return Center(
                  child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5));
            }
            if (val.originalList.isNotEmpty) {
              return ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: val.originalList.length,
                itemBuilder: (context1, index) {
                  return FOCRequestedPendingDetailCard(
                    showRedGreenIcon: false,
                    customerType: val.originalList[index],
                    index: index,
                    addedId: addedById,
                    addedByName: addedByName,
                    addedByPhone: addedByPhone,
                    addedRegion: addedRegion,
                    id: val.originalList[index].id.toString(),
                    status: val.originalList[index].status.toString(),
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

class FOCRequestedPendingDetailCard extends StatelessWidget {
  const FOCRequestedPendingDetailCard({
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
    final salesManagerPro = Provider.of<SalesManagerMainProvider>(context, listen: false);
    bool isApproved = focProvider.getApprovalStatus(id);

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
            enquiryId: customerType.id,
            customerTaxCategory: customerType.customerTaxCategory,
          ),
          if (customerType.petBottleProducts != null && customerType.petBottleProducts!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Consumer<RouteProvider>(
                builder: (context, routeProvider, child) {
                  return Column(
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
                        final productKey = entry.key;
                        final data = entry.value as Map<String, dynamic>;
                        final currentQty = routeProvider.petBottleFocCounts[index]?[productKey] ?? 0;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text_Widget(
                                  text: data['NAME'] ?? productKey,
                                  fontSize: font12,
                                ),
                              ),
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () => routeProvider.decrementPetBottleFoc(index, productKey),
                                    child: const CircleAvatar(
                                      radius: 12,
                                      backgroundColor: blueF3FF,
                                      child: Icon(
                                        CupertinoIcons.minus,
                                        color: blue3F9D,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    child: Text_Widget(
                                      text: currentQty.toString(),
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () => routeProvider.incrementPetBottleFoc(index, productKey),
                                    child: const CircleAvatar(
                                      radius: 12,
                                      backgroundColor: blueF3FF,
                                      child: Icon(
                                        CupertinoIcons.plus,
                                        color: blue3F9D,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ],
                  );
                },
              ),
            ),
          customerType.status == "REJECTED"?
          Row(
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
          ):SizedBox.shrink(),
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
          if (fromWhere == "Pending")
            Row(
              children: [
              if (salesManagerPro.selectedFocType != 'PETBOTTLE_FOC')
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

                          Map<String, dynamic>? updatedPetBottleProducts;
                          if (customerType.petBottleProducts != null) {
                            updatedPetBottleProducts = {};
                            customerType.petBottleProducts!.forEach((key, value) {
                              final currentQty = routeProvider.petBottleFocCounts[index]?[key] ?? 0;
                              final data = Map<String, dynamic>.from(value as Map<String, dynamic>);
                              data['FOC_QUANTITY'] = currentQty;
                              data['FOC_APPROVAL_STATUS'] = 'REJECTED';
                              updatedPetBottleProducts![key] = data;
                            });
                          }
                          await salesManagerPro.changeStatusOfFocReject(
                            customerType.enquiryId ?? "",
                            id,
                            addedId,
                            addedByName,
                            addedByPhone,
                            updatedPetBottleProducts,
                          );
                          // await salesManagerPro.removeApprovedItem(id, index, context);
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

                            Map<String, dynamic>? updatedPetBottleProducts;
                            if (customerType.petBottleProducts != null) {
                              updatedPetBottleProducts = {};
                              customerType.petBottleProducts!.forEach((key, value) {
                                final currentQty = routeProvider.petBottleFocCounts[index]?[key] ?? 0;
                                final data = Map<String, dynamic>.from(value as Map<String, dynamic>);
                                data['FOC_QUANTITY'] = currentQty;
                                data['FOC_APPROVAL_STATUS'] = 'APPROVED';
                                updatedPetBottleProducts![key] = data;
                              });
                            }

                          focProvider.toggleApprovalStatus(id);
                          await salesManagerPro.changeStatusOfFocPending(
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
                            updatedPetBottleProducts: updatedPetBottleProducts,
                          );
                          await salesManagerPro.removeApprovedItem(
                              id, index, context);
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
            ),
          Visibility(
              visible: customerType.requestFrom == 'EXTRA_FOC',
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Extra',
                ),
              ))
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
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                      style: TextStyle(color: Colors.black),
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
                      style: TextStyle(color: Colors.black),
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

class CustomerCardWidgetForSalesManager extends StatelessWidget {
  const CustomerCardWidgetForSalesManager({
    super.key,
    this.roomType,
    this.roomNumber,
    this.customereName,
    this.customerPhone,
    this.customerId,
    this.floor,
    this.building,
    this.price,
    this.bottlecount,
    this.customerlat,
    this.customerlong,
    this.routenumber,
    this.showContactButtons,
    this.enquiryId,
    this.customerTaxCategory,
  });
  final String? roomType;
  final String? roomNumber;
  final String? customereName;
  final String? customerPhone;
  final String? customerId;
  final String? floor;
  final String? building;
  final String? price;
  final String? bottlecount;
  final String? customerlat;
  final String? customerlong;
  final String? routenumber;
  final bool? showContactButtons;
  final String? enquiryId;
  final String? customerTaxCategory;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: height / 13,
                    width: width / 5.5,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      color: blue8ED0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: roomType ?? 'Room',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt500,
                        ),
                        Text_Widget(
                          text: roomNumber ?? '',
                          fontSize: 20,
                          fontweight: wt700,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -2,
                    left: 20,
                    right: 20,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(2),
                          bottomRight: Radius.circular(2)),
                      child: Container(
                        height: 4,
                        width: 15,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Stack(
                children: [
                  Container(
                    height: height / 30,
                    width: width / 5.5,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      color: blue8ED0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/water_bottle.png",
                          scale: 3.5,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: bottlecount ?? "",
                          fontSize: font16,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -2,
                    left: 15,
                    right: 15,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(2),
                          topRight: Radius.circular(2)),
                      child: Container(
                        height: 4,
                        width: 20,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
          SizedBox(
            width: 14,
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  // width: width / 1.44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(125, 244, 244, 245),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text_Widget(
                                text: customereName ?? 'Customer Name',
                                color: black0000,
                                fontweight: wt500,
                                fontSize: font13),
                          ),
                          if ((customerTaxCategory ?? '').isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    "assets/icons/tax.png",
                                    scale: 33,
                                    color: blue3F9D,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: (customerTaxCategory ==
                                                "EXCLUDING" ||
                                            customerTaxCategory ==
                                                "EXCL VAT" ||
                                            (customerTaxCategory
                                                    ?.toUpperCase()
                                                    .contains("EXCL") ??
                                                false))
                                        ? "EXCL VAT"
                                        : (customerTaxCategory ==
                                                    "INCLUDING" ||
                                                customerTaxCategory ==
                                                    "INC VAT" ||
                                                (customerTaxCategory
                                                        ?.toUpperCase()
                                                        .contains("INC") ??
                                                    false))
                                            ? "INC VAT"
                                            : customerTaxCategory ?? "",
                                    fontSize: font10,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      sizedBoxHT5,
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: customerPhone ?? "",
                                  fontSize: font13,
                                  color: grey5A5A,
                                  textOverflow: TextOverflow.ellipsis,
                                  maxLine: 1,
                                ),
                                Text_Widget(
                                  text: customerId ?? "",
                                  fontSize: font13,
                                  color: grey5A5A,
                                  textOverflow: TextOverflow.ellipsis,
                                  maxLine: 1,
                                ),
                              ],
                            ),
                          ),
                          showContactButtons == true
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        print('map Button clicked');
                                        final double latitude =
                                            double.tryParse(
                                                    customerlat.toString()) ??
                                                0.0;
                                        final double longitude =
                                            double.tryParse(customerlong
                                                    .toString()) ??
                                                0.0;

                                        launchMaps(latitude, longitude);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Image.asset(
                                          'assets/mapButton.png',
                                          scale: 2.7,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        whatsappLaunch(
                                            number: customerPhone,
                                            message: '');
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 2.8,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        launchUrl(
                                            Uri.parse("tel:$customerPhone"));
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Image.asset(
                                          'assets/callButton.png',
                                          scale: 2.6,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : const SizedBox()
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 13,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Left part wrapped in Flexible and horizontal scroll
                    Flexible(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.corporate_fare_outlined,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: building ?? "",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/icons/route-03New.png",
                                    color: Colors.black,
                                    scale: 4,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: routenumber ?? "0",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            // const SizedBox(width: 10),
                            // Container(
                            //   padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                            //   decoration: BoxDecoration(
                            //     borderRadius: BorderRadius.circular(42),
                            //     color: const Color.fromARGB(125, 244, 244, 245),
                            //   ),
                            //   child: Row(
                            //     children: [
                            //       const Icon(
                            //         Icons.route,
                            //         color: black0000,
                            //         size: 14,
                            //       ),
                            //       const SizedBox(width: 2),
                            //       Text_Widget(
                            //         text: routenumber ?? "0",
                            //         fontSize: font14,
                            //         fontweight: wt500,
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),

                    /// Price on the right side
                    Text_Widget(
                      text: price != null ? '$price AED' : '',
                      fontSize: font16,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
