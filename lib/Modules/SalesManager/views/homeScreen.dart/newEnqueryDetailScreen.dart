import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/newEnqueryCustomerDetailScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

class Newenquerydetailscreen extends StatelessWidget {
  String addedRegion;
  Newenquerydetailscreen({super.key, required this.addedRegion});
  final List<String> customerType = [
    'Corparate Customer',
    'Residence Customer',
    'Watchman',
    'Shop',
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'New Enquiries',
        fontWeight: wt600,
        fontSize: 16,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Consumer<SalesManagerMainProvider>(
              builder: (context, salesManagerPro, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          salesManagerPro.selectedEnquiries('Enq');
                          // _fetchDataForCategory(context, selectedCategory, salesManagerPro);
                        },
                        child: Container(
                          width: width /3.5,
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                          decoration: BoxDecoration(
                            color: salesManagerPro.selectedEnquiriesType == 'Enq'
                                ? blue3F9D
                                : whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: blue3F9D),
                          ),
                          child: Center(
                            child: Text(
                              'Enquiries',
                              style: TextStyle(
                                color: salesManagerPro.selectedEnquiriesType == 'Enq'
                                    ? whiteFFFF
                                    : blue3F9D,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          salesManagerPro.selectedEnquiries('Sale');
                          // _fetchDataForCa/tegory(context, selectedCategory, salesManagerPro);
                        },
                        child: Container(
                          width: width /3.5,
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 5),
                          decoration: BoxDecoration(
                            color: salesManagerPro.selectedEnquiriesType ==
                                    'Sale'
                                ? blue3F9D
                                : whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: blue3F9D),
                          ),
                          child: Center(
                            child: Text(
                              'Sale',
                              style: TextStyle(
                                color: salesManagerPro.selectedEnquiriesType ==
                                        'Sale'
                                    ? whiteFFFF
                                    : blue3F9D,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          salesManagerPro.selectedEnquiries('followUp');
                          // _fetchDataForCa/tegory(context, selectedCategory, salesManagerPro);
                        },
                        child: Container(
                          width: width /3.5,
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 5),
                          decoration: BoxDecoration(
                            color: salesManagerPro.selectedEnquiriesType ==
                                    'followUp'
                                ? blue3F9D
                                : whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: blue3F9D),
                          ),
                          child: Center(
                            child: Text(
                              'Follow up',
                              style: TextStyle(
                                color: salesManagerPro.selectedEnquiriesType ==
                                        'followUp'
                                    ? whiteFFFF
                                    : blue3F9D,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 5,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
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
                                // if (salesManagerPro.selectedRoute != '') {
                                //   DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day).toUtc();
                                //   DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                                //   salesManagerPro.setSalesReportFromDate(selectedDate);
                                //   if (salesManagerPro.selectedRoute == "All") {
                                //     salesManagerPro.fetchFOCStatusWiseData(addedRegion, fromWhere.toUpperCase(), firstDate, endDate,context);
                                //   } else {
                                //     salesManagerPro.fetchFOCStatusRouteWiseData(addedRegion, fromWhere.toUpperCase(), firstDate, endDate, salesManagerPro.selectedRoute);
                                //   }
                                // } else {
                                //   showSnackbar(context, "Please select route");
                                // }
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
                                // if (salesManagerPro.salesReportFromDateTime != null) {
                                //   if (!selectedDate.isBefore(salesManagerPro.salesReportFromDateTime!)) {
                                //     DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                                //     salesManagerPro.setSalesReportToDate(selectedDate);
                                //     if (salesManagerPro.selectedRoute == "All") {
                                //       salesManagerPro.fetchFOCStatusWiseData(
                                //           addedRegion,
                                //           fromWhere.toUpperCase(),
                                //           salesManagerPro.salesReportFromDateTime!,
                                //           endDate,
                                //           context
                                //       );
                                //     } else {
                                //       salesManagerPro.fetchFOCStatusRouteWiseData(
                                //         addedRegion,
                                //         fromWhere.toUpperCase(),
                                //         salesManagerPro.salesReportFromDateTime!,
                                //         endDate,
                                //         salesManagerPro.selectedRoute,
                                //       );
                                //     }
                                //   } else {
                                //     showSnackbar(context, "Please select a To Date that is after the From Date");
                                //   }
                                // } else {
                                //   showSnackbar(context, "Please select from Date");
                                // }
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
            SizedBox(height: 5,),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: ListView(
                  children: [
                    Consumer<SalesManagerMainProvider>(
                        builder: (context58, val, child) {
                      if (val.isEnquiryLoading) {
                        return SizedBox(
                          height: height / 2.5,
                          child: Image.asset('assets/loading.gif', scale: 4.5),
                        );
                      }

                      List<EnquiryModel> enquiryList = val.filteredEnquirySM;
                      if (enquiryList.isEmpty) {
                        return SizedBox(
                            height: height / 2.5,
                            child: const Center(
                                child: Text_Widget(
                              text: "No enquiries found",
                              fontSize: 15,
                            )));
                      }
                      return ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) => InkWell(
                                onTap: () {
                                  callNext(
                                      NewEnqueryCustomerDetailScreen(
                                        enquiry: enquiryList[index],
                                        addedRegion: addedRegion,
                                      ),
                                      context);
                                },
                                child: EnqueryDetailCard(
                                    showRedGreenIcon: false,
                                    customerType: enquiryList[index]),
                              ),
                          separatorBuilder: (context, index) => sizedBoxHT10,
                          itemCount: enquiryList.length);
                    })
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EnqueryDetailCard extends StatelessWidget {
  const EnqueryDetailCard(
      {super.key, required this.customerType, required this.showRedGreenIcon});
  final EnquiryModel customerType;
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
                        child: customerType.customerCategory ==
                                "Residence Customer"
                            ? const Icon(
                                CupertinoIcons.person,
                                color: Colors
                                    .blue, // Replace with your blue3F9D color
                                size: 13,
                              )
                            : customerType.customerCategory ==
                                    "Corporate Customer"
                                ? Image.asset(
                                    "assets/icons/corporate.png",
                                    scale: 2.5,
                                    color: blue3F9D,
                                  )
                                : customerType.customerCategory ==
                                        "Residence Customer"
                                    ? Image.asset(
                                        "assets/images/person.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )
                                    : customerType.customerCategory == "Shop"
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
              Padding(
                padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                child: Text_Widget(
                  text: customerType.addedBy.toString(),
                  fontSize: font11,
                  color: blue3F9D,
                ),
              ),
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
                      text: customerType.buildingName,
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          CustomerCardWidget(
            showCustomerId: false, items: customerType,
            // roomType: customerType == "Residence Customer" ? 'Room' : "Floor",
            showContactButtons: false,
          ),
        ],
      ),
    );
  }
}
