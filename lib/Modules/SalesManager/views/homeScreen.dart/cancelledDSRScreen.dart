import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/widgets/CustomCustomersTabBar.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesExecutiveListForAssignCancelDSRScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../../../Widgets/customerCardWidget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../Widgets/custom_autocomplete_search.dart';
import '../../controllers/Route_Controllers.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../modalClass/MissingAndExcessModel.dart';
import '../salesExecutiveScreen/customerDetailScreenForSalesExective.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/multi_segment_linear_indicator.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/cancelledDSRScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/newEnqueryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/productWiseSalesReport_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/route_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/DsrClearanceRequestsForSM_screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../Constants/myColors.dart';

import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../modalClass/deliveryOrdelModel.dart';
import 'assignedToMe_Screen.dart';
import 'focRequestsScreen.dart';
import 'home_screen.dart';
import 'missing_excess_Adjustment_Screen.dart';

class Cancelleddsrscreen extends StatelessWidget {
  String regionId;
  Cancelleddsrscreen({super.key, required this.regionId});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var isWeb=width>600;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Cancelled DSR',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
            child: Consumer<SalesExecutiveScreenProvider>(
                builder: (context56, value, child) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  sizedBoxHT15,
                  Row(
                    children: [
                      Consumer2<SalesManagerMainProvider,
                              SalesManagerHomeScreenProvider>(
                          builder: (context32, salesManagerPro, smPro, child) {
                        return Expanded(
                          flex: 1,
                          child: InkWell(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              selectDateDialogue(
                                context: context,
                                lastDate: DateTime.now(),
                                firstDate: DateTime(2015),
                                initialDate: DateTime.now(),
                                iconColor: blue3F9D,
                                onDateSelected: (DateTime selectedDate) async {
                                  salesManagerPro.selectedRoute = "All";
                                  DateTime firstDate = DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day);
                                  DateTime endDate = DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day,
                                      23,
                                      59,
                                      59,
                                      999);
                                  salesManagerPro
                                      .setSalesReportFromDate(selectedDate);

                                  salesManagerPro.fetchCancelledDsr(
                                    firstDate,
                                    endDate,
                                    regionId,
                                  );
                                  hideKeyboard(context);
                                },
                              );
                            },
                            child: Container(
                              height: height / 17.5,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: salesManagerPro
                                              .salesReportFromDate.isNotEmpty
                                          ? salesManagerPro.salesReportFromDate
                                          : "From Date",
                                      fontSize: font13),
                                  const SizedBox(
                                    width: 7,
                                  ),
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    color: violet3F9D,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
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
                                    salesManagerPro.selectedRoute = "All";
                                    if (!selectedDate.isBefore(salesManagerPro
                                        .salesReportFromDateTime!)) {
                                      DateTime endDate = DateTime(
                                          selectedDate.year,
                                          selectedDate.month,
                                          selectedDate.day,
                                          23,
                                          59,
                                          59,
                                          999);
                                      salesManagerPro
                                          .setSalesReportToDate(selectedDate);

                                      salesManagerPro.fetchCancelledDsr(
                                        salesManagerPro
                                            .salesReportFromDateTime!,
                                        endDate,
                                        regionId,
                                      );
                                    } else {
                                      showSnackbar(context,
                                          "Please select a To Date that is after the From Date");
                                    }
                                  } else {
                                    showSnackbar(
                                        context, "Please select from Date");
                                  }
                                  hideKeyboard(context);
                                },
                              );
                            },
                            child: Container(
                              height: height / 17.5,

                              // width: width/2.2,
                              // margin: const EdgeInsets.symmetric(horizontal: 15),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: salesManagerPro
                                              .salesReportToDate.isNotEmpty
                                          ? salesManagerPro.salesReportToDate
                                          : "To Date",
                                      fontSize: font13),
                                  const SizedBox(
                                    width: 7,
                                  ),
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    color: violet3F9D,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Consumer<SalesManagerMainProvider>(
                    builder: (context32, salesManagerPro, child) {
                      return Container(
                        width: width,
                        height: isWeb?50:40,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.white),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Autocomplete<RouteOrExecutiveModel>(
                          optionsBuilder:
                              (TextEditingValue textEditingValue) async {
                            final pattern = textEditingValue.text.toLowerCase();

                            if (pattern.isEmpty ||
                                pattern ==
                                    salesManagerPro.selectedName
                                        .toLowerCase()) {
                              return salesManagerPro.combinedRouteAndStaffList;
                            }
                            return salesManagerPro.combinedRouteAndStaffList
                                .where((item) => item.displayName
                                    .toLowerCase()
                                    .contains(pattern))
                                .toList();
                          },
                          displayStringForOption:
                              (RouteOrExecutiveModel option) =>
                                  option.displayName,
                          fieldViewBuilder: (context, controller, focusNode,
                              onFieldSubmitted) {
                            if (controller.text !=
                                salesManagerPro.selectedName) {
                              controller.text =
                                  salesManagerPro.selectedName.isNotEmpty
                                      ? salesManagerPro.selectedName
                                      : '';
                            }
                            return TextField(
                              controller: controller,
                              focusNode: focusNode,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              // Prevent re-selection of the same route and clear focus
                              onTap: () {
                                if (controller.text ==
                                    salesManagerPro.selectedName) {
                                  controller.clear();
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Route",
                                hintStyle: GoogleFonts.poppins(
                                  height: 1.4,
                                  fontSize: isWeb?18:14,
                                  color: Colors.black,
                                ),
                                border: InputBorder.none,
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                suffixIcon:
                                    const Icon(Icons.keyboard_arrow_down),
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
                                            final RouteOrExecutiveModel
                                                suggestion =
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
                                                    fontSize: 11,
                                                    color: Colors.grey),
                                              ),
                                              onTap: () =>
                                                  onSelected(suggestion),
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
                              salesManagerPro.cancelledDsrFilterRouteWise(
                                  suggestion.displayName, suggestion.type);
                            } else {
                              salesManagerPro.selectRouteNumber(
                                suggestion.id,
                                type: suggestion.type,
                                displayName: suggestion.displayName,
                              );
                              salesManagerPro.cancelledDsrFilterRouteWise(
                                  suggestion.id, suggestion.type);
                            }
                            FocusScope.of(context)
                                .unfocus(); // Unfocus after selection
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Consumer<SalesManagerMainProvider>(
                      builder: (context32, salesManagerPro, child) {
                    return salesManagerPro.filterCancelledDsrList.isNotEmpty
                        ? ListView.builder(
                            shrinkWrap: true,
                            itemCount:
                                salesManagerPro.filterCancelledDsrList.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context47, index) {
                              var item =
                                  salesManagerPro.filterCancelledDsrList[index];
                              log("Item Doc Id ${item.billId}");
                              return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                const Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text_Widget(
                                                    text: "Cancelled Reason",
                                                    fontSize: 9,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ),
                                                Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text_Widget(
                                                    text: item.cancelReason,
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: redF0303,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8),
                                              decoration: BoxDecoration(
                                                color: blueF3FF,
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            vertical: 3),
                                                    child: Icon(
                                                      CupertinoIcons.person,
                                                      color: blue3F9D,
                                                      size: 13,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 3,
                                                            bottom: 3,
                                                            left: 5),
                                                    child: Text_Widget(
                                                      text:
                                                          item.customerCategory,
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/corporate_fare.png",
                                              scale: 4,
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: item.buildingName,
                                              fontSize: 14,
                                              fontweight: FontWeight.w500,
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        CustomerCardWidget(
                                          items: EnquiryModel
                                              .fromSalesManagerCancelledDsr(
                                                  item),
                                          showContactButtons: true,
                                        ),
                                        //remark section
                                        item.salesexecutiveRemark.isEmpty
                                            ? const SizedBox()
                                            : sizedBoxHT15,
                                        item.salesexecutiveRemark.isEmpty
                                            ? const SizedBox.shrink()
                                            : Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 6),
                                                child: Text_Widget(
                                                  text: 'Exectuive Remark',
                                                  textAlign: TextAlign.left,
                                                  color: black5454,
                                                  fontSize: font10,
                                                  fontweight: wt500,
                                                ),
                                              ),
                                        item.salesexecutiveRemark.isEmpty
                                            ? const SizedBox.shrink()
                                            : Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 6),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text_Widget(
                                                      text:
                                                          "${item.customerResponseUpdateBy.isEmpty ? '' : item.customerResponseUpdateBy} : ",
                                                      textAlign: TextAlign.left,
                                                      color: Colors.black,
                                                      fontSize: font12,
                                                      fontweight: wt500,
                                                    ),
                                                    Expanded(
                                                      child: Text_Widget(
                                                        text: item
                                                                .salesexecutiveRemark
                                                                .isEmpty
                                                            ? ''
                                                            : item
                                                                .salesexecutiveRemark,
                                                        textAlign:
                                                            TextAlign.left,
                                                        color: redF0303,
                                                        fontSize: font12,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                      ],
                                    ),
                                  ));
                            },
                          )
                        : (Container(
                            height: height / 2,
                            alignment: Alignment.center,
                            child: salesManagerPro.cancelledDsrLoader
                                ? Image.asset('assets/loading.gif', scale: 5)
                                : Text_Widget(
                                    text: "No Data found",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  ),
                          ));
                  }),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "Pending":
        return pendingCancelledDSR(context);
      case "Assigned":
        return assignedCancelledDSR(context);
      case "Feedback":
        return responseCancelledDSR(context);
      default:
        return pendingCancelledDSR(context);
    }
  }
}

Widget pendingCancelledDSR(BuildContext context) {
  var width = MediaQuery.of(context).size.width;

  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return const Column(
    children: [],
  );
}

Widget assignedCancelledDSR(BuildContext context) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailScreenForSalesExecutive(), context);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              scale: 3,
                              'assets/manager (1).png',
                              color: blue8ED0,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: 14,
                              fontweight: wt500,
                              color: blue8ED0,
                            )
                          ],
                        ),
                        RichText(
                          text: TextSpan(
                            text: 'EMP ID',
                            style: DefaultTextStyle.of(context).style.copyWith(
                                fontSize: 10,
                                fontWeight: wt400,
                                color: blue8ED0),
                            children: const <TextSpan>[
                              TextSpan(
                                text: '1030',
                                style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: blue8ED0,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Cancelled Reason",
                                fontSize: 9,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text:
                                    "The product failed quality check before dispatch",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: redF0303,
                              ),
                            ),
                          ],
                        ),
                      ],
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
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 3),
                                child: Icon(
                                  CupertinoIcons.person,
                                  color: blue3F9D,
                                  size: 13,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 3, bottom: 3, left: 5),
                                child: Text_Widget(
                                  text: 'Residency Customer',
                                  fontSize: font11,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Image.asset(
                          "assets/images/corporate_fare.png",
                          scale: 4,
                        ),
                        sizedBoxWT5,
                        const Text_Widget(
                          text: "Demo Building Name",
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    CustomerCardWidget(
                      showContactButtons: true,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      )
    ],
  );
}

Widget responseCancelledDSR(BuildContext context) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailScreenForSalesExecutive(), context);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              scale: 3,
                              'assets/manager (1).png',
                              color: blue8ED0,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: 14,
                              fontweight: wt500,
                              color: blue8ED0,
                            )
                          ],
                        ),
                        RichText(
                          text: TextSpan(
                            text: 'EMP ID',
                            style: DefaultTextStyle.of(context).style.copyWith(
                                fontSize: 10,
                                fontWeight: wt400,
                                color: blue8ED0),
                            children: const <TextSpan>[
                              TextSpan(
                                text: '1030',
                                style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: blue8ED0,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Cancelled Reason",
                                fontSize: 9,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text:
                                    "The product failed quality check before dispatch",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: redF0303,
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Customer Follow Up Response",
                                fontSize: 9,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "On Vacation",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: Colors.orangeAccent,
                              ),
                            ),
                          ],
                        ),
                      ],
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
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 3),
                                child: Icon(
                                  CupertinoIcons.person,
                                  color: blue3F9D,
                                  size: 13,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 3, bottom: 3, left: 5),
                                child: Text_Widget(
                                  text: 'Residency Customer',
                                  fontSize: font11,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Image.asset(
                          "assets/images/corporate_fare.png",
                          scale: 4,
                        ),
                        sizedBoxWT5,
                        const Text_Widget(
                          text: "Demo Building Name",
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    CustomerCardWidget(
                      showContactButtons: true,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      )
    ],
  );
}

class SalesOverview extends StatelessWidget {
  String addedRegion;
  String addedById;
  String addedByName;
  String addedByPhone;
  SalesOverview(
      {super.key,
      required this.addedRegion,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var isWeb=width>600;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Route',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
            child: Consumer2<SalesManagerMainProvider,
                    SalesManagerHomeScreenProvider>(
                builder: (context55, managerPro, homePro, _) {
              List<String> productType = [
                'Customers',
                'Bottles',
                'PhoneOrders',
                // 'PetBottles'
              ];
              List<String> listItems = [
                "assets/images/user-group.png",
                "assets/images/waterbottle.png",
                "assets/images/orderbox.png",
                // "assets/images/petBottle.png"
              ];
              final ScrollController pageScrollController = ScrollController();
              final ScrollController calendarScrollController =
                  ScrollController();
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  sizedBoxHT15,
                  Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 8),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.1),
                            spreadRadius: 0,
                            blurRadius: 2,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                      child: buildHorizontalCalendar(
                        context: context,
                        staffRegion: addedRegion,
                        selectedDate: managerPro.homeSelectedDate,
                        currentMonth: managerPro.homeCurrentMonth,
                        scrollController: calendarScrollController,
                        onMonthChanged: (DateTime newMonth) {
                          managerPro.setCurrentMonth(newMonth);
                          managerPro.setCurrentDate(
                              DateTime(newMonth.year, newMonth.month, 1));
                        },
                        onDateSelected: (DateTime date) async {
                          // 1. Open the loading overlay
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => Center(
                              child:
                                  Image.asset('assets/loading.gif', scale: 4.5),
                            ),
                          );

                          managerPro.setCurrentDate(date);
                          managerPro.filterSalesExecutiveByDate(date);
                          homePro.updateSelectedDate(date);
                          final first =
                              DateTime(date.year, date.month, date.day);
                          final last = first.add(const Duration(
                              hours: 23, minutes: 59, seconds: 59));
                          await homePro.fetchTodayDeliveriesCount(
                              addedRegion, first, last);
                          await homePro.fetchAllTabsCount(
                              addedById, addedRegion, first, last);
                          // managerPro.productWiseSalesTotalAmount(regionId, first, last);
                          managerPro.fetchProductSalesReportForSm(
                              regionId: addedRegion,
                              regionName: addedRegion,
                              startDate: first,
                              endDate: last);
                          managerPro.finalTotalProductSales(
                              addedRegion, addedRegion, first, last);
                          // 3. Close the overlay
                          if (context.mounted) Navigator.of(context).pop();
                        },
                      )),
                  sizedBoxHT15,
                  Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context58, mainPro, _) {
                    return Container(
                      width: width,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        image: const DecorationImage(
                            image: AssetImage(
                                "assets/images/sales_percentage_bg.png"),
                            fit: BoxFit.cover),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Header
                          InkWell(
                            onTap: () {
                              DateTime? day = mainPro.selectedDateForHome;
                              DateTime firstDate =
                                  DateTime(day!.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(
                                  hours: 23, seconds: 59, minutes: 59));
                              // mainPro.fetchTodayDeliveriesCount(regionId,firstDate,endDate);
                              mainPro.fetchTodayDeliveriesCountProgress(
                                  addedRegion, firstDate, endDate);
                              callNext(
                                  SalesManagerRouteScreen(
                                    addedById: addedById,
                                    addedByName: addedByName,
                                    addedByPhone: addedByPhone,
                                    addedRegion: addedRegion,
                                    addedRegionId: addedRegion,
                                  ),
                                  context);
                            },
                            child: SizedBox(
                              // height: height / 8,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width / 4.7,
                                    child: RichText(
                                        text: TextSpan(children: [
                                      TextSpan(
                                          text: "Today's \n",
                                          style: GoogleFonts.inter(
                                            color: whiteFFFF,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          )),
                                      TextSpan(
                                          text: "Deliveries",
                                          style: GoogleFonts.inter(
                                            color: whiteFFFF,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                          )),
                                    ])),
                                  ),
                                  Consumer<SalesManagerHomeScreenProvider>(
                                      builder: (context58, smMainPro, child) {
                                    return SizedBox(
                                      width: width / 2.6,
                                      height: 100,
                                      child: Stack(
                                        alignment: Alignment.bottomCenter,
                                        children: [
                                          CustomPaint(
                                            size: const Size(250, 150),
                                            painter: GaugePainter(smMainPro
                                                .smCurrentPercent), // 18% progress
                                          ),
                                          Text(
                                            "${smMainPro.smCurrentPercent.toStringAsFixed(0)}%", // Dynamic percentage text
                                            style: GoogleFonts.inter(
                                              color: Colors.white,
                                              fontSize: 25,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                  Consumer<SalesManagerHomeScreenProvider>(
                                      builder: (context44, smMainPro, _) {
                                    DateTime displayDate =
                                        smMainPro.selectedDateForHome ??
                                            DateTime.now();
                                    return SizedBox(
                                      width: width / 4.6,
                                      child: RichText(
                                          text: TextSpan(children: [
                                        TextSpan(
                                            text:
                                                "${outputDateFormat1.format(smMainPro.selectedDateForHome!)}\n",
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13,
                                            )),
                                        TextSpan(
                                            text: weekdayFormat
                                                .format(displayDate),
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13,
                                            )),
                                      ])),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ), // Gauge
                          const SizedBox(height: 5),
                          SizedBox(
                            width: width / 2.1,
                            child: const Divider(
                              color: whiteF7F7,
                              height: 1,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Flexible(
                                flex: 1,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // icons
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const SizedBox(height: 19),
                                        Image.asset(
                                            "assets/images/user-group.png",
                                            scale: 4.2),
                                        const SizedBox(height: 5),
                                        Image.asset(
                                            "assets/images/water-gallon.png",
                                            scale: 4.2),
                                      ],
                                    ),
                                    StatsColumn(
                                      label: 'Total',
                                      first: (p) => p.totalCustomersCount,
                                      second: (p) =>
                                          p.totalBottlesCount.toInt(),
                                    ),
                                  ],
                                ),
                              ),
                              Flexible(
                                flex: 1,
                                child: StatsColumn(
                                  label: 'Completed',
                                  first: (p) => p.completedCustomersCount,
                                  second: (p) =>
                                      p.totalCompletedBottlesCount.toInt(),
                                ),
                              ),
                              Flexible(
                                flex: 1,
                                child: StatsColumn(
                                  label: 'Pending',
                                  first: (p) =>
                                      p.totalCustomersCount -
                                      (p.completedCustomersCount +
                                          p.cancelledCustomersCount),
                                  second: (p) => (p.totalBottlesCount -
                                          (p.totalCompletedBottlesCount +
                                              p.totalCancelledBottlesCount))
                                      .toInt(),
                                ),
                              ),
                              Flexible(
                                flex: 1,
                                child: StatsColumn(
                                  label: 'Cancelled',
                                  first: (p) => p.cancelledCustomersCount,
                                  second: (p) =>
                                      p.totalCancelledBottlesCount.toInt(),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Today's Overview",
                        style: GoogleFonts.inter(
                          color: black1111,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        )),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blueDBF3,
                                  border: Border.all(
                                      color: black0000.withOpacity(0.04),
                                      width: 1)),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Total",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: green34C7,
                              ),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Delivered",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue32AD,
                              ),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Pending",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red[400],
                              ),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Cancelled",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context58, provider, child) {
                    return Container(
                      width: width,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: whiteFFFF),
                      child: Row(
                        children: [
                          SizedBox(
                            width: isWeb?73:53,
                            child: Column(
                              children: [
                                Image.asset(
                                  color: blue2C3F,
                                  "assets/images/buildings.png",
                                  scale: isWeb?2.9:3.9,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text(
                                  'Building',
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: isWeb?10:7.34,
                                  ),
                                  maxLines: 1,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * .56,
                            height: isWeb?43:33,
                            child: SfCartesianChart(
                                margin: EdgeInsets.zero,
                                plotAreaBorderWidth: 0,
                                primaryXAxis:
                                    const CategoryAxis(isVisible: false),
                                primaryYAxis: const NumericAxis(
                                    isVisible: false, maximum: 100),
                                series: <CartesianSeries>[
                                  StackedBar100Series<ChartData, String>(
                                    color: green34C7,
                                    borderRadius: const BorderRadius.horizontal(
                                        left: Radius.circular(4)),
                                    dataSource: provider.buildingOverView,
                                    xValueMapper: (ChartData data, _) => '',
                                    yValueMapper: (ChartData data, _) => data
                                                .delivered ==
                                            0
                                        ? null
                                        : data
                                            .delivered, // null hides the segment & label
                                    dataLabelSettings: DataLabelSettings(
                                      isVisible:
                                          provider.totalDeliveredBuilding != 0,
                                      labelPosition:
                                          ChartDataLabelPosition.outside,
                                      textStyle: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w600,
                                        fontSize: isWeb?12:10,
                                      ),
                                    ),
                                  ),
                                  StackedBar100Series<ChartData, String>(
                                    color: blue32AD,
                                    borderRadius: BorderRadius.horizontal(
                                        right: const Radius.circular(4),
                                        left: Radius.circular(
                                            provider.totalDeliveredBuilding != 0
                                                ? 0
                                                : 4)),
                                    dataSource: provider.buildingOverView,
                                    xValueMapper: (ChartData data, _) => '',
                                    yValueMapper: (ChartData data, _) =>
                                        data.pending == 0 ? null : data.pending,
                                    dataLabelSettings: DataLabelSettings(
                                      showZeroValue: false,
                                      isVisible:
                                          provider.totalPendingBuilding != 0,
                                      labelPosition:
                                          ChartDataLabelPosition.outside,
                                      textStyle: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w600,
                                        fontSize:isWeb?12: 10,
                                      ),
                                    ),
                                  ),
                                ]),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: blueDBF3),
                            child: Text(provider.totalBuildings.toString(),
                                style: GoogleFonts.inter(
                                  color: black1111,
                                  fontWeight: FontWeight.w500,
                                  fontSize: isWeb?14:12,
                                )),
                          )
                        ],
                      ),
                    );
                  }),
                  sizedBoxHT10,
                  Consumer<SalesManagerHomeScreenProvider>(
                    builder: (context15, provider, _) {
                      if (provider.pendingProgressItems.isEmpty ||
                          provider.cancelledProgressItems.isEmpty ||
                          provider.deliveredProgressItems.isEmpty) {
                        return Image.asset('assets/loading.gif', scale: 4.5);
                      }

                      return ListView.separated(
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemCount: productType.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (_, index) {
                          if (provider.totalProgressItems[index] <= 0.0) {
                            return const SizedBox.shrink();
                          }

                          // 1. Build the single data item this row needs
                          final chartData = [
                            ChartData(
                              delivered: provider.deliveredProgressItems[index],
                              cancelled: provider.cancelledProgressItems[index],
                              pending: provider.pendingProgressItems[index],
                            ),
                          ];

                          final currentDelivered =
                              provider.deliveredProgressItems[index];
                          final currentCancelled =
                              provider.cancelledProgressItems[index];
                          final currentPending =
                              provider.pendingProgressItems[index];

                          // Check which segments exist for this specific row
                          bool hasDelivered = currentDelivered > 0;
                          bool hasCancelled = currentCancelled > 0;
                          bool hasPending = currentPending > 0;

                          // Determine if only one segment exists
                          bool onlyDelivered =
                              hasDelivered && !hasCancelled && !hasPending;
                          bool onlyCancelled =
                              !hasDelivered && hasCancelled && !hasPending;
                          bool onlyPending =
                              !hasDelivered && !hasCancelled && hasPending;

                          // print("chartData  ${chartData[index].delivered} ${chartData[index].cancelled} ${chartData[index].pending}");
                          return Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                // icon + label column
                                SizedBox(
                                  width: 50,
                                  child: Column(
                                    children: [
                                      Image.asset(listItems[index],
                                          scale: isWeb?2.9:3.9, color: blue2C3F),
                                      const SizedBox(height: 3),
                                      Text(
                                        productType[index],
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: isWeb?10:7.34,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),

                                // 2. Stacked bar (three segments)
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.54,
                                  height: isWeb?43:36,
                                  child: SfCartesianChart(
                                    margin: EdgeInsets.zero,
                                    plotAreaBorderWidth: 0,
                                    primaryXAxis: const CategoryAxis(
                                      isVisible: false,
                                    ),
                                    primaryYAxis: const NumericAxis(
                                      isVisible: false,
                                      maximum: 100,
                                    ),
                                    series: <CartesianSeries>[
                                      // delivered
                                      StackedBar100Series<ChartData, String>(
                                        dataSource: chartData,
                                        // width: 0.8,
                                        xValueMapper: (ChartData d, _) => '',
                                        yValueMapper: (ChartData d, _) =>
                                            d.delivered,
                                        pointColorMapper: (_, __) => green34C7,
                                        borderRadius: onlyDelivered
                                            ? BorderRadius.circular(
                                                4) // All corners when only delivered
                                            : const BorderRadius.horizontal(
                                                left: Radius.circular(
                                                    4)), // Left only when mixed
                                        dataLabelSettings: DataLabelSettings(
                                          isVisible: true,
                                          showZeroValue: false,
                                          labelPosition: ChartDataLabelPosition
                                              .outside, // ← outside
                                          labelAlignment:
                                              ChartDataLabelAlignment.middle,
                                          textStyle: GoogleFonts.inter(
                                            color: whiteFFFF,
                                            fontWeight: FontWeight.w600,
                                            fontSize: isWeb?12:8,
                                          ),
                                        ),
                                      ),
                                      // cancelled
                                      StackedBar100Series<ChartData, String>(
                                        dataSource: chartData,
                                        xValueMapper: (ChartData d, _) => '',
                                        yValueMapper: (ChartData d, _) =>
                                            d.cancelled,
                                        pointColorMapper: (_, __) =>
                                            Colors.red.shade400,
                                        borderRadius: onlyCancelled
                                            ? BorderRadius.circular(
                                                4) // All corners when only cancelled
                                            : BorderRadius.zero,
                                        dataLabelSettings: DataLabelSettings(
                                          isVisible: true,
                                          showZeroValue: false,

                                          labelPosition: ChartDataLabelPosition
                                              .outside, // ← outside
                                          labelAlignment:
                                              ChartDataLabelAlignment.middle,
                                          textStyle: GoogleFonts.inter(
                                            color: whiteFFFF,
                                            fontWeight: FontWeight.w600,
                                            fontSize: isWeb?12:8,
                                          ),
                                        ),
                                      ),
                                      // pending
                                      StackedBar100Series<ChartData, String>(
                                        dataSource: chartData,
                                        xValueMapper: (ChartData d, _) => '',
                                        yValueMapper: (ChartData d, _) =>
                                            d.pending,
                                        pointColorMapper: (_, __) => blue32AD,
                                        borderRadius: onlyPending
                                            ? BorderRadius.circular(
                                                4) // All corners when only pending
                                            : const BorderRadius.horizontal(
                                                right: Radius.circular(
                                                    4)), // Right only when mixed
                                        dataLabelSettings: DataLabelSettings(
                                          isVisible: true,
                                          showZeroValue: false,
                                          labelPosition: ChartDataLabelPosition
                                              .outside, // ← outside
                                          labelAlignment:
                                              ChartDataLabelAlignment.middle,
                                          textStyle: GoogleFonts.inter(
                                            color: whiteFFFF,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 8,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 5),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: blueDBF3,
                                  ),
                                  child: Text(
                                    provider.totalProgressItems[index]
                                        .toString(),
                                    style: GoogleFonts.inter(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isWeb?14:12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  sizedBoxHT10,
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
