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
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Cancelled DSR',
      ),
      body: SingleChildScrollView(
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
                                    salesManagerPro.selectedRoute="All";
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
                                    salesManagerPro.setSalesReportFromDate(selectedDate);

                                    salesManagerPro.fetchCancelledDsr(
                                      firstDate,
                                      endDate,
                                      regionId,);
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
                                      salesManagerPro.selectedRoute="All";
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
                                          salesManagerPro.salesReportFromDateTime!,
                                          endDate,
                                          regionId,);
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
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Autocomplete<RoutesForSalesManagerModel>(
                        optionsBuilder: (TextEditingValue textEditingValue) async {
                          // Only show suggestions if no route is selected or text is being typed
                          final pattern = textEditingValue.text;
                          return salesManagerPro.salesManagerRoutes
                              .where((route) => route.routeName.toLowerCase().contains(pattern.toLowerCase()))
                              .toList();
                        },
                        displayStringForOption: (RoutesForSalesManagerModel option) => option.routeName,
                        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                          // Initialize controller with the selected route only if not already set
                          if (controller.text != salesManagerPro.selectedRoute) {
                            controller.text = salesManagerPro.selectedRoute.isNotEmpty
                                ? salesManagerPro.selectedRoute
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
                              if (controller.text == salesManagerPro.selectedRoute) {
                                controller.clear();
                              }
                            },
                            decoration: InputDecoration(
                              hintText: "Route",
                              hintStyle: GoogleFonts.poppins(
                                height: 1.4,
                                fontSize: 14,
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
                                constraints: const BoxConstraints(maxHeight: 200,maxWidth:200),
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
                                    final RoutesForSalesManagerModel suggestion = options.elementAt(index);
                                    return ListTile(

                                      title: Text(
                                        suggestion.routeName,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontFamily: "Poppins",
                                          color: Colors.black,
                                        ),
                                      ),
                                      onTap: () => onSelected(suggestion),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                        onSelected: (RoutesForSalesManagerModel suggestion) {
                          salesManagerPro.selectRouteNumber(suggestion.routeName);
                          salesManagerPro.cancelledDsrFilterRouteWise(suggestion.routeName);
                          FocusScope.of(context).unfocus(); // Unfocus after selection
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
                          itemCount: salesManagerPro.filterCancelledDsrList.length,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context47, index) {
                            var item = salesManagerPro.filterCancelledDsrList[index];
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
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            decoration: BoxDecoration(
                                              color: blueF3FF,
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Row(
                                              children: [
                                                const Padding(
                                                  padding: EdgeInsets.symmetric(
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
                                                    text: item.customerCategory,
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
                                            .fromSalesManagerCancelledDsr(item),
                                        showContactButtons: true,
                                      ),
                                    ],
                                  ),
                                ));
                          },
                        )
                      : (Container(
                        height: height / 2,
                        alignment: Alignment.center,
                        child:salesManagerPro.cancelledDsrLoader
                            ?Image.asset('assets/loading.gif', scale: 5)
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
  return Column(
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
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                            children: <TextSpan>[
                              TextSpan(
                                text: '1030',
                                style: const TextStyle(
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
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Cancelled Reason",
                                fontSize: 9,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ),
                            const Align(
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
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                            children: <TextSpan>[
                              TextSpan(
                                text: '1030',
                                style: const TextStyle(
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
                    SizedBox(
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
  SalesOverview({super.key, required this.addedRegion,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Route',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
          child: Consumer2< SalesManagerMainProvider,SalesManagerHomeScreenProvider>(
              builder: (context55,  managerPro,homePro, _) {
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
                final ScrollController calendarScrollController = ScrollController();
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sizedBoxHT15,

                      Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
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
                        child:  buildHorizontalCalendar(
                          context: context,
                          staffRegion: addedRegion,
                          selectedDate: managerPro.homeSelectedDate,
                          currentMonth: managerPro.homeCurrentMonth,
                          scrollController: calendarScrollController,
                          onMonthChanged: (DateTime newMonth) {
                            managerPro.setCurrentMonth(newMonth);
                            managerPro.setCurrentDate(DateTime(newMonth.year, newMonth.month, 1));


                          },
                          onDateSelected: (DateTime date) async {
                            // 1. Open the loading overlay
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => Center(
                                child: Image.asset('assets/loading.gif', scale: 4.5),
                              ),
                            );

                            managerPro.setCurrentDate(date);
                            managerPro.filterSalesExecutiveByDate(date);
                            homePro.updateSelectedDate(date);
                            final first = DateTime(date.year, date.month, date.day);
                            final last  = first.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                            await homePro.fetchTodayDeliveriesCount(addedRegion, first, last);
                            await homePro.fetchAllTabsCount(addedById,addedRegion,first, last);
                             // managerPro.productWiseSalesTotalAmount(regionId, first, last);
                            managerPro.fetchProductSalesReportForSm(regionId: addedRegion, regionName: addedRegion, startDate: first, endDate: last);
                            managerPro.finalTotalProductSales(addedRegion,addedRegion,first,last);
                            // 3. Close the overlay
                            if (context.mounted) Navigator.of(context).pop();
                          },
                        )
                    ),



                  ],
                );
              }),
        ),
      ),
    );
  }

}