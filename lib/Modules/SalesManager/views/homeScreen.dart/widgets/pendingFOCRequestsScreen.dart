import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/SalesManager/controllers/Route_Controllers.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../modalClass/Focrequest.dart';
import '../../../modalClass/MissingAndExcessModel.dart';
import '../focRequestsScreen.dart';
import '../salesManager_Alert_Screen.dart';

class PendingFocRequestsScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String regionId;

  PendingFocRequestsScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.regionId,
  });

  @override
  _PendingFocRequestsScreenState createState() =>
      _PendingFocRequestsScreenState();
}

class _PendingFocRequestsScreenState extends State<PendingFocRequestsScreen> {
  @override
  void initState() {
    super.initState();
    // Access the SalesManagerMainProvider and set the default route to "All"
    final salesManagerPro = Provider.of<SalesManagerMainProvider>(context, listen: false);
    salesManagerPro.selectRouteNumber("All");

    salesManagerPro.fetchSalesManagerRoutes(widget.regionId);
    // Fetch all FOC requests for the region with a default date range
    DateTime defaultStartDate = DateTime.utc(2025, 1, 1);
    DateTime defaultEndDate = DateTime.utc(2025, 12, 31, 23, 59, 59, 999);
    salesManagerPro.fetchFOCStatusWiseData(
      widget.addedRegion,
      'PENDING',
      defaultStartDate,
      defaultEndDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      child: ListView(
        children: [
          Consumer<SalesManagerMainProvider>(
            builder: (context32, salesManagerPro, child) {
              return PopupMenuButton<RoutesForSalesManagerModel>(
                position: PopupMenuPosition.under,
                color: Colors.white,
                child: Container(
                  width: width,
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        salesManagerPro.selectedRoute.isNotEmpty && salesManagerPro.selectedRoute != 'All'
                            ? salesManagerPro.selectedRoute
                            : 'All',
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: "Poppins",
                          color: Colors.black,
                        ),
                      ),
                      salesManagerPro.selectedRoute != 'All' && salesManagerPro.selectedRoute.isNotEmpty
                          ? GestureDetector(
                        onTap: () {
                          // Clear the selection and fetch "Route"
                          salesManagerPro.selectRouteNumber('All');
                          DateTime startDate = salesManagerPro.salesReportFromDateTime ?? DateTime.utc(2025, 1, 1);
                          DateTime endDate = salesManagerPro.salesReportToDateTime ?? DateTime.utc(2025, 12, 31, 23, 59, 59, 999);
                          salesManagerPro.fetchFOCStatusWiseData(widget.addedRegion, 'PENDING', startDate, endDate);
                        },
                        child: Container(
                            width:30,
                            height:20,
                            decoration: BoxDecoration(
                                color: grey4F4F,shape: BoxShape.circle
                            ),
                            child: const Icon(Icons.clear, size: 20, color: Colors.red)),
                      )
                          : const Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                ),
                onSelected: (RoutesForSalesManagerModel newValue) {
                  salesManagerPro.selectRouteNumber(newValue.routeName);
                  // Fetch data for the selected route using fetchFOCStatusRouteWiseData
                  DateTime startDate = salesManagerPro.salesReportFromDateTime ?? DateTime.utc(2025, 1, 1);
                  DateTime endDate = salesManagerPro.salesReportToDateTime ?? DateTime.utc(2025, 12, 31, 23, 59, 59, 999);
                  if (newValue.routeName == "All") {
                    salesManagerPro.fetchFOCStatusWiseData(widget.addedRegion, 'PENDING', startDate, endDate);
                  } else {
                    salesManagerPro.fetchFOCStatusRouteWiseData(widget.addedRegion, 'PENDING', startDate, endDate, newValue.routeName);
                  }
                },
                itemBuilder: (BuildContext context58) {
                  return salesManagerPro.salesManagerRoutes.map<PopupMenuEntry<RoutesForSalesManagerModel>>((RoutesForSalesManagerModel value) {
                    return PopupMenuItem<RoutesForSalesManagerModel>(
                      value: value,
                      child: Text(
                        value.routeName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: "Poppins",
                          color: Colors.black,
                        ),
                      ),
                    );
                  }).toList();
                },
              );
            },
          ),

          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                Consumer2<SalesManagerMainProvider, SalesManagerHomeScreenProvider>(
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
                                DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day).toUtc();
                                DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                                salesManagerPro.setSalesReportFromDate(selectedDate);
                                if (salesManagerPro.selectedRoute == "All") {
                                  salesManagerPro.fetchFOCStatusWiseData(widget.addedRegion, 'PENDING', firstDate, endDate);
                                } else {
                                  salesManagerPro.fetchFOCStatusRouteWiseData(widget.addedRegion, 'PENDING', firstDate, endDate, salesManagerPro.selectedRoute);
                                }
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
                                text: salesManagerPro.salesReportFromDate.isNotEmpty
                                    ? salesManagerPro.salesReportFromDate
                                    : "From Date",
                                fontSize: font13,
                              ),
                              const SizedBox(width: 7),
                              const Icon(Icons.calendar_month_outlined, color: violet3F9D),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                sizedBoxWT15,
                Consumer2<SalesManagerMainProvider, SalesManagerHomeScreenProvider>(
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
                              if (salesManagerPro.salesReportFromDateTime != null) {
                                if (!selectedDate.isBefore(salesManagerPro.salesReportFromDateTime!)) {
                                  DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                                  salesManagerPro.setSalesReportToDate(selectedDate);
                                  if (salesManagerPro.selectedRoute == "All") {
                                    salesManagerPro.fetchFOCStatusWiseData(
                                      widget.addedRegion,
                                      'PENDING',
                                      salesManagerPro.salesReportFromDateTime!,
                                      endDate,
                                    );
                                  } else {
                                    salesManagerPro.fetchFOCStatusRouteWiseData(
                                      widget.addedRegion,
                                      'PENDING',
                                      salesManagerPro.salesReportFromDateTime!,
                                      endDate,
                                      salesManagerPro.selectedRoute,
                                    );
                                  }
                                } else {
                                  showSnackbar(context, "Please select a To Date that is after the From Date");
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
                                fontSize: font13,
                              ),
                              const SizedBox(width: 7),
                              const Icon(Icons.calendar_month_outlined, color: violet3F9D),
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
          const SizedBox(height: 5),
          Consumer<SalesManagerMainProvider>(
            builder: (context, val, child) {
              if (val.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              List<FOCCombinedModel> customerType = val.combinedList;
              if (customerType.isNotEmpty) {
                return ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: customerType.length,
                  itemBuilder: (context, index) => FOCRequestedPendingDetailCard(
                    showRedGreenIcon: false,
                    customerType: customerType[index],
                    index: index,
                    addedId: widget.addedById,
                    addedByName: widget.addedByName,
                    addedByPhone: widget.addedByPhone,
                    addedRegion: widget.addedRegion,
                    id: customerType[index].id.toString(),
                    status: customerType[index].status.toString(),
                  ),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                );
              } else {
                return const Center(child: Text("No records found"));
              }
            },
          ),
        ],
      ),
    );
  }
}



class FOCRequestedPendingDetailCard extends StatelessWidget {
  FOCRequestedPendingDetailCard({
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

  @override
  Widget build(BuildContext context) {
    final focProvider = Provider.of<SalesManagerHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    bool isApproved = focProvider.getApprovalStatus(index);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                      padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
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
                text: customerType.requestDate?.toString() ?? "No date",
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
          ),
          sizedBoxHT8,
          Row(
            children: [
              Expanded(
                child:
                Consumer<RouteProvider>(builder: (context1, value1, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InkWell(
                        onTap: () => value1.decrementMissingFoc(index),
                        child: CircleAvatar(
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
                        text:
                        '${value1.valuesMissingCountFoc[index].toString()}',
                        fontSize: font22,
                        fontweight: wt500,
                      ),
                      InkWell(
                        onTap: () => value1.incrementMissingFoc(index),
                        child: CircleAvatar(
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
              sizedBoxWT8,
              Consumer<SalesManagerMainProvider>(
                  builder: (context32,salesManagerPro,child) {
                  return Expanded(
                    child: InkWell(
                      onTap: () async {
                        print("elblknilejbgvkuerrhg" +customerType.id.toString());
                        print("kajfnja" +id);

                        focProvider.toggleApprovalStatus(index);
                        await Future.delayed(const Duration(seconds: 1));
                        assignSuccessAlertDialog(context, addedId, addedByName, addedByPhone);
                        await Future.delayed(const Duration(seconds: 2));
                        salesManagerPro.changeStatusOfFocRequest(id,addedId, addedByName, addedByPhone,context,addedRegion);
                        back(context);
                      },
                      child: Consumer<SalesManagerHomeScreenProvider>(
                        builder: (context, focProvider, child) {

                          bool isApproved = focProvider.getApprovalStatus(index);
                          final isPending= status=='PENDING';

                          return Ink(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isApproved
                                    ? const Color(0xDBF3FF)
                                    : blue8ED0,
                                borderRadius: BorderRadius.circular(23),
                              ),
                              child: Center(
                                child: Text_Widget(
                                  text: !isPending
                                      ? "Already Approved"
                                      : isApproved
                                      ? "Approved"
                                      : "Approve",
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
                }
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCustomerIcon(String? category) {
    switch (category) {
      case "Residence Customer":
        return Icon(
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

    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);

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
      widget.onFilterApplied(provider.filteredData); // ✅ Then send the updated data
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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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


